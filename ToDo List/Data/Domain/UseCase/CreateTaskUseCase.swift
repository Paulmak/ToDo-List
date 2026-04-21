//
//  CreateTaskUseCase.swift
//  ToDo List
//
//  Created by Pavel on 15.04.2026.
//

import Foundation

protocol CreateTaskUseCaseProtocol {
    func create(task: TaskModel, completion: (() -> Void)?)
}

final class CreateTaskUseCase: CreateTaskUseCaseProtocol {
    
    private let storage: StorageServiceProtocol
    
    init(storage: StorageServiceProtocol) {
        self.storage = storage
    }
    
    func create(task: TaskModel, completion: (() -> Void)?) {
        storage.insert(task: task, completion: completion)
    }
}
