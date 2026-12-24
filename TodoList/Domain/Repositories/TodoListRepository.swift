//
//  TodoListRepository.swift
//  TodoList
//
//  Created by Anjaneyulu Battula on 23/12/26.
//

import Foundation
protocol TodoListRepository {
    
    func fetchTodoItemList() throws -> [TodoItem]
    func addTodoItem(todoItem: TodoItem)
    func deleteTodoItem(id: UUID) throws
    func toggleTodoItem(id: UUID) throws
    
}
