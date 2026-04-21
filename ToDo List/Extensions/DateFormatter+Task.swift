//
//  DateFormatter + Task.swift
//  ToDo List
//
//  Created by Pavel on 19.04.2026.
//

import Foundation

extension DateFormatter {
    static let taskDate: DateFormatter = {
        let formatter = DateFormatter()
        formatter.dateFormat = "dd/MM/yy"
        return formatter
    }()
}
