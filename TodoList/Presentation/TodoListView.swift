//
//  TodoListView.swift
//  TodoList
//
//  Created by Anjaneyulu Battula on 23/12/26.
//

import SwiftUI

struct TodoListView: View {
    
    @State var viewModel: TodoListViewModel
    
    init(todoListViewModel: TodoListViewModel) {
        _viewModel = State(initialValue: todoListViewModel)
    }
    
    var body: some View {
        NavigationStack {
            VStack(spacing: 16) {
                HStack{
                    Spacer()
                    TextField("Enter task", text:  $viewModel.todoItemText)
                        .textFieldStyle(.roundedBorder)
                        .submitLabel(.done)
                        .onSubmit {
                            viewModel.addTodoItem()
                        }
                    Spacer()
                    
                    Button(action: viewModel.addTodoItem) {
                        Image(systemName: "plus.circle")
                    }
                    .disabled(viewModel.todoItemText.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
                    Spacer()
                }
                
                List {
                    ForEach(viewModel.todoItemList) { todoItem in
                        
                        Button {
                            viewModel.toggleTodoItem(todoItem: todoItem)
                        } label: {
                            HStack {
                                Image(systemName: todoItem.isCompleted ? "checkmark.circle.fill" : "circle")
                                Text(todoItem.title).strikethrough(todoItem.isCompleted)
                            }
                        }
                    }
                    .onDelete { indexSet in
                        viewModel.deleteTodoItem(at: indexSet)
                    }
                }
                .listStyle(.plain)
            }
            .navigationTitle("ToDo")
            .toolbar {
                EditButton()
            }
        }
        .onAppear(perform: {
            viewModel.fetchTodoItemList()
        })
        .alert("Error", isPresented: Binding(
            get: {
                viewModel.errorMessage != nil
            },
            set: { isPresented in
                if !isPresented {
                    viewModel.errorMessage = nil
                }
            }
        ), actions: {
            Button("Ok", role: .cancel) {
                viewModel.errorMessage = nil
            }
        }, message: {
            Text(viewModel.errorMessage ?? "Something went wrong")
        })

        
    }
}

#Preview {
//    TodoListView()
}
