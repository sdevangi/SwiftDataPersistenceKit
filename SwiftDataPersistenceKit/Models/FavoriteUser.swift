//
//  FavoriteUser.swift
//  SwiftDataPersistenceKit
//
//  Created by Devangi Shah on 12/10/26.
//

import Foundation
import SwiftData


// MARK: - FavoriteUser Model

// @Model tells SwiftData that this class should be stored
// and managed by the SwiftData persistence framework.
//
// SwiftData automatically provides:
// - Database storage
// - Change tracking
// - Insert, update and delete support
// - Relationship management

@Model
final class FavoriteUser{
    
    // MARK: Properties

    // @Attribute(.unique) ensures that each user has a unique ID.
    //
    // For example:
    // User 1 -> userID = 101
    // User 2 -> userID = 102
    //
    // SwiftData uses this attribute to enforce uniqueness.
    @Attribute(.unique)
    var userId: Int
    
    // Stores the user's full name.
    var name: String
    
    // Stores the user's username.
    var userName: String
    
    // Stores the user's email address.
    var email: String
    
    // Stores the date and time when the user was added to favorites.
    var createdAt: Date
    
   
    // MARK: Relationship

   // One FavoriteUser can have multiple SearchHistory records.
   //
   // Example:
   // FavoriteUser: Alex
   //     ├── SearchHistory: Swift
   //     ├── SearchHistory: SwiftUI
   //     └── SearchHistory: SwiftData
   //
   // deleteRule: .cascade means:
   // When a FavoriteUser is deleted, its related SearchHistory
   // records are also deleted.
   //
   // inverse identifies the matching relationship property
   // in the SearchHistory model.
    @Relationship(deleteRule:.cascade,inverse: \SearchHistory.favoriteUser)
    
    var searchHistory: [SearchHistory] = []
    
    
    // MARK: Initializer

    // The initializer creates a new FavoriteUser object.
    //
    // Required values are passed when creating the object.
    // createdAt is automatically set to the current date and time.
    init(userId: Int,name : String,  userName: String, email: String) {
        self.userId = userId
        self.name = name
        self.userName = userName
        self.email = email
        self.createdAt = .now
    }
    
}
