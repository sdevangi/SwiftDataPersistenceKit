//
//  FavoriteRowView.swift
//  SwiftDataPersistenceKit
//
//  Created by Devangi Shah on 12/10/26.
//

import SwiftUI

// MARK: - FavoriteRowView

// A reusable SwiftUI component that displays one favorite user.
// Keeping this separate avoids repeating row UI code.
struct FavoriteRowView: View {
    
    // The favorite user displayed in this row.
    // let makes the input immutable.
    let favorite: FavoriteUser
    
    // MARK: - Body
    var body: some View {
        
        // Horizontal layout for the user's information.
        HStack(spacing: 12){
            
            // Circle containing the user's initial.
            Circle()
                .fill(Color.blue.opacity(0.15))
                .frame(width: 45,height: 45)
                .overlay {
                    Text(String(favorite.name.prefix(1)).uppercased())
                        .font(.headline)
                        .foregroundStyle(.blue)
                
                }
            
            // Displays the user's name and username.
            VStack(alignment: .leading,spacing: 4) {
                
                // Primary user information.
                Text(favorite.name)
                    .font(.headline)
                
                // Secondary user information.
                Text("@\(favorite.userName)")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                
                // Displays the user's email address.
                Text(favorite.email)
                    .font(.caption)
                    .foregroundStyle(.secondary)
                
            }
            
            // Pushes user information to the leading side.
            Spacer()
            
            // Indicates that this user is a favorite.
            Image(systemName: "heart.fill")
                .foregroundStyle(.red)
        }
        .padding(.vertical,6)
    }
}
