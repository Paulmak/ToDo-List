//
//  TaskListPresenterTests.swift
//  ToDo ListTests
//
//  Created by Pavel on 21.04.2026.
//

import XCTest
@testable import ToDo_List

final class TaskListPresenterTests: XCTestCase {
    
    private var view: MockTaskListView!
    private var interactor: MockTaskListPresenterInteractor!
    private var router: MockTaskListPresenterRouter!
    private var sut: TaskListPresenter!
    
    override func setUp() {
        super.setUp()
        
        view = MockTaskListView()
        interactor = MockTaskListPresenterInteractor()
        router = MockTaskListPresenterRouter()
        
        sut = TaskListPresenter()
        sut.view = view
        sut.interactor = interactor
        sut.router = router
    }
    
    override func tearDown() {
        view = nil
        interactor = nil
        router = nil
        sut = nil
        
        super.tearDown()
    }
    
    func test_fetchAllTasks_callsInteractorFetchAllTasks() {
        sut.fetchAllTasks()
        
        XCTAssertTrue(interactor.didCallFetchAllTasks)
    }
    
    func test_didTapCreateTask_callsRouterShowCreateTask() {
        sut.didTapCreateTask()
        
        XCTAssertTrue(router.didCallShowCreateTask)
    }
    
    func test_didTapToggleReady_callsInteractorToggleReady() {
        sut.didTapToggleReady(id: "1")
        
        XCTAssertEqual(interactor.toggledTaskID, "1")
    }
    
    func test_didRequestDeleteTask_callsInteractorDeleteTask() {
        sut.didRequestDeleteTask(id: "1")
        
        XCTAssertEqual(interactor.deletedTaskID, "1")
    }
    
    func test_didRequestEditTask_callsInteractorFetchTask() {
        sut.didRequestEditTask(id: "1")
        
        XCTAssertEqual(interactor.fetchedTaskID, "1")
    }
    
    func test_didFetchTask_callsRouterShowDetail() {
        let task = TaskModel(
            id: "1",
            title: "Task 1",
            taskDescription: "Description",
            date: Date(),
            isReady: false
        )
        
        sut.didFetchTask(task)
        
        XCTAssertEqual(router.shownDetailTask?.id, "1")
        XCTAssertEqual(router.shownDetailTask?.title, "Task 1")
    }
    
    func test_didDeleteTask_callsViewDeleteTask() {
        sut.didDeleteTask(id: "1")
        
        XCTAssertEqual(view.deletedTaskID, "1")
    }
    
    func test_didFetchTasks_mapsTasksToViewModelsAndShowsThem() {
        let date = Date()
        let tasks = [
            TaskModel(
                id: "1",
                title: "Task 1",
                taskDescription: "Description 1",
                date: date,
                isReady: false
            ),
            TaskModel(
                id: "2",
                title: nil,
                taskDescription: "Only description",
                date: date,
                isReady: true
            )
        ]
        
        sut.didFetchTasks(tasks)
        
        XCTAssertEqual(view.shownTasks.count, 2)
        
        XCTAssertEqual(view.shownTasks[0].id, "1")
        XCTAssertEqual(view.shownTasks[0].title, "Task 1")
        XCTAssertEqual(view.shownTasks[0].description, "Description 1")
        XCTAssertEqual(view.shownTasks[0].isReady, false)
        
        XCTAssertEqual(view.shownTasks[1].id, "2")
        XCTAssertEqual(view.shownTasks[1].title, nil)
        XCTAssertEqual(view.shownTasks[1].description, "Only description")
        XCTAssertEqual(view.shownTasks[1].isReady, true)
    }
}

final class MockTaskListView: TaskListViewControllerProtocol {
    var shownTasks: [TaskListItemViewModel] = []
    var deletedTaskID: String?
    
    func showTasks(_ tasks: [TaskListItemViewModel]) {
        shownTasks = tasks
    }
    
    func deleteTask(id: String) {
        deletedTaskID = id
    }
}

final class MockTaskListPresenterInteractor: TaskListInteractorProtocol {
    var didCallFetchAllTasks = false
    var deletedTaskID: String?
    var fetchedTaskID: String?
    var fetchedTaskForShareID: String?
    var toggledTaskID: String?
    var searchedQuery: String?
    
    func fetchAllTasks() {
        didCallFetchAllTasks = true
    }
    
    func deleteTask(by id: String) {
        deletedTaskID = id
    }
    
    func fetchTask(by id: String) {
        fetchedTaskID = id
    }
    
    func fetchTaskForShare(by id: String) {
        fetchedTaskForShareID = id
    }
    
    func toggleReady(for id: String) {
        toggledTaskID = id
    }
    
    func searchTasks(query: String) {
        searchedQuery = query
    }
}

final class MockTaskListPresenterRouter: TaskListRouterProtocol {
    var shownDetailTask: TaskModel?
    var didCallShowCreateTask = false
    var sharedText: String?
    
    func showDetail(task: TaskModel) {
        shownDetailTask = task
    }
    
    func showCreateTask() {
        didCallShowCreateTask = true
    }
    
    func showShare(text: String) {
        sharedText = text
    }
}
