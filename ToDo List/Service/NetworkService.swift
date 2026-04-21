//
//  NetworkService.swift
//  ToDo List
//
//  Created by Pavel on 20.04.2026.
//

import Foundation

protocol NetworkServiceProtocol {
    func fetchTasks(completion: @escaping (Result<[TaskDTO], Error>) -> Void)
}

final class NetworkService: NetworkServiceProtocol {
    
    func fetchTasks(completion: @escaping (Result<[TaskDTO], Error>) -> Void) {
        guard let url = URL(string: "https://dummyjson.com/todos") else {
            return
        }
        
        URLSession.shared.dataTask(with: url) { data, _, error in
            
            if let error {
                DispatchQueue.main.async {
                    completion(.failure(error))
                }
                return
            }
            
            guard let data else { return }
            
            do {
                let response = try JSONDecoder().decode(TasksResponseDTO.self, from: data)
                DispatchQueue.main.async {
                    completion(.success(response.todos))
                }
            } catch {
                DispatchQueue.main.async {
                    completion(.failure(error))
                }
            }
            
        }.resume()
    }
}
