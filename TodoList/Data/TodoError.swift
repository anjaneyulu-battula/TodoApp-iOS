//
//  TodoError.swift
//  TodoList
//
//  Created by Anjaneyulu Battula on 24/12/26.
//

import Foundation

enum TodoError: Error {
    
    case errorMessage(String)
    
    func printableError() -> String {
        switch self {
        case .errorMessage(let msg):
            return msg
        }
    }
    
}
