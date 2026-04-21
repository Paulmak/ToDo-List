//
//  InitialImportUseCase.swift
//  ToDo List
//
//  Created by Pavel on 20.04.2026.
//

import Foundation

protocol InitialImportUseCaseProtocol {
    func performIfNeeded(completion: (() -> Void)?)
}

final class InitialImportUseCase: InitialImportUseCaseProtocol {
    
    private let network: NetworkServiceProtocol
    private let storage: StorageServiceProtocol
    
    private let key = "hasImportedTasks"
    
    init(network: NetworkServiceProtocol, storage: StorageServiceProtocol) {
        self.network = network
        self.storage = storage
    }
    
    func performIfNeeded(completion: (() -> Void)?) {
        let hasImported = UserDefaults.standard.bool(forKey: key)
        
        if hasImported {
            completion?()
            return
        }
        
        network.fetchTasks { [weak self] result in
            switch result {
            case .success(let dtos):
                let tasks = dtos.map { $0.toTaskModel() }
                
                self?.save(tasks: tasks) {
                    UserDefaults.standard.set(true, forKey: self?.key ?? "")
                    completion?()
                }
                
            case .failure:
                completion?()
            }
        }
    }
    
    private func save(tasks: [TaskModel], completion: (() -> Void)?) {
        let group = DispatchGroup()
        
        for task in tasks {
            group.enter()
            storage.insert(task: task) {
                group.leave()
            }
        }
        
        group.notify(queue: .main) {
            completion?()
        }
    }
}
