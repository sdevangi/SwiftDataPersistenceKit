//
//  FavoritesViewModel.swift
//  SwiftDataPersistenceKit
//
//  Created by Devangi Shah on 12/10/26.
//

import Foundation
import SwiftData
import Observation

// @MainActor ensures that UI-related state is accessed
// safely from the main thread.
@MainActor

// @Observable allows SwiftUI views to automatically
// observe changes to the ViewModel's properties.
@Observable
final class FavoritesViewModel{
    
    // MARK: - Properties

    // Stores the list of favorite users displayed by the UI.
    // When this array changes, observing SwiftUI views update.
    private(set) var favorites: [FavoriteUser] = []
    
    // Stores an error message if a database operation fails.
    // The UI can display this message to the user.
    private(set) var errorMessage: String?
    
    // Indicates whether a database operation is in progress.
    // Useful for displaying a loading indicator.
    private(set) var isLoading = false
    
    // Handles all SwiftData database operations.
    private let store: SwiftDataStore
    
    // MARK: - Initialization

    // Receives the persistence store through dependency injection.
    // This keeps the ViewModel independent of container creation.
    init(store: SwiftDataStore) {
        self.store = store
    }
    
    // MARK: - Fetch Favorites

    // Loads all favorite users from SwiftData.
    func loadFavorites(){
        
        // Show loading state while fetching data.
        isLoading = true
        
        // Clear any previous error.
        clearError()
        
        do{
            // Fetch favorite users using the persistence layer.
            favorites = try store.fetchFavorites()
        }catch{
            // Save the error so the View can display it.
            errorMessage = error.localizedDescription
        }
        // Fetch operation has completed.
        isLoading = false
    }
    
    // MARK: - Add Favorite

    // Adds a user to the favorites list.
    func addFavorite(userId: Int, name: String,username : String,email: String){
        clearError()
        do{
            // Ask SwiftDataStore to insert the favorite.
            // The store prevents duplicate user IDs.
            try store.addFavorite(userId: userId, name: name, username: username, email: email)
            
            // Refresh the list after insertion.
            loadFavorites()
            
        }catch{
            errorMessage = error.localizedDescription
        }
    }
    
    // MARK: - Delete Favorite

    // Removes a selected favorite user.
    func deleteFavorite(_ deleteFavorite : FavoriteUser){
        clearError()
        do{
            // Delete the selected model from SwiftData.
            try store.deleteFavorite(favoriteUser: deleteFavorite)
            
            // Refresh the UI with the updated database contents.
            loadFavorites()
            
        }catch{
            errorMessage = error.localizedDescription
        }
    }
    
    // MARK: - Refresh

    // Allows the View to request a fresh database fetch.
    func refresh(){
        loadFavorites()
    }
    // MARK: - Clear Error

    // Clears the current error message.
    func clearError(){
        errorMessage = nil
    }
}

