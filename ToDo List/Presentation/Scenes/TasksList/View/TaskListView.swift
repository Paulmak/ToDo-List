//
//  TaskListView.swift
//  ToDo List
//
//  Created by Pavel on 15.04.2026.
//

import UIKit

final class TaskListView: UIView {
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        
        configureSubviews()
        configureConstraints()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private let headerLabel: UILabel = {
        let label = UILabel()
        label.text = "Задачи"
        label.textColor = ColorAssets.baseTextColor
        label.font = .systemFont(ofSize: 34, weight: .bold)
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    private(set) lazy var searchBar: UISearchBar = {
        let searchBar = UISearchBar()
        searchBar.backgroundColor = .clear
        searchBar.searchBarStyle = .minimal
        searchBar.showsBookmarkButton = true
        searchBar.setImage(UIImage(systemName: "mic.fill"), for: .bookmark, state: .normal)
        searchBar.translatesAutoresizingMaskIntoConstraints = false
        
        if let textField = searchBar.value(forKey: "searchField") as? UITextField {
            textField.textColor = ColorAssets.baseTextColor
            textField.attributedPlaceholder = NSAttributedString(
                string: "Search",
                attributes: [.foregroundColor: ColorAssets.additionalTextColor]
            )
        }
        return searchBar
    }()
    
    private(set) lazy var bottomBarLabel: UILabel = {
        let label = UILabel()
        label.textColor = ColorAssets.baseTextColor
        label.font = .systemFont(ofSize: 11, weight: .regular)
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    private(set) lazy var createImage: UIImageView = {
        let view = UIImageView()
        view.image = UIImage(named: "createIcon")
        view.contentMode = .scaleAspectFit
        view.isUserInteractionEnabled = true 
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()
    
    private lazy var bottomBar: UIView = {
        let bottomBar = UIView()
        bottomBar.backgroundColor = ColorAssets.tabBarColor
        bottomBar.translatesAutoresizingMaskIntoConstraints = false
        return bottomBar
    }()
    
    private(set) lazy var tableView: UITableView = {
        let tableView = UITableView()
        tableView.backgroundColor = ColorAssets.viewBackgroundColor
        tableView.separatorColor = .gray
        tableView.register(TaskCell.self, forCellReuseIdentifier: String(describing: TaskCell.self))
        tableView.translatesAutoresizingMaskIntoConstraints = false
        return tableView
    }()
    
    private func configureSubviews() {
        addSubview(headerLabel)
        addSubview(searchBar)
        addSubview(tableView)
        addSubview(bottomBar)
        bottomBar.addSubview(createImage)
        bottomBar.addSubview(bottomBarLabel)
    }
    
    private func configureConstraints() {
        NSLayoutConstraint.activate([
            headerLabel.topAnchor.constraint(equalTo: safeAreaLayoutGuide.topAnchor, constant: 15),
            headerLabel.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 20),
            
            searchBar.topAnchor.constraint(equalTo: headerLabel.bottomAnchor, constant: 10),
            searchBar.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 20),
            searchBar.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -20),
            
            tableView.topAnchor.constraint(equalTo: searchBar.bottomAnchor, constant: 16),
            tableView.leadingAnchor.constraint(equalTo: leadingAnchor),
            tableView.trailingAnchor.constraint(equalTo: trailingAnchor),
            tableView.bottomAnchor.constraint(equalTo: bottomBar.topAnchor, constant: -10),
            
            bottomBar.leadingAnchor.constraint(equalTo: leadingAnchor),
            bottomBar.trailingAnchor.constraint(equalTo: trailingAnchor),
            bottomBar.bottomAnchor.constraint(equalTo: bottomAnchor),
            bottomBar.heightAnchor.constraint(equalToConstant: 83),
            
            createImage.topAnchor.constraint(equalTo: bottomBar.topAnchor, constant: 8),
            createImage.trailingAnchor.constraint(equalTo: bottomBar.trailingAnchor, constant: -8),
            createImage.bottomAnchor.constraint(equalTo: bottomBar.bottomAnchor, constant: -8),
            
            bottomBarLabel.topAnchor.constraint(equalTo: bottomBar.topAnchor, constant: 20.5),
            bottomBarLabel.centerXAnchor.constraint(equalTo: bottomBar.centerXAnchor),
            bottomBarLabel.bottomAnchor.constraint(equalTo: bottomBar.bottomAnchor, constant: -15.5)
        ])
    }
}
