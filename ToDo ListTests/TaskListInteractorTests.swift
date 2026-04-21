//
//  TaskListInteractorTests.swift
//  ToDo ListTests
//
//  Created by Pavel on 21.04.2026.
//

import XCTest
@testable import ToDo_List

final class TaskListInteractorTests: XCTestCase {
    
    private var output: MockTaskListInteractorOutput!
    private var updateTaskUseCase: MockTaskListUpdateTaskUseCase!
    private var deleteTaskUseCase: MockDeleteTaskUseCase!
    private var fetchTasksUseCase: MockFetchTasksUseCase!
    private var initialImportUseCase: MockInitialImportUseCase!
    private var searchTaskUseCase: MockSearchTaskListUseCase!
    
    private var sut: TaskListInteractor!
    
    override func setUp() {
        super.setUp()
        
        output = MockTaskListInteractorOutput()
        updateTaskUseCase = MockTaskListUpdateTaskUseCase()
        deleteTaskUseCase = MockDeleteTaskUseCase()
        fetchTasksUseCase = MockFetchTasksUseCase()
        initialImportUseCase = MockInitialImportUseCase()
        searchTaskUseCase = MockSearchTaskListUseCase()
        
        sut = TaskListInteractor(
            output: output,
            updateTaskUseCase: updateTaskUseCase,
            deleteTaskUseCase: deleteTaskUseCase,
            fetchTasksUseCase: fetchTasksUseCase,
            initialImportUseCase: initialImportUseCase,
            searchTaskUseCase: searchTaskUseCase
        )
    }
    
    override func tearDown() {
        output = nil
        updateTaskUseCase = nil
        deleteTaskUseCase = nil
        fetchTasksUseCase = nil
        initialImportUseCase = nil
        searchTaskUseCase = nil
        sut = nil
        
        super.tearDown()
    }
    
    func test_fetchAllTasks_callsInitialImportAndReturnsTasks() {
        let tasks = [
            TaskModel(id: "1", title: "Task 1", taskDescription: nil, date: Date(), isReady: false),
            TaskModel(id: "2", title: "Task 2", taskDescription: "Desc", date: Date(), isReady: true)
        ]
        fetchTasksUseCase.stubbedTasks = tasks
        
        sut.fetchAllTasks()
        
        XCTAssertTrue(initialImportUseCase.didCallPerformIfNeeded)
        XCTAssertTrue(fetchTasksUseCase.didCallGetAllTasks)
        XCTAssertEqual(output.fetchedTasks?.count, 2)
        XCTAssertEqual(output.fetchedTasks?.first?.id, "1")
    }
    
    func test_deleteTask_callsDeleteUseCaseAndReturnsDeletedID() {
        let id = "1"
        
        sut.deleteTask(by: id)
        
        XCTAssertTrue(deleteTaskUseCase.didCallDelete)
        XCTAssertEqual(deleteTaskUseCase.deletedID, id)
        XCTAssertEqual(output.deletedTaskID, id)
    }
    
    func test_toggleReady_updatesTaskAndRefreshesTasks() {
        let originalTask = TaskModel(
            id: "1",
            title: "Task 1",
            taskDescription: nil,
            date: Date(),
            isReady: false
        )
        
        let refreshedTasks = [
            TaskModel(id: "1", title: "Task 1", taskDescription: nil, date: Date(), isReady: true)
        ]
        
        fetchTasksUseCase.stubbedTask = originalTask
        fetchTasksUseCase.stubbedTasks = refreshedTasks
        
        sut.toggleReady(for: "1")
        
        XCTAssertTrue(fetchTasksUseCase.didCallGetTask)
        XCTAssertTrue(updateTaskUseCase.didCallUpdate)
        XCTAssertEqual(updateTaskUseCase.updatedTask?.id, "1")
        XCTAssertEqual(updateTaskUseCase.updatedTask?.isReady, true)
        XCTAssertEqual(output.fetchedTasks?.first?.isReady, true)
    }
    
    func test_searchTasks_withNonEmptyQuery_returnsFilteredTasks() {
        let filteredTasks = [
            TaskModel(id: "1", title: "Buy milk", taskDescription: nil, date: Date(), isReady: false)
        ]
        searchTaskUseCase.stubbedTasks = filteredTasks
        
        sut.searchTasks(query: "milk")
        
        XCTAssertTrue(searchTaskUseCase.didCallSearch)
        XCTAssertEqual(searchTaskUseCase.searchQuery, "milk")
        XCTAssertEqual(output.foundTasks?.count, 1)
        XCTAssertEqual(output.foundTasks?.first?.title, "Buy milk")
    }
    
    func test_searchTasks_withEmptyQuery_returnsAllTasks() {
        let allTasks = [
            TaskModel(id: "1", title: "Task 1", taskDescription: nil, date: Date(), isReady: false),
            TaskModel(id: "2", title: "Task 2", taskDescription: nil, date: Date(), isReady: true)
        ]
        fetchTasksUseCase.stubbedTasks = allTasks
        
        sut.searchTasks(query: "")
        
        XCTAssertTrue(fetchTasksUseCase.didCallGetAllTasks)
        XCTAssertEqual(output.foundTasks?.count, 2)
    }
    
    func test_fetchTaskForShare_returnsTaskToOutput() {
        let task = TaskModel(
            id: "1",
            title: "Share me",
            taskDescription: "Description",
            date: Date(),
            isReady: false
        )
        
        fetchTasksUseCase.stubbedTask = task
        
        sut.fetchTaskForShare(by: "1")
        
        XCTAssertTrue(fetchTasksUseCase.didCallGetTask)
        XCTAssertEqual(output.sharedTask?.id, "1")
        XCTAssertEqual(output.sharedTask?.title, "Share me")
    }
}

final class MockTaskListInteractorOutput: TaskListInteractorOutput {
    var fetchedTasks: [TaskModel]?
    var fetchedTask: TaskModel?
    var deletedTaskID: String?
    var foundTasks: [TaskModel]?
    var sharedTask: TaskModel?
    
    func didFetchTasks(_ tasks: [TaskModel]) {
        fetchedTasks = tasks
    }
    
    func didFetchTask(_ task: TaskModel) {
        fetchedTask = task
    }
    
    func didDeleteTask(id: String) {
        deletedTaskID = id
    }
    
    func didFindTasks(_ tasks: [TaskModel]) {
        foundTasks = tasks
    }
    
    func didFetchTaskForShare(_ task: TaskModel) {
        sharedTask = task
    }
}

final class MockTaskListUpdateTaskUseCase: UpdateTaskUseCaseProtocol {
    var didCallUpdate = false
    var updatedTask: TaskModel?
    
    func update(task: TaskModel, completion: (() -> Void)?) {
        didCallUpdate = true
        updatedTask = task
        completion?()
    }
}

final class MockDeleteTaskUseCase: DeleteTaskUseCaseProtocol {
    var didCallDelete = false
    var deletedID: String?
    
    func delete(id: String, completion: (() -> Void)?) {
        didCallDelete = true
        deletedID = id
        completion?()
    }
}

final class MockFetchTasksUseCase: FetchTasksUseCaseProtocol {
    var didCallGetAllTasks = false
    var didCallGetTask = false
    
    var stubbedTasks: [TaskModel] = []
    var stubbedTask: TaskModel?
    
    func getAllTasks(completion: (([TaskModel]) -> Void)?) {
        didCallGetAllTasks = true
        completion?(stubbedTasks)
    }
    
    func getTask(id: String, completion: @escaping (TaskModel?) -> Void) {
        didCallGetTask = true
        completion(stubbedTask)
    }
}

final class MockInitialImportUseCase: InitialImportUseCaseProtocol {
    var didCallPerformIfNeeded = false
    
    func performIfNeeded(completion: (() -> Void)?) {
        didCallPerformIfNeeded = true
        completion?()
    }
}

final class MockSearchTaskListUseCase: SearchTaskUseCaseProtocol {
    var didCallSearch = false
    var searchQuery: String?
    var stubbedTasks: [TaskModel] = []
    
    func searchTasks(query: String, completion: @escaping ([TaskModel]) -> Void) {
        didCallSearch = true
        searchQuery = query
        completion(stubbedTasks)
    }
}
