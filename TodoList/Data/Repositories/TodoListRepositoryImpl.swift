//
//  TodoListRepositoryImpl.swift
//  TodoList
//
//  Created by Anjaneyulu Battula on 23/12/26.
//

import Foundation
import SwiftData

class TodoListRepositoryImpl: TodoListRepository {
    
    private let context: ModelContext
    
    init(context: ModelContext) {
        self.context = context
    }
    
    func fetchTodoItemList() throws -> [TodoItem] {
        let descriptor = FetchDescriptor<TodoItemDB>(
            sortBy: [
                SortDescriptor(\.creationDate, order: .reverse)
            ]
        )
        return try context.fetch(descriptor).map { itemDB in
            itemDB.toDomain()
        }
    }
    
    func addTodoItem(todoItem: TodoItem) {
        context.insert(TodoItemDB(todoItem: todoItem))
    }
    
    func deleteTodoItem(id: UUID) throws {
        
        var descriptor = FetchDescriptor<TodoItemDB>(
            predicate: #Predicate { todo in
                todo.id == id
            }
        )
        descriptor.fetchLimit = 1
        
        let results = try context.fetch(descriptor)
        
        guard let firstElement = results.first else {
            throw TodoError.errorMessage("Delete: results.first element not found")
        }
        context.delete(firstElement)
        
        try context.save()
        
    }
    
    func toggleTodoItem(id: UUID) throws {
        var descriptor = FetchDescriptor<TodoItemDB>(
            predicate: #Predicate { todo in
                todo.id == id
            }
        )
        descriptor.fetchLimit = 1
        
        let results = try context.fetch(descriptor)
        
        guard let firstElement = results.first else {
            throw TodoError.errorMessage("Delete: results.first element not found")
        }
        firstElement.isCompleted = !firstElement.isCompleted
        
        try context.save()
    }
    
}
