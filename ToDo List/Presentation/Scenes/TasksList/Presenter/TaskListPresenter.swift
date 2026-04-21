//
//  TaskListPresenter.swift
//  ToDo List
//
//  Created by Pavel on 15.04.2026.
//

import Foundation

protocol TaskListPresenterProtocol: AnyObject {
    func fetchAllTasks()
    func didSelectTask(id: String)
    func didTapCreateTask()
    func didTapToggleReady(id: String)
    func didRequestEditTask(id: String)
    func didRequestDeleteTask(id: String)
    func didRequestShareTask(id: String)
    func searchTasks(query: String)
}

final class TaskListPresenter: TaskListPresenterProtocol {
    
    weak var view: TaskListViewControllerProtocol?
    var interactor: TaskListInteractorProtocol?
    var router: TaskListRouterProtocol?
    
    func fetchAllTasks() {
        interactor?.fetchAllTasks()
    }
    
    func didSelectTask(id: String) {
        interactor?.fetchTask(by: id)
    }
    
    func didTapCreateTask() {
        router?.showCreateTask()
    }
    
    func didTapToggleReady(id: String) {
        interactor?.toggleReady(for: id)
    }
    
    func didRequestEditTask(id: String) {
        interactor?.fetchTask(by: id)
    }
    
    func didRequestDeleteTask(id: String) {
        interactor?.deleteTask(by: id)
    }
    
    func didRequestShareTask(id: String) {
        interactor?.fetchTaskForShare(by: id)
    }
    
    func searchTasks(query: String) {
        if query.isEmpty {
            interactor?.fetchAllTasks()
        } else {
            interactor?.searchTasks(query: query)
        }
    }
    
    private func makeShareText(from task: TaskModel) -> String {
        let title = task.title ?? ""
        let description = task.taskDescription ?? ""
        
        return "\(title)\n\(description)"
    }
}

extension TaskListPresenter: TaskListInteractorOutput {
    
    func didFetchTasks(_ tasks: [TaskModel]) {
        let viewModels = tasks.map {
            TaskListItemViewModel(
                id: $0.id,
                title: $0.title,
                description: $0.taskDescription,
                dateText: DateFormatter.taskDate.string(from: $0.date),
                isReady: $0.isReady
            )
        }
        
        view?.showTasks(viewModels)
    }
    
    func didFetchTask(_ task: TaskModel) {
        router?.showDetail(task: task)
    }
    
    func didDeleteTask(id: String) {
        view?.deleteTask(id: id)
    }
    
    func didFindTasks(_ tasks: [TaskModel]) {
        let viewModels = tasks.map {
            TaskListItemViewModel(
                id: $0.id,
                title: $0.title,
                description: $0.taskDescription,
                dateText: DateFormatter.taskDate.string(from: $0.date),
                isReady: $0.isReady
            )
        }
        view?.showTasks(viewModels)
    }
    
    func didFetchTaskForShare(_ task: TaskModel) {
        let text = makeShareText(from: task)
        router?.showShare(text: text)
    }
}
