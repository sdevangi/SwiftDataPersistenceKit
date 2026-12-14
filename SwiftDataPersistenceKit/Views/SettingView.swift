//
//  SettingView.swift
//  SwiftDataPersistenceKit
//
//  Created by Devangi Shah on 12/10/26.
//


import SwiftUI

// MARK: - SettingsView

struct SettingView: View{
    
    // Connects the View to SettingsViewModel.
    @State private var viewModel: SettingsViewModel

    // MARK: - Initialization

    // Receives the ViewModel through dependency injection.
    // Creates its own ViewModel using that store.
    init(store : SwiftDataStore) {
        _viewModel = State(initialValue: SettingsViewModel(store: store))
    }

    // MARK: - Body
    var body: some View{
        NavigationStack {
            
            Form {
                
                // MARK: - Appearance Section
                
                Section("Appearance") {
                    
                    // Toggle for enabling and disabling dark mode.
                    Toggle(
                        "Dark Mode",
                        isOn: Binding(
                            get: {
                                // Read the current ViewModel value.
                                viewModel.isDarkModeEnabled
                            },
                            set: { newValue in
                                // Save the updated setting.
                                viewModel.updateDarkMode(
                                    isEnabled: newValue
                                )
                            }
                        )
                    )
                }
                
                // MARK: - Notifications Section
                
                Section("Notifications") {
                    
                    // Toggle for enabling and disabling notifications.
                    Toggle(
                        "Enable Notifications",
                        isOn: Binding(
                            get: {
                                // Read the current notification setting.
                                viewModel.areNotificationsEnabled
                            },
                            set: { newValue in
                                // Save the updated preference.
                                viewModel.updateNotifications(
                                    isEnabled: newValue
                                )
                            }
                        )
                    )
                }
                
                // MARK: - Error Section
                
                if let error = viewModel.errorMessage {
                    
                    Section("Error") {
                        
                        // Display the persistence error.
                        Text(error)
                            .foregroundStyle(.red)
                        
                        // Allow the user to dismiss the error.
                        Button("Dismiss") {
                            viewModel.clearError()
                        }
                    }
                }
                
            }
        }
        // Navigation bar title.
        .navigationTitle("Settings")
    }
}
