import SwiftUI

struct ContentView: View {
    var body: some View {
        TabView {
            NeighborListView()
                .tabItem {
                    Label("Neighbors", systemImage: "person.2.fill")
                }

            NeighborMapView()
                .tabItem {
                    Label("Map", systemImage: "map.fill")
                }
        }
    }
}

#Preview {
    ContentView()
        .modelContainer(for: [Neighbor.self, Note.self], inMemory: true)
}
