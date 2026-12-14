//
//  HistoryView.swift
//  SwiftDataPersistenceKit
//
//  Created by Devangi Shah on 12/10/26.
//
import SwiftData
import SwiftUI

// MARK: - HistoryView

struct HistoryView: View{
    
    // Connects this screen to its HistoryViewModel.
    @State private var viewModel: HistoryViewModel

    // Stores the text currently entered by the user.
    // @State automatically refreshes the UI when this changes.
    @State private var searchText = ""

    // MARK: - Initialization

    // Receives the ViewModel through dependency injection.
    // Creates its own ViewModel using that store.
    init(store : SwiftDataStore) {
        _viewModel = State(initialValue: HistoryViewModel(store: store))
    }

    // MARK: - Body

    var body: some View{
        NavigationStack{
            VStack(spacing: 16) {
                // MARK: - Search Input

                HStack {

                   // Text field for entering a search query.
                   TextField(
                       "Enter search text",
                       text: $searchText
                   )
                   .textFieldStyle(.roundedBorder)

                   // Saves the entered search query.
                   Button("Save") {

                       viewModel.addSearch(query: searchText)

                       // Clear the input after the save attempt.
                       // Empty queries are ignored by SwiftDataStore.
                       searchText = ""
                   }
                   .disabled(
                       searchText.trimmingCharacters(
                           in: .whitespacesAndNewlines
                       ).isEmpty
                   )
               }
               .padding(.horizontal)
                // MARK: - Search History List

                if viewModel.isLoading {

                    // Display loading indicator.
                    ProgressView("Loading history...")

                } else if let error = viewModel.errorMessage {

                    // Display database error.
                    ContentUnavailableView(
                        "Unable to Load History",
                        systemImage: "exclamationmark.triangle",
                        description: Text(error)
                    )

                } else if viewModel.history.isEmpty {

                    // Display an empty state.
                    ContentUnavailableView(
                        "No Search History",
                        systemImage: "clock",
                        description: Text(
                            "Your previous searches will appear here."
                        )
                    )

                } else {
                    
                    // Display all saved searches.
                    List {
                        
                        ForEach(viewModel.history) { item in
                            
                            HStack {
                                
                                // Search-history icon.
                                Image(systemName: "clock")
                                    .foregroundStyle(.secondary)
                                
                                // Display the saved search query.
                                VStack(alignment: .leading, spacing: 4) {
                                    
                                    Text(item.query)
                                        .font(.body)
                                    
                                    // Display when the search was performed.
                                    Text(
                                        item.searchedAt,
                                        style: .relative
                                    )
                                    .font(.caption)
                                    .foregroundStyle(.secondary)
                                }
                                
                                Spacer()
                            }
                            
                            // Swipe left to delete one history record.
                            .swipeActions {
                                
                                Button(role: .destructive) {
                                    
                                    viewModel.deleteSearch(item: item)
                                    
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
        }
       
        // Navigation title.
        .navigationTitle("Search History")

        // Toolbar for clearing all history.
        .toolbar {

            ToolbarItem(placement: .topBarTrailing) {

                Button("Clear All", role: .destructive) {

                    // Delete every saved search record.
                    viewModel.deleteAllHistory()
                }
                // Disable the button when history is empty.
                .disabled(viewModel.history.isEmpty)
            }
        }
        
        // Fetch saved search history when the screen appears.
       .onAppear {
           viewModel.loadHistory()
       }
    }
}
