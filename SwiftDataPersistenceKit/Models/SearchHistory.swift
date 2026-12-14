//
//  SearchHistory.swift
//  SwiftDataPersistenceKit
//
//  Created by Devangi Shah on 12/10/26.
//
import Foundation
import SwiftData

// MARK: - SearchHistory Model

// @Model makes SearchHistory a persistent SwiftData model.
// Each search record is stored locally in the database.
@Model
final class SearchHistory{
    
    // MARK: Properties

    // Every search record receives a unique UUID.
    //
    // UUID means Universally Unique Identifier.
    // It helps distinguish one search record from another.
    @Attribute(.unique)
    var id:UUID
    
    // Stores the search text entered by the user.
    //
    // Examples:
    // "Swift"
    // "SwiftUI"
    // "SwiftData"
    var query: String
    
    // Stores when the search was performed.
    var searchedAt: Date
    
    // MARK: Relationship

    // Connects a search record to a FavoriteUser.
    //
    // The question mark (?) means this relationship is optional.
    //
    // A search can exist without being associated with a favorite.
    //
    // The inverse relationship is declared in FavoriteUser:
    // searchHistory: [SearchHistory]
    var favoriteUser: FavoriteUser?
    
    // MARK: Initializer

    // Creates a new SearchHistory object.
    //
    // UUID() generates a unique ID automatically.
    // Date.now records the current date and time.
    init(query: String) {
        self.id = UUID()
        self.query = query
        self.searchedAt = .now
    }
}
