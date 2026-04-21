//
//  TaskDetailInteractorTests.swift
//  ToDo ListTests
//
//  Created by Pavel on 21.04.2026.
//

import XCTest
@testable import ToDo_List

final class TaskDetailInteractorTests: XCTestCase {
    
    private var output: MockTaskDetailInteractorOutput!
    private var createTaskUseCase: MockCreateTaskUseCase!
    private var updateTaskUseCase: MockUpdateTaskUseCase!
    private var sut: TaskDetailInteractor!
    
    override func setUp() {
        super.setUp()
        
        output = MockTaskDetailInteractorOutput()
        createTaskUseCase = MockCreateTaskUseCase()
        updateTaskUseCase = MockUpdateTaskUseCase()
        
        sut = TaskDetailInteractor(
            output: output,
            updateTaskUseCase: updateTaskUseCase,
            createTaskUseCase: createTaskUseCase
        )
    }
    
    override func tearDown() {
        output = nil
        createTaskUseCase = nil
        updateTaskUseCase = nil
        sut = nil
        
        super.tearDown()
    }
    
    func test_didTapBack_withEmptyDraftAndNoInitialTask_doesNotCallCreate() {
        let draft = TaskDraft(title: "", taskDescription: nil)
        
        sut.didTapBack(draft: draft, initialTask: nil)
        
        XCTAssertFalse(createTaskUseCase.didCallCreate)
        XCTAssertFalse(updateTaskUseCase.didCallUpdate)
        XCTAssertTrue(output.didCallFinish)
    }
    
    func test_didTapBack_withFilledDraftAndNoInitialTask_callsCreate() {
        let draft = TaskDraft(title: "Test", taskDescription: "Description")
        
        sut.didTapBack(draft: draft, initialTask: nil)
        
        XCTAssertTrue(createTaskUseCase.didCallCreate)
        XCTAssertFalse(updateTaskUseCase.didCallUpdate)
        XCTAssertEqual(createTaskUseCase.createdTask?.title, "Test")
        XCTAssertEqual(createTaskUseCase.createdTask?.taskDescription, "Description")
        XCTAssertEqual(createTaskUseCase.createdTask?.isReady, false)
        XCTAssertTrue(output.didCallFinish)
    }
    
    func test_didTapBack_withUnchangedInitialTask_doesNotCallUpdate() {
        let initialTask = TaskModel(
            id: "1",
            title: "Test",
            taskDescription: "Description",
            date: Date(),
            isReady: false
        )
        
        let draft = TaskDraft(title: "Test", taskDescription: "Description")
        
        sut.didTapBack(draft: draft, initialTask: initialTask)
        
        XCTAssertFalse(createTaskUseCase.didCallCreate)
        XCTAssertFalse(updateTaskUseCase.didCallUpdate)
        XCTAssertTrue(output.didCallFinish)
    }
    
    func test_didTapBack_withChangedInitialTask_callsUpdate() {
        let initialTask = TaskModel(
            id: "1",
            title: "Old title",
            taskDescription: "Description",
            date: Date(),
            isReady: false
        )
        
        let draft = TaskDraft(title: "New title", taskDescription: "Description")
        
        sut.didTapBack(draft: draft, initialTask: initialTask)
        
        XCTAssertFalse(createTaskUseCase.didCallCreate)
        XCTAssertTrue(updateTaskUseCase.didCallUpdate)
        XCTAssertEqual(updateTaskUseCase.updatedTask?.id, "1")
        XCTAssertEqual(updateTaskUseCase.updatedTask?.title, "New title")
        XCTAssertEqual(updateTaskUseCase.updatedTask?.taskDescription, "Description")
        XCTAssertTrue(output.didCallFinish)
    }
}

final class MockTaskDetailInteractorOutput: TaskDetailInteractorOutput {
    var didCallFinish = false
    
    func didFinish() {
        didCallFinish = true
    }
}

final class MockCreateTaskUseCase: CreateTaskUseCaseProtocol {
    var didCallCreate = false
    var createdTask: TaskModel?
    
    func create(task: TaskModel, completion: (() -> Void)?) {
        didCallCreate = true
        createdTask = task
        completion?()
    }
}

final class MockUpdateTaskUseCase: UpdateTaskUseCaseProtocol {
    var didCallUpdate = false
    var updatedTask: TaskModel?
    
    func update(task: TaskModel, completion: (() -> Void)?) {
        didCallUpdate = true
        updatedTask = task
        completion?()
    }
}
