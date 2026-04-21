//
//  TaskDetailInteractor.swift
//  ToDo List
//
//  Created by Pavel on 18.04.2026.
//

import Foundation

protocol TaskDetailInteractorProtocol: AnyObject {
    func didTapBack(draft: TaskDraft, initialTask: TaskModel?)
}

protocol TaskDetailInteractorOutput: AnyObject {
    func didFinish()
}

final class TaskDetailInteractor: TaskDetailInteractorProtocol {
    
    weak var output: TaskDetailInteractorOutput?
    
    private let updateTaskUseCase: UpdateTaskUseCaseProtocol
    private let createTaskUseCase: CreateTaskUseCaseProtocol
    
    init(
        output: TaskDetailInteractorOutput,
        updateTaskUseCase: UpdateTaskUseCaseProtocol,
        createTaskUseCase: CreateTaskUseCaseProtocol
    ) {
        self.output = output
        self.updateTaskUseCase = updateTaskUseCase
        self.createTaskUseCase = createTaskUseCase
    }
    
    func didTapBack(draft: TaskDraft, initialTask: TaskModel?) {
        if let initialTask {
            let updatedTask = TaskModel(
                id: initialTask.id,
                title: draft.normalizedTitle,
                taskDescription: draft.normalizedDescription ?? "",
                date: initialTask.date,
                isReady: initialTask.isReady
            )
        
            guard hasChanges(initialTask, updatedTask) else {
                output?.didFinish()
                return
            }
            
            updateTaskUseCase.update(task: updatedTask) { [weak self] in
                self?.output?.didFinish()
            }
        } else {
            guard !draft.isEmpty else {
                output?.didFinish()
                return
            }
            
            let newTask = TaskModel(
                id: UUID().uuidString,
                title: draft.normalizedTitle,
                taskDescription: draft.normalizedDescription ?? "",
                date: Date(),
                isReady: false
            )
            
            createTaskUseCase.create(task: newTask) { [weak self] in
                self?.output?.didFinish()
            }
        }
    }
    
    private func hasChanges(_ lhs: TaskModel, _ rhs: TaskModel) -> Bool {
        lhs.title != rhs.title ||
        lhs.taskDescription != rhs.taskDescription
    }
}
