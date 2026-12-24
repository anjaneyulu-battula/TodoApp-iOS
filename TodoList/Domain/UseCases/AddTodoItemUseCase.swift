//
//  AddTodoItemUseCase.swift
//  TodoList
//
//  Created by Anjaneyulu Battula on 23/12/26.
//

import Foundation

protocol AddTodoItemUseCase {
    func execute(title: String)
}

struct AddTodoItemUseCaseImpl: AddTodoItemUseCase {
    
    let repository: TodoListRepository
    init(repository: TodoListRepository) {
        self.repository = repository
    }
    
    func execute(title: String) {
        let trimmedTitle = title.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmedTitle.isEmpty else {
            return
        }
        repository.addTodoItem(todoItem: TodoItem(title: trimmedTitle))
    }
    
}
