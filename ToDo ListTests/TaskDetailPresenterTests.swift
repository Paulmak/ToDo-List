//
//  TaskDetailPresenterTests.swift
//  ToDo ListTests
//
//  Created by Pavel on 21.04.2026.
//

import XCTest
@testable import ToDo_List

final class TaskDetailPresenterTests: XCTestCase {
    
    private var view: MockTaskDetailView!
    private var interactor: MockTaskDetailPresenterInteractor!
    private var router: MockTaskDetailRouter!
    private var sut: TaskDetailPresenter!
    
    override func setUp() {
        super.setUp()
        
        view = MockTaskDetailView()
        interactor = MockTaskDetailPresenterInteractor()
        router = MockTaskDetailRouter()
        
        sut = TaskDetailPresenter(task: nil)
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
    
    func test_viewIsReady_withInitialTask_showsTask() {
        let task = TaskModel(
            id: "1",
            title: "Title",
            taskDescription: "Desc",
            date: Date(),
            isReady: false
        )
        
        sut = TaskDetailPresenter(task: task)
        sut.view = view
        sut.interactor = interactor
        sut.router = router
        
        sut.viewIsReady()
        
        XCTAssertEqual(view.shownViewModel?.title, "Title")
        XCTAssertEqual(view.shownViewModel?.description, "Desc")
        XCTAssertFalse(view.shownViewModel?.dateText.isEmpty ?? true)
    }
    
    func test_viewIsReady_withoutInitialTask_showsEmpty() {
        sut.viewIsReady()
        
        XCTAssertTrue(view.didShowEmpty)
    }
    
    func test_didTapBack_passesDraftToInteractor() {
        let draft = TaskDraft(title: "Test", taskDescription: "Desc")
        
        sut.didTapBack(draft: draft)
        
        XCTAssertEqual(interactor.receivedDraft?.title, "Test")
        XCTAssertEqual(interactor.receivedDraft?.taskDescription, "Desc")
    }
    
    func test_didFinish_callsRouterClose() {
        sut.didFinish()
        
        XCTAssertTrue(router.didCallClose)
    }
}

final class MockTaskDetailView: TaskDetailViewControllerProtocol {
    var shownViewModel: TaskDetailViewModel?
    var didShowEmpty = false
    
    func show(_ viewModel: TaskDetailViewModel) {
        shownViewModel = viewModel
    }
    
    func showEmpty() {
        didShowEmpty = true
    }
}

final class MockTaskDetailPresenterInteractor: TaskDetailInteractorProtocol {
    var receivedDraft: TaskDraft?
    var receivedInitialTask: TaskModel?
    
    func didTapBack(draft: TaskDraft, initialTask: TaskModel?) {
        receivedDraft = draft
        receivedInitialTask = initialTask
    }
}

final class MockTaskDetailRouter: TaskDetailRouterProtocol {
    var didCallClose = false
    
    func close() {
        didCallClose = true
    }
}
