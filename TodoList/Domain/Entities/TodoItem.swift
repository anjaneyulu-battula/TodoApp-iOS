//
//  TodoItem.swift
//  TodoList
//
//  Created by Anjaneyulu Battula on 23/12/26.
//

import Foundation


struct TodoItem: Identifiable {
    var id: UUID
    var title: String
    var isCompleted: Bool = false
    var creationDate: Date
    
    init(id: UUID = UUID(), title: String, isCompleted: Bool = false, creationDate: Date = Date()) {
        self.id = id
        self.title = title
        self.isCompleted = isCompleted
        self.creationDate = creationDate
    }
    
}
