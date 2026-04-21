//
//  UpdateTaskUseCase.swift
//  ToDo List
//
//  Created by Pavel on 17.04.2026.
//

import Foundation

protocol UpdateTaskUseCaseProtocol: AnyObject {
    func update(task: TaskModel, completion: (() -> Void)?)
}

final class UpdateTaskUseCase: UpdateTaskUseCaseProtocol {
    
    private let storage: StorageServiceProtocol
    
    init(storage: StorageServiceProtocol) {
        self.storage = storage
    }
    
    func update(task: TaskModel, completion: (() -> Void)?) {
        storage.update(task: task, completion: completion)
    }
}
