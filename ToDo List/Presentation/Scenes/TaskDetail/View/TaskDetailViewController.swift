//
//  TaskDetailViewController.swift
//  ToDo List
//
//  Created by Pavel on 18.04.2026.
//

import UIKit

protocol TaskDetailViewControllerProtocol: AnyObject {
    func show(_ viewModel: TaskDetailViewModel)
    func showEmpty()
    
}

final class TaskDetailViewController: UIViewController, TaskDetailViewControllerProtocol {
    
    private let taskDetailView = TaskDetailView()
    private let presenter: TaskDetailPresenterProtocol
    
    init(presenter: TaskDetailPresenterProtocol) {
        self.presenter = presenter
        super.init(nibName: nil, bundle: nil)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        bindTextInputs()
        setupBackButton()
        presenter.viewIsReady()
    }
    
    override func loadView() {
        view = taskDetailView
    }
    
    private func bindTextInputs() {
        taskDetailView.titleTextView.delegate = self
        taskDetailView.descriptionTextView.delegate = self
    }
    
    private func setupBackButton() {
        navigationItem.hidesBackButton = true
        let backButton = UIBarButtonItem(
            title: "Назад",
            style: .plain,
            target: self,
            action: #selector(backTapped)
        )
        backButton.tintColor = ColorAssets.tabBarTintColor
        
        navigationItem.leftBarButtonItem = backButton
    }
    
    private func applyPlaceholdersWhenNeeded(_ textView: UITextView) {
        if textView.text.isEmpty {
            if textView === taskDetailView.titleTextView {
                textView.text = "Введите текст задачи"
            } else {
                textView.text = "Введите описание задачи"
            }
            textView.textColor = .gray
        }
    }
    
    func show(_ viewModel: TaskDetailViewModel) {
        let title = viewModel.title ?? ""
        let description = viewModel.description ?? ""
          
        taskDetailView.titleTextView.text = title
        taskDetailView.titleTextView.textColor = title.isEmpty ? .gray : ColorAssets.baseTextColor
        
        taskDetailView.descriptionTextView.text = description
        taskDetailView.descriptionTextView.textColor =
        (viewModel.description?.isEmpty ?? true)
        ? .gray
        : ColorAssets.baseTextColor
        
        taskDetailView.taskDateLabel.text = viewModel.dateText
        
        applyPlaceholdersWhenNeeded(taskDetailView.titleTextView)
        applyPlaceholdersWhenNeeded(taskDetailView.descriptionTextView)
    }
    
    func showEmpty() {
        taskDetailView.titleTextView.text = ""
        taskDetailView.descriptionTextView.text = ""
        taskDetailView.taskDateLabel.text = DateFormatter.taskDate.string(from: Date())
        
        applyPlaceholdersWhenNeeded(taskDetailView.titleTextView)
        applyPlaceholdersWhenNeeded(taskDetailView.descriptionTextView)
    }
    
    private func makeDraft() -> TaskDraft {
        let title: String
        if taskDetailView.titleTextView.textColor == .gray {
            title = ""
        } else {
            title = taskDetailView.titleTextView.text ?? ""
        }
        
        let description: String?
        if taskDetailView.descriptionTextView.textColor == .gray {
            description = nil
        } else {
            description = taskDetailView.descriptionTextView.text
        }
        
        return TaskDraft(
            title: title,
            taskDescription: description
        )
    }
    
    @objc
    private func backTapped() {
        presenter.didTapBack(draft: makeDraft())
    }
}

extension TaskDetailViewController: UITextViewDelegate {
    func textViewDidBeginEditing(_ textView: UITextView) {
        if textView.textColor == .gray {
            textView.text = nil
            textView.textColor = ColorAssets.baseTextColor
        }
    }
    
    func textViewDidEndEditing(_ textView: UITextView) {
        applyPlaceholdersWhenNeeded(taskDetailView.titleTextView)
        applyPlaceholdersWhenNeeded(taskDetailView.descriptionTextView)
    }
}
