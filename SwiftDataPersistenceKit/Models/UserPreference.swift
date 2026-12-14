//
//  UserPreference.swift
//  SwiftDataPersistenceKit
//
//  Created by Devangi Shah on 12/10/26.
//

import Foundation
import SwiftData

// MARK: - UserPreference Model

// @Model makes this class a SwiftData persistent model.
//
// It stores user settings locally so that preferences
// can be retrieved again when the app restarts.

@Model
final class UserPreference{
    
    // MARK: Properties

    // Stores the preference name.
    //
    // @Attribute(.unique) prevents duplicate preference keys.
    //
    // Examples:
    // "darkModeEnabled"
    // "notificationsEnabled"
    // "language"
    
    @Attribute(.unique)
    var key: String
    
    
    // Stores the preference value.
    //
    // Examples:
    // key = "darkModeEnabled", value = "true"
    // key = "language", value = "English"
    //
    // String is used here to support different preference values.
    var value: String
    
    
    // MARK: Initializer

    // Creates a new preference record.
    //
    // Both key and value are provided by the caller.
      
    init(key: String, value: String) {
        self.key = key
        self.value = value
    }
    
}
