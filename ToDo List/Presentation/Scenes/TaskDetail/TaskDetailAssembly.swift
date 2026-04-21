//
//  TaskDetailAssembly.swift
//  ToDo List
//
//  Created by Pavel on 18.04.2026.
//

import UIKit

final class TaskDetailAssembly {
    
    private let storage: StorageServiceProtocol
    
    init(storage: StorageServiceProtocol) {
        self.storage = storage
    }
    
    func build(with task: TaskModel?) -> UIViewController {
        
        let router = TaskDetailRouter()
        let presenter = TaskDetailPresenter(task: task)
        
        let interactor = TaskDetailInteractor(
            output: presenter,
            updateTaskUseCase: UpdateTaskUseCase(storage: storage),
            createTaskUseCase: CreateTaskUseCase(storage: storage)
        )
        
        let viewController = TaskDetailViewController(presenter: presenter)
        
        presenter.view = viewController
        presenter.interactor = interactor
        presenter.router = router
        router.viewController = viewController
        
        return viewController
        
    }
}
