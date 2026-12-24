//
//  FetchTodoItemListUseCase.swift
//  TodoList
//
//  Created by Anjaneyulu Battula on 23/12/26.
//

import Foundation
protocol FetchTodoItemListUseCase {
    
    func execute() throws -> [TodoItem]
    
}

struct FetchTodoItemListUseCaseImpl: FetchTodoItemListUseCase {
    
    let repository: TodoListRepository
    
    init(repository: TodoListRepository) {
        self.repository = repository
    }
    
    func execute() throws -> [TodoItem] {
        return try repository.fetchTodoItemList()
    }
    
}


