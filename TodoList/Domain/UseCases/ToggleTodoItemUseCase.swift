//
//  ToggleTodoItemUseCase.swift
//  TodoList
//
//  Created by Anjaneyulu Battula on 23/12/26.
//

import Foundation

protocol ToggleTodoItemUseCase {
    func execute(id: UUID) throws
}

struct ToggleTodoItemUsecaseImpl: ToggleTodoItemUseCase {
    
    let repository: TodoListRepository
    init(repository: TodoListRepository) {
        self.repository = repository
    }
    
    func execute(id: UUID) throws {
        try repository.toggleTodoItem(id: id)
    }
}
