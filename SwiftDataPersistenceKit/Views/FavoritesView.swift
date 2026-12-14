//
//  FavoritesView.swift
//  SwiftDataPersistenceKit
//
//  Created by Devangi Shah on 12/10/26.
//
import SwiftData
import SwiftUI

// MARK: - FavoritesView

struct FavoritesView: View{
    
    // Connects the View to the FavoritesViewModel.
    // @State retains the observable reference for this View.
    @State private var viewModel: FavoritesViewModel
    
    // MARK: - Initialization

    // Receives the ViewModel through dependency injection.
    // Creates its own ViewModel using that store.
    init(store : SwiftDataStore) {
        _viewModel = State(initialValue: FavoritesViewModel(store: store))
    }

    // MARK: - Body
    var body: some View{
        NavigationStack{
            Group{
                // Display loading indicator while fetching favorites.
                if viewModel.isLoading {

                    ProgressView("Loading favorites...")

                // Display an error if fetching fails.
                } else if let error = viewModel.errorMessage {

                    ContentUnavailableView(
                        "Unable to Load Favorites",
                        systemImage: "exclamationmark.triangle",
                        description: Text(error)
                    )

                // Display an empty state when no favorites exist.
                } else if viewModel.favorites.isEmpty {

                    ContentUnavailableView(
                        "No Favorites",
                        systemImage: "heart",
                        description: Text(
                            "Your favorite users will appear here."
                        )
                    )
                // Display the list of favorite users.
                } else {
                    List {

                            // Loop through every favorite user.
                            ForEach(viewModel.favorites) { favorite in

                                // Display each user using a reusable row.
                                FavoriteRowView(favorite: favorite)

                                    // Add swipe-to-delete functionality.
                                    .swipeActions {

                                        Button(
                                            role: .destructive
                                        ) {

                                            // Delete the selected favorite.
                                            viewModel.deleteFavorite(favorite)

                                        } label: {

                                            Label(
                                                "Delete",
                                                systemImage: "trash"
                                            )
                                        }
                                    }
                            }
                        }
                        .listStyle(.insetGrouped)
                    }
            }
            
            // Navigation bar title.
            .navigationTitle("Favorites")
            
            // Add a toolbar button to insert a sample favorite.
            .toolbar {

               ToolbarItem(placement: .topBarTrailing) {

                   Button {

                       // Add sample user data for learning purposes.
                       viewModel.addFavorite(
                        userId: 1,
                           name: "John Smith",
                           username: "johnsmith",
                           email: "john@example.com"
                       )

                   } label: {

                       Image(systemName: "plus")
                   }
                   .accessibilityLabel("Add sample favorite")
               }
           }
            
            // Load favorites when the screen first appears.
            .onAppear {
               viewModel.loadFavorites()
            }
        }
    }
}
