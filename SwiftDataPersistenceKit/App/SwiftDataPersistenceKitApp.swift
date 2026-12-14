import SwiftUI
import SwiftData

// @main identifies the entry point of the application.
// SwiftUI starts running the application from this App structure.
@main
struct SwiftDataPersistenceKitApp: App {
   
    // MARK: - Persistence

    // Creates and retains one shared persistence container.
    private let persistenceContainer: PersistenceContainer
    
    // Shared store used by all feature screens.
    private let store: SwiftDataStore
    
    // MARK: - Initialization

    init() {
        
        // Create the persistence container.
        let persistence = PersistenceContainer()
        persistenceContainer = persistence

        // Create one ModelContext from the shared container.
        let context = ModelContext(persistence.container)
        
        // Create the shared data store.
        store = SwiftDataStore(context: context)
    }
    
    // MARK: - App Scene

    // The body property defines the scenes provided by the app.
    // A Scene represents a part of the application's user interface.
    var body: some Scene {
        
        // WindowGroup creates the main application window.
        // It displays the root ContentView.
        WindowGroup {
            
            // ContentView is the root screen of the application.
            // It contains the Favorites, History, and Settings tabs.
            ContentView(store: store)
            
            // Injects the SwiftData ModelContainer into
            // the SwiftUI environment.
            //
            // Child views can access the same container
                            // and its ModelContext through the environment.
            .modelContainer(persistenceContainer.container)
        }
    }
}
