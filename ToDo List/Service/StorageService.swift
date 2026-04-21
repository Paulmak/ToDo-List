//
//  StorageService.swift
//  ToDo List
//
//  Created by Pavel on 15.04.2026.
//

import CoreData

protocol StorageServiceProtocol {
    func insert(task: TaskModel, completion: (() -> Void)?)
    func getAllTasks(completion: (([TaskModel]) -> Void)?)
    func getTask(id: String, completion: @escaping (TaskModel?) -> Void)
    func update(task: TaskModel, completion: (() -> Void)?)
    func delete(id: String, completion: (() -> Void)?)
}

final class StorageService: StorageServiceProtocol {
    
    private lazy var persistentContainer: NSPersistentContainer = {
        let container = NSPersistentContainer(name: "CoreData")
        container.loadPersistentStores { storeDescription, error in
            if let error = error as? NSError {
                fatalError("Failed to load persistent stores: \(error), \(error.userInfo)")
            }
        }
        container.viewContext.automaticallyMergesChangesFromParent = true
        return container
    }()
    
    func insert(task: TaskModel,
                completion: (() -> Void)?
    ) {
        let context = persistentContainer.newBackgroundContext()
        context.perform { [weak self] in
            let entity = TaskEntity(context: context)
            entity.id = task.id
            entity.title = task.title
            entity.taskDescription = task.taskDescription
            entity.date = task.date
            entity.isReady = task.isReady
            
            self?.save(context, completion: completion)
        }
    }
    
    func getAllTasks(completion: (([TaskModel]) -> Void)?) {
        let context = persistentContainer.newBackgroundContext()
        
        context.perform {
            let request: NSFetchRequest<TaskEntity> = TaskEntity.fetchRequest()
            request.sortDescriptors = [
                NSSortDescriptor(key: "date", ascending: false)
            ]
            
            let entities = (try? context.fetch(request)) ?? []
            
            let tasks = entities.map {
                TaskModel(
                    id: $0.id ?? "",
                    title: $0.title,
                    taskDescription: $0.taskDescription,
                    date: $0.date ?? Date(),
                    isReady: $0.isReady
                )
            }
            
            DispatchQueue.main.async {
                completion?(tasks)
            }
        }
    }
    
    func getTask(id: String, completion: @escaping (TaskModel?) -> Void) {
        let context = persistentContainer.newBackgroundContext()
        
        context.perform {
            let request: NSFetchRequest<TaskEntity> = TaskEntity.fetchRequest()
            request.predicate = NSPredicate(format: "id == %@", id)
            request.fetchLimit = 1
            
            let entity = try? context.fetch(request).first
            let model = entity.map {
                
                TaskModel(
                    id: $0.id ?? "",
                    title: $0.title,
                    taskDescription: $0.taskDescription,
                    date: $0.date ?? Date(),
                    isReady: $0.isReady
                )
            }
            
            DispatchQueue.main.async {
                completion(model)
            }
        }
    }
    
    func update(task: TaskModel, completion: (() -> Void)?) {
        let context = persistentContainer.newBackgroundContext()
        
        context.perform { [weak self] in
            let request: NSFetchRequest<TaskEntity> = TaskEntity.fetchRequest()
            request.predicate = NSPredicate(format: "id == %@", task.id)
            request.fetchLimit = 1
            
            guard let entity = try? context.fetch(request).first else {
                DispatchQueue.main.async {
                    completion?()
                }
                return
            }
            
            entity.title = task.title
            entity.taskDescription = task.taskDescription
            entity.date = task.date
            entity.isReady = task.isReady
            
            self?.save(context, completion: completion)
        }
    }
    
    func delete(id: String, completion: (() -> Void)?) {
        let context = persistentContainer.newBackgroundContext()
        
        context.perform { [weak self] in
            let request: NSFetchRequest<TaskEntity> = TaskEntity.fetchRequest()
            request.predicate = NSPredicate(format: "id == %@", id)
            request.fetchLimit = 1
            
            if let entity = try? context.fetch(request).first {
                context.delete(entity)
            }
            
            self?.save(context, completion: completion)
        }
    }
    
    private func save(_ context: NSManagedObjectContext, completion: (() -> Void)?) {
        guard context.hasChanges else {
            DispatchQueue.main.async {
                completion?()
            }
            return
        }
        
        do {
            try context.save()
            DispatchQueue.main.async {
                completion?()
            }
        } catch {
            context.rollback()
            DispatchQueue.main.async {
                completion?()
            }
        }
    }
}
