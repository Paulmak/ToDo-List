//
//  DeleteTaskUseCase.swift
//  ToDo List
//
//  Created by Pavel on 17.04.2026.
//

import Foundation

protocol DeleteTaskUseCaseProtocol {
    func delete(id: String, completion: (() -> Void)?)
}

final class DeleteTaskUseCase: DeleteTaskUseCaseProtocol {
    
    private let storage: StorageServiceProtocol
    
    init(storage: StorageServiceProtocol) {
        self.storage = storage
    }
    
    func delete(id: String, completion: (() -> Void)?) {
        storage.delete(id: id, completion: completion)
    }
}
