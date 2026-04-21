//
//  TaskListAssembly.swift
//  ToDo List
//
//  Created by Pavel on 17.04.2026.
//

import UIKit

struct TaskListAssembly {
    
    private let storage: StorageServiceProtocol
    private let network: NetworkServiceProtocol
    
    init(storage: StorageServiceProtocol, network: NetworkServiceProtocol = NetworkService()) {
        self.storage = storage
        self.network = network
    }
    
    func build() -> UIViewController {
        
        let taskDetailAssembly = TaskDetailAssembly(storage: storage)
        let router = TaskListRouter(taskDetailAssembly: taskDetailAssembly)
        let presenter = TaskListPresenter()
        
        let interactor = TaskListInteractor(
            output: presenter,
            updateTaskUseCase: UpdateTaskUseCase(storage: storage),
            deleteTaskUseCase: DeleteTaskUseCase(storage: storage),
            fetchTasksUseCase: FetchTasksUseCase(storage: storage),
            initialImportUseCase: InitialImportUseCase(network: network, storage: storage),
            searchTaskUseCase: SearchTaskUseCase(storage: storage)
            )
        
        let viewController = TaskListViewController(presenter: presenter)
        
        presenter.view = viewController
        presenter.interactor = interactor
        presenter.router = router
        router.viewController = viewController
        
        return viewController
        
    }
}
