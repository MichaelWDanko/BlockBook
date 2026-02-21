import SwiftUI
import SwiftData

@main
struct BlockBookApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        .modelContainer(for: [Neighbor.self, Note.self], cloudKitDatabase: .automatic)
    }
}
