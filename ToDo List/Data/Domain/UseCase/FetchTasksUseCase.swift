//
//  FetchTaskUseCase.swift
//  ToDo List
//
//  Created by Pavel on 17.04.2026.
//

import Foundation

protocol FetchTasksUseCaseProtocol {
    func getAllTasks(completion: (([TaskModel]) -> Void)?)
    func getTask(id: String, completion: @escaping (TaskModel?) -> Void)
}

final class FetchTasksUseCase: FetchTasksUseCaseProtocol {
    
    private let storage: StorageServiceProtocol
    
    init(storage: StorageServiceProtocol) {
        self.storage = storage
    }
    
    func getAllTasks(completion: (([TaskModel]) -> Void)?) {
        storage.getAllTasks(completion: completion)
    }
    
    func getTask(id: String, completion: @escaping (TaskModel?) -> Void) {
        storage.getTask(id: id, completion: completion)
    }
}
