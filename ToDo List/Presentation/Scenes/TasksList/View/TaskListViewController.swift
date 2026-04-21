//
//  ViewController.swift
//  ToDo List
//
//  Created by Pavel on 15.04.2026.
//

import UIKit

protocol TaskListViewControllerProtocol: AnyObject {
    func showTasks(_ tasks: [TaskListItemViewModel])
    func deleteTask(id: String)
}

final class TaskListViewController: UIViewController, TaskListViewControllerProtocol {
    
    private let taskListView = TaskListView()
    private var tasks: [TaskListItemViewModel] = []
    private var contextMenuIndexPath: IndexPath?
    
    private let presenter: TaskListPresenterProtocol
    
    init(presenter: TaskListPresenterProtocol) {
        self.presenter = presenter
        super.init(nibName: nil, bundle: nil)
        customizeBackButton()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        taskListView.tableView.dataSource = self
        taskListView.tableView.delegate = self
        taskListView.searchBar.delegate = self
        
        addGestures()
    }
    
    override func loadView() {
        view = taskListView
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        presenter.fetchAllTasks()
    }
    
    func showTasks(_ tasks: [TaskListItemViewModel]) {
        self.tasks = tasks
        updateBottomBar()
        taskListView.tableView.reloadData()
    }
    
    private func addGestures() {
        let tap = UITapGestureRecognizer(target: self, action: #selector(createTapped))
        taskListView.createImage.addGestureRecognizer(tap)
    }
    
    private func customizeBackButton() {
        let backButton = UIBarButtonItem()
        backButton.title = "Назад"
        backButton.tintColor = ColorAssets.tabBarTintColor
        
        navigationItem.backBarButtonItem = backButton
    }
    
    func deleteTask(id: String) {
        guard let index = tasks.firstIndex(where: { $0.id == id }) else { return }
        
        tasks.remove(at: index)
        updateBottomBar()
        
        let indexPath = IndexPath(row: index, section: 0)
        taskListView.tableView.performBatchUpdates {
            taskListView.tableView.deleteRows(at: [indexPath], with: .automatic)
        }
    }
    
    private func updateBottomBar() {
        taskListView.bottomBarLabel.text = "\(tasks.count) Задач"
    }
    
    @objc
    private func createTapped() {
        presenter.didTapCreateTask()
    }
}

extension TaskListViewController: UITableViewDataSource {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        tasks.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: String(describing: TaskCell.self), for: indexPath)
        if let cell = cell as? TaskCell {
            let item = tasks[indexPath.row]
            cell.configure(with: item)
            cell.onCheckTap = { [weak self] in
                self?.presenter.didTapToggleReady(id: item.id)
            }
        }
        return cell
    }
}

extension TaskListViewController: UITableViewDelegate {
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        presenter.didSelectTask(id: tasks[indexPath.row].id)
    }
    
    func tableView(
        _ tableView: UITableView,
        contextMenuConfigurationForRowAt indexPath: IndexPath,
        point: CGPoint
    ) -> UIContextMenuConfiguration? {
        contextMenuIndexPath = indexPath
        let item = tasks[indexPath.row]
        
        return UIContextMenuConfiguration(identifier: nil, previewProvider: nil) { [weak self] _ in
            
            let edit = UIAction(
                title: "Редактировать",
                image: UIImage(systemName: "square.and.pencil")
            ) { _ in
                self?.presenter.didRequestEditTask(id: item.id)
            }
            
            let share = UIAction(
                title: "Поделиться",
                image: UIImage(systemName: "square.and.arrow.up")
            ) { _ in
                self?.presenter.didRequestShareTask(id: item.id)
            }
            
            let delete = UIAction(
                title: "Удалить",
                image: UIImage(systemName: "trash"),
                attributes: .destructive
            ) { _ in
                self?.presenter.didRequestDeleteTask(id: item.id)
            }
            
            return UIMenu(title: "", children: [edit, share, delete])
        }
    }
    
    func tableView(
        _ tableView: UITableView,
        previewForHighlightingContextMenuWithConfiguration configuration: UIContextMenuConfiguration
    ) -> UITargetedPreview? {
        makeClearPreview(for: tableView)
    }
    
    func tableView(
        _ tableView: UITableView,
        previewForDismissingContextMenuWithConfiguration configuration: UIContextMenuConfiguration
    ) -> UITargetedPreview? {
        makeClearPreview(for: tableView)
    }
    
    private func makeClearPreview(for tableView: UITableView) -> UITargetedPreview? {
        guard
            let indexPath = contextMenuIndexPath,
            let cell = tableView.cellForRow(at: indexPath)
        else {
            return nil
        }
        
        let parameters = UIPreviewParameters()
        parameters.backgroundColor = ColorAssets.tabBarColor
        
        return UITargetedPreview(view: cell.contentView, parameters: parameters)
    }
}

extension TaskListViewController: UISearchBarDelegate {
    func searchBar(_ searchBar: UISearchBar, textDidChange searchText: String) {
        presenter.searchTasks(query: searchText)
    }
}

