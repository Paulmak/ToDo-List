//
//  TaskSearchUseCase.swift
//  ToDo List
//
//  Created by Pavel on 20.04.2026.
//

import Foundation

protocol SearchTaskUseCaseProtocol: AnyObject {
    func searchTasks(query: String, completion: @escaping ([TaskModel]) -> Void)
}

final class SearchTaskUseCase: SearchTaskUseCaseProtocol {
    private let storage: StorageServiceProtocol
    
    init(storage: StorageServiceProtocol) {
        self.storage = storage
    }
    
    func searchTasks(query: String, completion: @escaping ([TaskModel]) -> Void) {
        storage.getAllTasks { tasks in
            let normalizedQuery = query.lowercased()
            
            let filteredTasks = tasks.filter {
                let title = $0.title?.lowercased() ?? ""
                let description = $0.taskDescription?.lowercased() ?? ""
                
                return title.contains(normalizedQuery) || description.contains(normalizedQuery)
            }
            
            completion(filteredTasks)
        }
    }
}
