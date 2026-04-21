//
//  TaskDetailRouter.swift
//  ToDo List
//
//  Created by Pavel on 18.04.2026.
//

import UIKit

protocol TaskDetailRouterProtocol: AnyObject {
    func close()
}

final class TaskDetailRouter: TaskDetailRouterProtocol {
    
    weak var viewController: UIViewController?
    
    func close() {
        viewController?.navigationController?.popViewController(animated: true)
    }
}
