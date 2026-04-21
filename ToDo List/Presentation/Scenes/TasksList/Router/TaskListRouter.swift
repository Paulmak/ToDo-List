//
//  TaskListRouter.swift
//  ToDo List
//
//  Created by Pavel on 15.04.2026.
//

import UIKit

protocol TaskListRouterProtocol {
    func showDetail(task: TaskModel)
    func showCreateTask()
    func showShare(text: String)
}

final class TaskListRouter: TaskListRouterProtocol {
    
    weak var viewController: UIViewController?
    private let taskDetailAssembly: TaskDetailAssembly
    
    init(taskDetailAssembly: TaskDetailAssembly) {
        self.taskDetailAssembly = taskDetailAssembly
    }
    
    func showDetail(task: TaskModel) {
        let vc = taskDetailAssembly.build(with: task)
        viewController?.navigationController?.pushViewController(vc, animated: true)
    }
    
    func showCreateTask() {
        let vc = taskDetailAssembly.build(with: nil)
        viewController?.navigationController?.pushViewController(vc, animated: true)
    }
    
    func showShare(text: String) {
        let activityVC = UIActivityViewController(activityItems: [text], applicationActivities: nil)
        viewController?.present(activityVC, animated: true)
    }
}
