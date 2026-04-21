//
//  TaskListInteractor.swift
//  ToDo List
//
//  Created by Pavel on 15.04.2026.
//

import Foundation

protocol TaskListInteractorProtocol: AnyObject {
    func fetchAllTasks()
    func deleteTask(by id: String)
    func fetchTask(by id: String)
    func toggleReady(for id: String)
    func searchTasks(query: String)
    func fetchTaskForShare(by id: String)
}

protocol TaskListInteractorOutput: AnyObject {
    func didFetchTasks(_ tasks: [TaskModel])
    func didFetchTask(_ task: TaskModel)
    func didDeleteTask(id: String)
    func didFindTasks(_ tasks: [TaskModel])
    func didFetchTaskForShare(_ task: TaskModel)
}

final class TaskListInteractor: TaskListInteractorProtocol {
    
    weak var output: TaskListInteractorOutput?
    
    private let updateTaskUseCase: UpdateTaskUseCaseProtocol
    private let deleteTaskUseCase: DeleteTaskUseCaseProtocol
    private let fetchTasksUseCase: FetchTasksUseCaseProtocol
    private let initialImportUseCase: InitialImportUseCaseProtocol
    private let searchTaskUseCase: SearchTaskUseCaseProtocol
    
    init(
        output: TaskListInteractorOutput,
        updateTaskUseCase: UpdateTaskUseCaseProtocol,
        deleteTaskUseCase: DeleteTaskUseCaseProtocol,
        fetchTasksUseCase: FetchTasksUseCaseProtocol,
        initialImportUseCase: InitialImportUseCaseProtocol,
        searchTaskUseCase: SearchTaskUseCaseProtocol
    ) {
        self.output = output
        self.updateTaskUseCase = updateTaskUseCase
        self.deleteTaskUseCase = deleteTaskUseCase
        self.fetchTasksUseCase = fetchTasksUseCase
        self.initialImportUseCase = initialImportUseCase
        self.searchTaskUseCase = searchTaskUseCase
    }
    
    func fetchTask(by id: String) {
        fetchTasksUseCase.getTask(id: id) { [weak self] task in
            guard let task else { return }
            self?.output?.didFetchTask(task)
        }
    }
    
    func fetchAllTasks() {
        initialImportUseCase.performIfNeeded { [weak self] in
            self?.fetchTasksUseCase.getAllTasks { tasks in
                self?.output?.didFetchTasks(tasks)
            }
        }
    }
    
    func deleteTask(by id: String) {
        deleteTaskUseCase.delete(id: id) { [weak self] in
            self?.output?.didDeleteTask(id: id)
        }
    }
    
    func toggleReady(for id: String) {
        fetchTasksUseCase.getTask(id: id) { [weak self] task in
            guard let self, let task else { return }
            
            let updatedTask = TaskModel(
                id: task.id,
                title: task.title,
                taskDescription: task.taskDescription,
                date: task.date,
                isReady: !task.isReady
            )
            
            self.updateTaskUseCase.update(task: updatedTask) { [weak self] in
                self?.fetchAllTasks()
            }
        }
    }
    
    func searchTasks(query: String) {
        if query.isEmpty {
            fetchTasksUseCase.getAllTasks { [weak self] tasks in
                self?.output?.didFindTasks(tasks)
            }
        } else {
            searchTaskUseCase.searchTasks(query: query) { [weak self] tasks in
                self?.output?.didFindTasks(tasks)
            }
        }
    }
    
    func fetchTaskForShare(by id: String) {
        fetchTasksUseCase.getTask(id: id) { [weak self] task in
            guard let task else { return }
            self?.output?.didFetchTaskForShare(task)
        }
    }
}
