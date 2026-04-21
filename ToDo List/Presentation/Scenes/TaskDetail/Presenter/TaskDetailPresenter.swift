//
//  TaskDetailPresenter.swift
//  ToDo List
//
//  Created by Pavel on 18.04.2026.
//

import Foundation

protocol TaskDetailPresenterProtocol: AnyObject {
    func viewIsReady()
    func didTapBack(draft: TaskDraft)
}

final class TaskDetailPresenter: TaskDetailPresenterProtocol {
    
    weak var view: TaskDetailViewControllerProtocol?
    var interactor: TaskDetailInteractorProtocol?
    var router: TaskDetailRouterProtocol?
    
    private let task: TaskModel?
    
    init(task: TaskModel?) {
        self.task = task
    }
    
    func viewIsReady() {
        if let task {
            let viewModel = TaskDetailViewModel(
                title: task.title,
                description: task.taskDescription,
                dateText: DateFormatter.taskDate.string(from: task.date)
            )
            view?.show(viewModel)
        } else {
            view?.showEmpty()
        }
    }
    
    func didTapBack(draft: TaskDraft) {
        interactor?.didTapBack(draft: draft, initialTask: task)
    }
}

extension TaskDetailPresenter: TaskDetailInteractorOutput {
    func didFinish() {
        router?.close()
    }
}

