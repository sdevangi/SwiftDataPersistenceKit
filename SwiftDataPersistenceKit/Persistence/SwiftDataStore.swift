//
//  SwiftDataStore.swift
//  SwiftDataPersistenceKit
//
//  Created by Devangi Shah on 12/10/26.
//

import Foundation
import SwiftData

// MARK: - SwiftDataStore

// @MainActor makes the store's operations main-actor isolated.
//
// This sample uses the ModelContext supplied by SwiftUI.
// Keeping its access on the main actor gives us a simple,
// consistent concurrency model for this app.

@MainActor
final class SwiftDataStore{
    
    // MARK: Properties

    // ModelContext is the object used to interact with
    // SwiftData models.
    //
    // It supports:
    // - Insert
    // - Fetch
    // - Update
    // - Delete
    // - Save
    
    private let context : ModelContext
    
    // MARK: Initializer

   // Receives an existing ModelContext.
   //
   // Dependency injection:
   // The context is provided from outside rather than
   // creating a new database context inside this class.
    
    init(context: ModelContext) {
        self.context = context
    }
    
    // MARK: - FAVORITES CRUD

    // MARK: 1. CREATE - Add Favorite
    
    // Adds a new favorite user to SwiftData.
    func addFavorite(userId: Int,name: String, username: String, email: String) throws{
        
        // FetchDescriptor describes which records
        // we want to fetch from SwiftData.
        //
        // Here, we search for a favorite with the
        // same userID.
        var descriptor = FetchDescriptor<FavoriteUser>(
            predicate: #Predicate {
                $0.userId == userId
            }
        )
        
        // We only need to know whether one record exists.
       // This avoids fetching unnecessary records.
       descriptor.fetchLimit = 1
        
        // Execute the fetch.
        let existingFavorites = try context.fetch(descriptor)
        
        // Do not insert a duplicate favorite.
       guard existingFavorites.isEmpty else {
           return
       }
        
        // Create a new FavoriteUser model object.
        let favorite = FavoriteUser(userId: userId, name: name, userName: username, email: email)
        
        // Insert the new model into the context.
        context.insert(favorite)
        
        // Save the pending database changes.
        try context.save()
    }
    
    // MARK: 2. READ - Fetch Favorites

    // Retrieves all favorite users from SwiftData.
    func fetchFavorites() throws -> [FavoriteUser]{
        
        // FetchDescriptor defines the fetch request.
       //
       // SortDescriptor sorts the results by name
       // in ascending order.
        let descriptor = FetchDescriptor<FavoriteUser>(sortBy: [SortDescriptor(\.name,order: .forward)])
        
        // Execute the fetch request and return results.
        return try context.fetch(descriptor)
        
    }
    
    // MARK: 3. DELETE - Delete Favorite

    // Removes a favorite user from SwiftData.
    func deleteFavorite(favoriteUser : FavoriteUser) throws{
       
        // Mark the model for deletion.
        context.delete(favoriteUser)
        
        // Persist the deletion.
        try context.save()
    }
    
    // MARK: - SEARCH HISTORY

    // MARK: 4. CREATE - Add Search History
    // Saves a search phrase entered by the user.
    func addSearch(query: String) throws {
        
        // Remove unnecessary spaces at the beginning
        // and end of the search text.
        let cleanedQuery = query.trimmingCharacters(in: .whitespacesAndNewlines)
        
        // Do not save an empty search.
        guard !cleanedQuery .isEmpty else{
            return
        }
        
        // Create a SearchHistory model.
        let history = SearchHistory(query: cleanedQuery)
        
        // Insert the search-history model.
        context.insert(history)
        
        // Save the database changes.
        try context.save()
        
    }
    
    // MARK: 5. READ - Fetch History
    // Fetches all search history records, newest first.
    func fetchSearchHistory() throws -> [SearchHistory] {

        // FetchDescriptor defines the fetch request.
       //
       // SortDescriptor sorts the results by searchedAt
       // in descending order.
        let descriptor = FetchDescriptor<SearchHistory>(
            sortBy: [
                SortDescriptor(\.searchedAt, order: .reverse)
            ]
        )

        // Execute the fetch request and return results.
        return try context.fetch(descriptor)
    }
    
    // MARK: 6. DELETE - Delete Search History
    func deleteSearch(item: SearchHistory)throws {
        
        // Remove the selected search-history record.
        context.delete(item)
        
        // Save the deletion.
        try context.save()
    }
  
    // MARK: 7. DELETE - Clear All Search History
    func deleteAllSearchHistory() throws{
        
        // Fetch all search-history records.
        let descriptor = FetchDescriptor<SearchHistory>()
        
        let historyItems = try context.fetch(descriptor)
        
        // Mark every fetched record for deletion.
        for item in historyItems {
            context.delete(item)
        }
        
        // Save all deletions.
        try context.save()
        
    }
    
    
    // MARK: - USER PREFERENCES

    // MARK: 8. READ - Fetch Preference

    // Retrieves a preference using its unique key.
    //
    // Example:
    // preference(forKey: "darkModeEnabled")
    //
    // Returns:
    // "true", "false", or nil if not found.
    func preference(forKey key: String) throws -> String?{
        
        // Find the preference with the requested key.
        var descriptor = FetchDescriptor<UserPreference>(predicate: #Predicate{$0.key == key})
        
        // Only one preference should match a unique key.
        descriptor.fetchLimit = 1
        
        // Fetch the matching preference and return its value.
        return try context.fetch(descriptor).first?.value
        
    }
    
    // MARK: 9. CREATE / UPDATE - Save Preference

    // Inserts a preference if it does not exist.
    // Updates its value if it already exists.
    func setPreference(value : String,key : String) throws {
        
        // Find an existing preference using its key.
        var descriptor = FetchDescriptor<UserPreference>(predicate: #Predicate{ $0.key == key })
        
        descriptor.fetchLimit = 1
        
        if let existingPreferences = try context.fetch(descriptor).first{
            // UPDATE:
            // Change the existing model's value.
            //
            // SwiftData tracks changes to persistent models.
            existingPreferences.value = value
        }else{
            // CREATE:
            // Insert a new preference if it doesn't exist.
            let newPreference = UserPreference(key: key, value: value)
            
            context.insert(newPreference)
        }
        // Save the insert or update.
        try context.save()
    }
}
