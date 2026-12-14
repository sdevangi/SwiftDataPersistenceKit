# SwiftDataPersistenceKit

A modern iOS application demonstrating local data persistence using **SwiftData, SwiftUI, Swift 6, and MVVM architecture**.

This project explores how to build maintainable iOS applications with SwiftData, including model creation, CRUD operations, data relationships, reusable components, and unit testing.

## Overview

`SwiftDataPersistenceKit` demonstrates how to implement a structured persistence layer for an iOS application.

The application supports:

- Saving and managing favorite users.
- Recording and displaying search history.
- Persisting application preferences.
- Creating relationships between SwiftData models.
- Performing database operations through a dedicated persistence layer.
- Separating UI, business logic, and data persistence using MVVM.

## Features

- SwiftData model creation using `@Model`.
- Persistent storage using `ModelContainer`.
- Database operations using `ModelContext`.
- Reactive data handling with SwiftUI.
- CRUD operations: Create, Read, Update, and Delete.
- Model relationships using `@Relationship`.
- Unique attributes using `@Attribute(.unique)`.
- Search history management.
- Favorite users management.
- Persistent user preferences.
- Protocol-friendly and dependency-injected architecture.
- Observable ViewModels using the Observation framework.
- Error handling with `do-catch`.
- In-memory persistence configuration for testing.
- Unit testing with XCTest.

## Architecture

The project follows the **Model-View-ViewModel (MVVM)** architecture.

```text
SwiftUI Views
     |
     v
ViewModels
     |
     v
SwiftDataStore
     |
     v
ModelContext
     |
     v
ModelContainer
     |
     v
SwiftData
```

### Architecture responsibilities

| Layer | Responsibility |
|---|---|
| Models | Defines persistent application data |
| Views | Displays UI and handles user interactions |
| ViewModels | Manages screen state and application logic |
| Persistence | Handles database operations |
| Tests | Verifies persistence behavior |

## Project Structure

```text
SwiftDataPersistenceKit/
│
├── App/
│   ├── SwiftDataPersistenceKitApp.swift
│   └── ContentView.swift
│
├── Models/
│   ├── FavoriteUser.swift
│   ├── SearchHistory.swift
│   └── UserPreference.swift
│
├── Persistence/
│   ├── PersistenceContainer.swift
│   └── SwiftDataStore.swift
│
├── ViewModels/
│   ├── FavoritesViewModel.swift
│   ├── HistoryViewModel.swift
│   └── SettingsViewModel.swift
│
├── Views/
│   ├── FavoritesView.swift
│   ├── HistoryView.swift
│   ├── SettingsView.swift
│   │
│   └── Components/
│       └── FavoriteRowView.swift
│
└── SwiftDataPersistenceKitTests/
    └── PersistenceTests.swift
```

## SwiftData Models

### FavoriteUser

Stores favorite user information.

Properties:
- `userID`
- `name`
- `username`
- `email`
- `createdAt`

### SearchHistory

Stores previously searched queries.

Properties:
- `id`
- `query`
- `searchedAt`
- `favoriteUser`

### UserPreference

Stores application settings as key-value pairs.

Properties:
- `key`
- `value`

## CRUD Operations

| Operation | SwiftData API |
|---|---|
| Create | `context.insert()` |
| Read | `context.fetch()` |
| Update | Modify model properties |
| Delete | `context.delete()` |
| Save | `context.save()` |

## Technologies

- Swift 6
- SwiftUI
- SwiftData
- Foundation
- Observation
- ModelContainer
- ModelContext
- FetchDescriptor
- Predicate
- SortDescriptor
- XCTest
- Xcode 26.2

## Learning Objectives

This project demonstrates practical knowledge of:

1. SwiftData architecture and persistence.
2. SwiftUI and MVVM integration.
3. Database relationships and delete rules.
4. Fetching, sorting, and filtering records.
5. Managing persistent application preferences.
6. Dependency injection.
7. Error handling and unit testing.
8. Writing maintainable and reusable Swift code.

## Getting Started

1. Clone the repository.
2. Open `SwiftDataPersistenceKit.xcodeproj` in Xcode 26.2.
3. Select an iOS Simulator or connected device.
4. Build and run the application.
5. Explore Favorites, Search History, and Settings.
