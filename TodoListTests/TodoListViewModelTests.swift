//
//  TodoListViewModelTests.swift
//  TodoListTests
//
//  Created by Anjaneyulu Battula on 24/12/26.
//

import XCTest
@testable import TodoList

final class TodoListViewModelTests: XCTestCase {
    
    fileprivate var mockTodoListRepository: MockTodoListRepository!
    fileprivate var viewModel: TodoListViewModel!

    override func setUpWithError() throws {
        // Put setup code here. This method is called before the invocation of each test method in the class.
        mockTodoListRepository = MockTodoListRepository()
        viewModel = makeViewModel()
    }

    override func tearDownWithError() throws {
        // Put teardown code here. This method is called after the invocation of each test method in the class.
        mockTodoListRepository.items = []
    }
    
    func testWhiteSpacesTruncate() {
        viewModel.todoItemText = "  add item  "
        viewModel.addTodoItem()
        
        XCTAssertEqual(viewModel.todoItemList.map{$0.title}, ["add item"])
        XCTAssertEqual(viewModel.todoItemText, "")
    }
    
    func testDeleteItem() {
        viewModel.todoItemText = "Remove Me"
        viewModel.addTodoItem()
        viewModel.deleteTodoItem(at: IndexSet(integer: 0))
        XCTAssertTrue(viewModel.todoItemList.isEmpty)
    }
    
    func testToggleItem() {
        viewModel.todoItemText = "Toggle"
        viewModel.addTodoItem()
        viewModel.toggleTodoItem(todoItem: viewModel.todoItemList[0])
        XCTAssertTrue(viewModel.todoItemList[0].isCompleted)
    }

    func testExample() throws {
        // This is an example of a functional test case.
        // Use XCTAssert and related functions to verify your tests produce the correct results.
        // Any test you write for XCTest can be annotated as throws and async.
        // Mark your test throws to produce an unexpected failure when your test encounters an uncaught error.
        // Mark your test async to allow awaiting for asynchronous code to complete. Check the results with assertions afterwards.
    }

    func testPerformanceExample() throws {
        // This is an example of a performance test case.
        self.measure {
            // Put the code you want to measure the time of here.
        }
    }
    
    func makeViewModel() -> TodoListViewModel {
        
        return TodoListViewModel(fetchTodoItemListUseCase: FetchTodoItemListUseCaseImpl(repository: mockTodoListRepository),
                          addTodoItemUseCase: AddTodoItemUseCaseImpl(repository: mockTodoListRepository),
                          deleteTodoItemUsecase: DeleteTodoItemUsecaseImpl(repository: mockTodoListRepository),
                          toggleTodoItemUseCase: ToggleTodoItemUsecaseImpl(repository: mockTodoListRepository))
        
    }

}


private final class MockTodoListRepository: TodoListRepository {
    
    var items: [TodoItem] = []
    
    func fetchTodoItemList() throws -> [TodoList.TodoItem] {
        return items
    }
    
    func addTodoItem(todoItem: TodoList.TodoItem) {
        items.insert(todoItem, at: 0)
    }
    
    func deleteTodoItem(id: UUID) throws {
        guard let index = (items.firstIndex { todoItem in todoItem.id == id }) else {
            return
        }
        items.remove(at: index)
    }
    
    func toggleTodoItem(id: UUID) throws {
        guard let index = (items.firstIndex { todoItem in todoItem.id == id }) else {
            return
        }
        items[index].isCompleted = !items[index].isCompleted
    }
    
    
}
