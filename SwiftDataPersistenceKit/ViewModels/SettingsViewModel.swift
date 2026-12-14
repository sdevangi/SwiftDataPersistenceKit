//
//  SettingsViewModel.swift
//  SwiftDataPersistenceKit
//
//  Created by Devangi Shah on 12/10/26.
//

import Foundation
import Observation

// MARK: - SettingsViewModel

// Keeps UI-related settings operations on the main actor.
@MainActor

// Allows SwiftUI to observe settings changes.
@Observable
final class SettingsViewModel{
    
    // MARK: - Properties

    // Stores whether dark mode is enabled.
    // Defaults to false when no saved preference exists.
    private(set) var isDarkModeEnabled = false
    
    
    // Stores whether notifications are enabled.
    // Defaults to true when no saved preference exists.
    private(set) var areNotificationsEnabled = true
    
    // Stores database error messages for the UI.
    private(set) var errorMessage: String?
    
    // Provides access to SwiftData persistence operations.
    private let store: SwiftDataStore
    
    // MARK: - Preference Keys

    // Centralizes preference keys to avoid spelling mistakes.
    // These keys are used to identify settings in SwiftData.
    private enum PreferenceKey {

        static let darkMode = "isDarkModeEnabled"

        static let notifications = "areNotificationsEnabled"
    }
    
    // MARK: - Initialization

    // Receives the persistence store through dependency injection.
    init(store: SwiftDataStore) {

        self.store = store

        // Load previously saved settings during initialization.
        loadSettings()
    }
    
    // MARK: - Load Settings

    // Retrieves saved application preferences from SwiftData.
    func loadSettings() {

        clearError()

        do {
            // Fetch the saved dark mode preference.
            let darkModeValue = try store.preference(
                forKey: PreferenceKey.darkMode
            )

            // Convert the stored String into a Boolean.
            // If no value exists, use false as the default.
            isDarkModeEnabled = darkModeValue == "true"

            // Fetch the saved notification preference.
            let notificationValue = try store.preference(
                forKey: PreferenceKey.notifications
            )

            // Convert the stored String into a Boolean.
            // If no value exists, notifications remain enabled.
            areNotificationsEnabled =
                notificationValue.map { $0 == "true" } ?? true

        } catch {
            // Save the database error for the UI.
            errorMessage = error.localizedDescription
        }
    }
    
    // MARK: - Update Dark Mode

      // Updates dark mode and saves the new preference.
      func updateDarkMode(isEnabled: Bool) {

          clearError()

          do {
              // Convert the Boolean value into a String
              // because UserPreference stores String values.
              try store.setPreference(
                value: String(isEnabled),
                key: PreferenceKey.darkMode
              )

              // Update observable state after saving succeeds.
              isDarkModeEnabled = isEnabled

          } catch {
              errorMessage = error.localizedDescription
          }
      }

      // MARK: - Update Notifications

      // Updates the notification preference and persists it.
      func updateNotifications(isEnabled: Bool) {

          clearError()

          do {
              // Save the notification preference in SwiftData.
              try store.setPreference(
                value: String(isEnabled),
                key: PreferenceKey.notifications
              )

              // Update the UI state after successful saving.
              areNotificationsEnabled = isEnabled

          } catch {
              errorMessage = error.localizedDescription
          }
      }

      // MARK: - Clear Error

      // Clears the error message displayed by the View.
      func clearError() {
          errorMessage = nil
      }
}
