//
//  TodoListViewModel.swift
//  TodoList
//
//  Created by Anjaneyulu Battula on 23/12/26.
//

import Foundation
import Observation

@Observable
@MainActor
final class TodoListViewModel {
    
    let fetchTodoItemListUseCase: FetchTodoItemListUseCase
    let addTodoItemUseCase: AddTodoItemUseCase
    let deleteTodoItemUsecase: DeleteTodoItemUsecase
    let toggleTodoItemUseCase: ToggleTodoItemUseCase
    var todoItemList: [TodoItem] = []
    var todoItemText: String = ""
    var errorMessage: String?
    
    init(fetchTodoItemListUseCase: FetchTodoItemListUseCase,
         addTodoItemUseCase: AddTodoItemUseCase,
         deleteTodoItemUsecase: DeleteTodoItemUsecase,
         toggleTodoItemUseCase: ToggleTodoItemUseCase) {
        
        self.fetchTodoItemListUseCase = fetchTodoItemListUseCase
        self.addTodoItemUseCase = addTodoItemUseCase
        self.deleteTodoItemUsecase = deleteTodoItemUsecase
        self.toggleTodoItemUseCase = toggleTodoItemUseCase
    }
    
    func fetchTodoItemList() {
        do {
            todoItemList = try fetchTodoItemListUseCase.execute()
        } catch {
            errorMessage = error.localizedDescription
        }
    }
    
    func addTodoItem() {
        addTodoItemUseCase.execute(title: todoItemText)
        todoItemText = ""
        fetchTodoItemList()
    }
    
    func deleteTodoItem(at offsets: IndexSet) {
        for index in offsets {
            let todoItem = todoItemList[index]
            do {
                try deleteTodoItemUsecase.execute(id: todoItem.id)
            } catch let error as TodoError {
                errorMessage = error.printableError()
            } catch {
                errorMessage = error.localizedDescription
            }
            fetchTodoItemList()
        }
    }
    
    func toggleTodoItem(todoItem: TodoItem) {
        do {
            try toggleTodoItemUseCase.execute(id: todoItem.id)
        } catch let error as TodoError {
            errorMessage = error.printableError()
        } catch {
            errorMessage = error.localizedDescription
        }
        fetchTodoItemList()
    }
    
    
}
