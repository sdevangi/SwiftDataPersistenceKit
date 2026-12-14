import SwiftUI


// ContentView is the main screen of the application.
// It provides navigation between the Favorites, History,
// and Settings sections using a TabView.
struct ContentView: View {
    
    // MARK: - Properties

    // Receives the shared store from the App level.
    let store: SwiftDataStore
    
    // MARK: - Body

    // The body property describes the user interface
    // that SwiftUI displays on the screen.
    var body: some View {
        
        // TabView creates a tab-based navigation interface.
        // Each child View represents one tab in the application.
        TabView{
            
            // MARK: - Favorites Tab

            // Displays the Favorites screen.
            FavoritesView(store: store)
                
                // Configures the tab's title and icon.
                .tabItem {
                    
                    // Label combines a title with an SF Symbol.
                    // "star" represents the Favorites tab icon.
                    Label("Favorites", systemImage: "star")
                }
            // MARK: - History Tab

            // Displays the Search History screen.
            HistoryView(store: store)
                
                // Configures the History tab's title and icon.
                .tabItem {
                   
                    // "clock" represents the History tab icon.
                    Label("History", systemImage: "clock")
                }
            
            // MARK: - Settings Tab

            // Displays the application Settings screen.
            // Make sure the view name matches your actual file.
            SettingView(store: store)
            
                // Configures the Settings tab's title and icon.
                .tabItem {
                    
                    // "gear" represents the Settings tab icon.
                    Label("Settings", systemImage: "gear")
                }
        }
    }
}

