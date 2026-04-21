//
//  TaskCell.swift
//  ToDo List
//
//  Created by Pavel on 15.04.2026.
//

import UIKit

final class TaskCell: UITableViewCell {
    
    var onCheckTap: (() -> Void)?
    
    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        selectionStyle = .none
        backgroundColor = .clear
        
        configureSubviews()
        configureConstraints()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func prepareForReuse() {
        super.prepareForReuse()
        
        resetAppearance()
        onCheckTap = nil
    }
    
    func configure(with viewModel: TaskListItemViewModel) {
        
        resetAppearance()
        
        let title = viewModel.title ?? ""
        let description = viewModel.description ?? ""
        
        taskLabel.text = title
        taskDescriptionLabel.text = description
        taskDateLabel.text = viewModel.dateText
        
        if viewModel.isReady {
    
            checkBoxButton.setImage(UIImage(named: "activeIcon"), for: .normal)
            
            let attributed = NSAttributedString(
                string: title,
                attributes: [
                    .strikethroughStyle: NSUnderlineStyle.single.rawValue,
                    .foregroundColor: ColorAssets.additionalTextColor
                ]
            )
            taskLabel.attributedText = attributed
            taskDescriptionLabel.textColor = ColorAssets.additionalTextColor
            
        } else {
            checkBoxButton.setImage(UIImage(named: "inactiveIcon"), for: .normal)
            
            taskLabel.attributedText = NSAttributedString(
                string: title,
                attributes: [
                    .strikethroughStyle: 0,
                    .foregroundColor: ColorAssets.baseTextColor
                ]
            )
            taskDescriptionLabel.textColor = ColorAssets.baseTextColor
        }
    }
    
    private lazy var taskLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 16, weight: .medium)
        label.textColor = ColorAssets.baseTextColor
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    private lazy var taskDescriptionLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 12, weight: .regular)
        label.textColor = ColorAssets.baseTextColor
        label.numberOfLines = 2
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    private lazy var taskDateLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 12, weight: .regular)
        label.textColor = ColorAssets.additionalTextColor
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    private lazy var checkBoxButton: UIButton = {
        let button = UIButton(type: .system)
        button.setImage(UIImage(named: "inactiveIcon"), for: .normal)
        button.tintColor = ColorAssets.tabBarTintColor
        button.translatesAutoresizingMaskIntoConstraints = false
        button.addTarget(self, action: #selector(checkTapped), for: .touchUpInside)
        return button
    }()
    
    @objc
    private func checkTapped() {
        onCheckTap?()
    }
    
    private func resetAppearance() {
        taskLabel.text = nil
        taskLabel.attributedText = nil
        taskDescriptionLabel.text = nil
        taskDateLabel.text = nil
        
        taskDescriptionLabel.textColor = ColorAssets.baseTextColor
        taskDateLabel.textColor = ColorAssets.additionalTextColor
        
        checkBoxButton.setImage(nil, for: .normal)
    }
    
    private func configureSubviews() {
        contentView.addSubview(taskLabel)
        contentView.addSubview(taskDescriptionLabel)
        contentView.addSubview(taskDateLabel)
        contentView.addSubview(checkBoxButton)
    }
    
    private func configureConstraints() {
        NSLayoutConstraint.activate([
            taskLabel.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 12),
            taskLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -20),
            taskLabel.leadingAnchor.constraint(equalTo: checkBoxButton.trailingAnchor, constant: 8),
            taskLabel.bottomAnchor.constraint(equalTo: taskDescriptionLabel.topAnchor, constant: -6),
            
            checkBoxButton.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 12),
            checkBoxButton.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 20),
            checkBoxButton.widthAnchor.constraint(equalToConstant: 24),
            checkBoxButton.heightAnchor.constraint(equalToConstant: 24),
            
            taskDescriptionLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -20),
            taskDescriptionLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 52),
            taskDescriptionLabel.bottomAnchor.constraint(equalTo: taskDateLabel.topAnchor, constant: -6),
            
            taskDateLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -20),
            taskDateLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 52),
            taskDateLabel.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -12),
        ])
    }
}
