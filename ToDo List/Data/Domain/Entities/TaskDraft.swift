//
//  TaskDraft.swift
//  ToDo List
//
//  Created by Pavel on 19.04.2026.
//

import Foundation

struct TaskDraft {
    let title: String
    let taskDescription: String?
    
    var normalizedTitle: String {
        title.trimmingCharacters(in: .whitespacesAndNewlines)
    }
    
    var normalizedDescription: String? {
        let trimmed = taskDescription?.trimmingCharacters(in: .whitespacesAndNewlines)
        return trimmed?.isEmpty == true ? nil : trimmed
    }
    
    var isEmpty: Bool {
        normalizedTitle.isEmpty && normalizedDescription == nil
    }
}
