//
//  TodoListApp.swift
//  TodoList
//
//  Created by Anjaneyulu Battula on 23/12/26.
//

import SwiftUI
import SwiftData

@main
struct TodoListApp: App {
    var sharedModelContainer: ModelContainer = {
        let schema = Schema([
            TodoItemDB.self,
        ])
        let modelConfiguration = ModelConfiguration(schema: schema, isStoredInMemoryOnly: false)

        do {
            return try ModelContainer(for: schema, configurations: [modelConfiguration])
        } catch {
            fatalError("Could not create ModelContainer: \(error)")
        }
    }()

    var body: some Scene {
        WindowGroup {
            
            
            
            let repository = TodoListRepositoryImpl(context: ModelContext(sharedModelContainer))
            let addTodoItemUseCase = AddTodoItemUseCaseImpl(repository: repository)
            let deleteTodoItemUsecase = DeleteTodoItemUsecaseImpl(repository: repository)
            let fetchTodoItemListUseCase = FetchTodoItemListUseCaseImpl(repository: repository)
            let toggleTodoItemUsecase = ToggleTodoItemUsecaseImpl(repository: repository)
            
            let viewModel = TodoListViewModel(fetchTodoItemListUseCase: fetchTodoItemListUseCase,
                                              addTodoItemUseCase: addTodoItemUseCase,
                                              deleteTodoItemUsecase: deleteTodoItemUsecase,
                                              toggleTodoItemUseCase: toggleTodoItemUsecase)
            
            TodoListView(todoListViewModel: viewModel)
            
            
            
            
//            ContentView()
        }
        .modelContainer(sharedModelContainer)
    }
}
