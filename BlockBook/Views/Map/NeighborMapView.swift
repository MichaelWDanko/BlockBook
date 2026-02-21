import SwiftUI
import SwiftData
import MapKit

struct NeighborMapView: View {
    @Query private var neighbors: [Neighbor]
    @State private var selectedNeighbor: Neighbor?
    @State private var position: MapCameraPosition = .automatic

    private var mappableNeighbors: [Neighbor] {
        neighbors.filter { $0.latitude != nil && $0.longitude != nil }
    }

    var body: some View {
        NavigationStack {
            Map(position: $position, selection: $selectedNeighbor) {
                ForEach(mappableNeighbors) { neighbor in
                    Annotation(
                        neighbor.name,
                        coordinate: CLLocationCoordinate2D(
                            latitude: neighbor.latitude!,
                            longitude: neighbor.longitude!
                        ),
                        anchor: .bottom
                    ) {
                        NeighborAvatarView(photoData: neighbor.photoData, name: neighbor.name, size: 36)
                            .overlay {
                                Circle()
                                    .stroke(selectedNeighbor?.id == neighbor.id ? Color.accentColor : Color.clear, lineWidth: 2)
                            }
                    }
                    .tag(neighbor)
                }
            }
            .mapStyle(.standard(elevation: .realistic))
            .navigationTitle("Map")
            .overlay(alignment: .bottom) {
                if mappableNeighbors.isEmpty {
                    ContentUnavailableView(
                        "No Pinned Neighbors",
                        systemImage: "mappin.slash",
                        description: Text("Neighbors with addresses will appear here once geocoded.")
                    )
                    .background(.ultraThinMaterial)
                    .clipShape(RoundedRectangle(cornerRadius: 16))
                    .padding()
                }
            }
            .sheet(item: $selectedNeighbor) { neighbor in
                NavigationStack {
                    NeighborDetailView(neighbor: neighbor)
                }
                .presentationDetents([.medium, .large])
            }
        }
    }
}

#Preview {
    NeighborMapView()
        .modelContainer(for: [Neighbor.self, Note.self], inMemory: true)
}
