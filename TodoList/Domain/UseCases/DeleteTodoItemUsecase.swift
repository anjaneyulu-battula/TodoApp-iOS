//
//  DeleteTodoItemUsecase.swift
//  TodoList
//
//  Created by Anjaneyulu Battula on 23/12/26.
//

import Foundation

protocol DeleteTodoItemUsecase {
    func execute(id: UUID) throws
}

struct DeleteTodoItemUsecaseImpl: DeleteTodoItemUsecase {
    
    let repository: TodoListRepository
    
    init(repository: TodoListRepository) {
        self.repository = repository
    }
    
    func execute(id: UUID) throws {
        try repository.deleteTodoItem(id: id)
    }
}
