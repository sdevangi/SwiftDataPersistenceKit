//
//  PersistenceContainer.swift
//  SwiftDataPersistenceKit
//
//  Created by Devangi Shah on 12/10/26.
//

import Foundation
import SwiftData

// MARK: - PersistenceContainer

// @MainActor ensures that this class and its operations
// are accessed from the main actor.
//
// This is useful because the app creates and uses its
// main ModelContext from the UI layer.
@MainActor


final class PersistenceContainer{
    
    // MARK: Properties

    // ModelContainer is the main SwiftData database container.
    //
    // It manages:
    // - Persistent storage
    // - Model registration
    // - Database configuration
    // - ModelContext creation
    let container: ModelContainer
    
    
    // MARK: Initializer

    // Creates and configures the SwiftData database.
    //
    // inMemory = false:
    // Data is stored persistently on the device.
    //
    // inMemory = true:
    // Data is stored temporarily in memory.
    // Useful for unit testing.
    init(inMemory: Bool = false){
        
        // MARK: 1. Define Database Schema

        // Schema tells SwiftData which model types
        // should be registered in the database.
        //
        // Every @Model class used by the app should
        // be included in this schema.
        
        let schema = Schema([FavoriteUser.self,SearchHistory.self,UserPreference.self])
        
        // MARK: 2. Configure Database Storage

        // ModelConfiguration controls how SwiftData
        // stores the application's data.
        // false = persistent database on the device.
        // true = temporary in-memory database.
        let configuration = ModelConfiguration(schema:schema,isStoredInMemoryOnly:  inMemory)
        
        
        // MARK: 3. Create ModelContainer
        
        do{
            // ModelContainer initializes the SwiftData store
            // using the schema and configuration.
            //
            // If successful, the container is ready
            // to create ModelContext instances.
            
            container = try ModelContainer(for: schema, configurations: [configuration])
        }catch{
            // If database initialization fails,
           // the application cannot use SwiftData.
           //
           // fatalError stops execution and displays
           // the reason for the failure.
            fatalError("Failed to create SwiftData Container:\(error)")
        }
    }
}
