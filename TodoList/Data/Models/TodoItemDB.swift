//
//  TodoItemDB.swift
//  TodoList
//
//  Created by Anjaneyulu Battula on 23/12/26.
//

import Foundation
import SwiftData


@Model
final class TodoItemDB {
    var id: UUID
    var title: String
    var isCompleted: Bool
    var creationDate: Date
    
    init(id: UUID, title: String, isCompleted: Bool, creationDate: Date) {
        self.id = id
        self.title = title
        self.isCompleted = isCompleted
        self.creationDate = creationDate
    }
    
    convenience init(todoItem: TodoItem) {
        self.init(id: todoItem.id, title: todoItem.title, isCompleted: todoItem.isCompleted, creationDate: todoItem.creationDate)
    }
    
    func toDomain() -> TodoItem {
        TodoItem(id: id, title: title, isCompleted: isCompleted, creationDate: creationDate)
    }
    
    
}
