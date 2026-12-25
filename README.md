# TodoList

## Overview

TodoList is a native iOS application built with **SwiftUI** and
**SwiftData**. Users can add, view, complete, and delete Todo items,
which are stored locally on the device.

The project uses **MVVM** and a simple **Clean Architecture** structure
to separate the user interface, business logic, and data access.

## Features

-   Add and view Todo items.
-   Mark items as completed or incomplete.
-   Delete Todo items.
-   Sort items by creation date.
-   Save data locally using SwiftData.
-   Display errors using SwiftUI alerts.

## Technology Stack

Swift · SwiftUI · SwiftData · MVVM · Clean Architecture · XCTest

## Architecture Overview

-   **Presentation:** SwiftUI views and ViewModel.
-   **Domain:** Todo entity, repository protocol, and use cases.
-   **Data:** SwiftData model and repository implementation.

The app entry point configures persistence and connects these layers
through dependency injection.

``` text
Presentation
     |
     v
   Domain
     ^
     |
    Data
```

## Getting Started

1.  Clone or download the repository.
2.  Open `TodoList.xcodeproj` in Xcode.
3.  Select the `TodoList` scheme.
4.  Run the app using an iOS 17.6 or later simulator.

## Project Structure

``` text
TodoList/
├── TodoList/
│   ├── Domain/
│   ├── Data/
│   ├── Presentation/
│   └── TodoListApp.swift
├── TodoListTests/
└── TodoListUITests/
```

## Testing

The project includes ViewModel unit tests using a mock repository. Unit
and UI test targets are also included for further test development.
