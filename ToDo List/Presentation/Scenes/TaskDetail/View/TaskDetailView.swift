//
//  TaskDetailView.swift
//  ToDo List
//
//  Created by Pavel on 18.04.2026.
//

import UIKit

final class TaskDetailView: UIView {
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        backgroundColor = ColorAssets.viewBackgroundColor
        configureSubviews()
        configureConstaints()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private(set) lazy var titleTextView: UITextView = {
        let textView = UITextView()
        textView.font = .systemFont(ofSize: 34, weight: .bold)
        textView.textColor = ColorAssets.baseTextColor
        textView.backgroundColor = .clear
        textView.isScrollEnabled = false
        textView.translatesAutoresizingMaskIntoConstraints = false
        return textView
    }()
    
    private(set) lazy var descriptionTextView: UITextView = {
        let textView = UITextView()
        textView.font = .systemFont(ofSize: 16, weight: .regular)
        textView.textColor = ColorAssets.baseTextColor
        textView.backgroundColor = .clear
        textView.translatesAutoresizingMaskIntoConstraints = false
        return textView
    }()
    
    private(set) lazy var taskDateLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 12, weight: .regular)
        label.textColor = ColorAssets.additionalTextColor
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    private func configureSubviews() {
        addSubview(titleTextView)
        addSubview(descriptionTextView)
        addSubview(taskDateLabel)
    }
    
    private func configureConstaints() {
        
        NSLayoutConstraint.activate([
            titleTextView.topAnchor.constraint(equalTo: safeAreaLayoutGuide.topAnchor, constant: 8),
            titleTextView.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 20),
            titleTextView.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -20),
            
            taskDateLabel.topAnchor.constraint(equalTo: titleTextView.bottomAnchor, constant: 8),
            taskDateLabel.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 20),
            taskDateLabel.bottomAnchor.constraint(equalTo: descriptionTextView.topAnchor, constant: -16),
            
            descriptionTextView.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 20),
            descriptionTextView.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -20),
            descriptionTextView.bottomAnchor.constraint(equalTo: safeAreaLayoutGuide.bottomAnchor, constant: -10)
        ])
    }
}
