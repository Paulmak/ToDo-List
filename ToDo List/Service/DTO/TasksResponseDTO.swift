//
//  TasksResponseDTO.swift
//  ToDo List
//
//  Created by Pavel on 20.04.2026.
//

import Foundation

struct TasksResponseDTO: Decodable {
    let todos: [TaskDTO]
}

struct TaskDTO: Decodable {
    let id: Int
    let todo: String
    let completed: Bool
}

extension TaskDTO {
    
    func toTaskModel() -> TaskModel {
        TaskModel(
            id: "remote-\(id)",
            title: todo,
            taskDescription: nil,
            date: Date(),
            isReady: completed
        )
    }
}
