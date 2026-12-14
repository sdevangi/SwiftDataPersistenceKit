//
//  HistoryViewModel.swift
//  SwiftDataPersistenceKit
//
//  Created by Devangi Shah on 12/10/26.
//

import Foundation
import SwiftData
import Observation

// Ensures that UI-facing state is accessed on the main actor.
@MainActor

// Makes the ViewModel observable by SwiftUI.
@Observable
final class HistoryViewModel{
    
    // MARK: - Properties

    // Stores previously searched queries.
    // The View uses this array to display search history.
    private(set) var history: [SearchHistory] = []
    
    // Stores an error message if a database operation fails.
    private(set) var errorMessage: String?
    
    // Indicates whether a database operation is running.
    private(set) var isLoading = false
    
    // Provides access to SwiftData persistence operations.
    private let store : SwiftDataStore
    
    // MARK: - Initialization

    // Inject the persistence store instead of creating it here.
    init(store: SwiftDataStore) {
        self.store = store
    }
    
    // MARK: - Load Search History

    // Fetches search history from SwiftData.
    func loadHistory(){
        
        // Show loading state while fetching data.
        isLoading = true

        // Reset the previous error.
        errorMessage = nil
        do{
            // Fetch search history using the persistence layer.
            // Records are returned newest first.
            history = try store.fetchSearchHistory()
        }catch{
            // Save the error so the View can display it.
            errorMessage = error.localizedDescription
        }
        
        // Loading operation has completed.
        isLoading = false
    }
    
    // MARK: - Add Search

    // Saves a new search query in SwiftData.
    func addSearch(query: String){
        // Reset the previous error.
        clearError()
        do{
            // SwiftDataStore handles trimming and empty-query validation.
            try store.addSearch(query: query)
            
            // Refresh the search history after saving.
            loadHistory()
            
        }catch{
            // Save the error so the View can display it.
            errorMessage = error.localizedDescription
        }
    }

    // MARK: - Delete Search

    // Deletes one selected search history record.
    func deleteSearch(item: SearchHistory){
       clearError()
        do{
            // Delete the selected history record.
            try store.deleteSearch(item: item)
            
            loadHistory()
        }catch{
            // Refresh the history list.
            errorMessage = error.localizedDescription
        }
    }
    
    // MARK: - Delete All History

    // Removes all saved search history records.
    func deleteAllHistory() {
        clearError()
        do {
            // Delete every search history record.
            try store.deleteAllSearchHistory()

            // Reload the list after clearing the database records.
            loadHistory()

        } catch {
            errorMessage = error.localizedDescription
        }
    }

    // MARK: - Clear Error

    // Clears the current error message.
    func clearError() {
        errorMessage = nil
    }
}

