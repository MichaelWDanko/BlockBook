import SwiftUI
import SwiftData

struct NeighborListView: View {
    @Environment(\.modelContext) private var modelContext
    @Query(sort: \Neighbor.name) private var neighbors: [Neighbor]
    @State private var showingAddNeighbor = false

    var body: some View {
        NavigationStack {
            List {
                ForEach(neighbors) { neighbor in
                    NavigationLink(destination: NeighborDetailView(neighbor: neighbor)) {
                        NeighborRowView(neighbor: neighbor)
                    }
                }
                .onDelete(perform: deleteNeighbors)
            }
            .navigationTitle("BlockBook")
            .toolbar {
                ToolbarItem(placement: .primaryAction) {
                    Button(action: { showingAddNeighbor = true }) {
                        Label("Add Neighbor", systemImage: "plus")
                    }
                }
                ToolbarItem(placement: .navigationBarLeading) {
                    EditButton()
                }
            }
            .sheet(isPresented: $showingAddNeighbor) {
                AddNeighborView()
            }
            .overlay {
                if neighbors.isEmpty {
                    ContentUnavailableView(
                        "No Neighbors Yet",
                        systemImage: "person.2.slash",
                        description: Text("Tap + to add your first neighbor.")
                    )
                }
            }
        }
    }

    private func deleteNeighbors(at offsets: IndexSet) {
        for index in offsets {
            modelContext.delete(neighbors[index])
        }
    }
}

private struct NeighborRowView: View {
    let neighbor: Neighbor

    var body: some View {
        HStack(spacing: 12) {
            NeighborAvatarView(photoData: neighbor.photoData, name: neighbor.name, size: 44)
            VStack(alignment: .leading, spacing: 2) {
                Text(neighbor.name)
                    .font(.headline)
                Text(neighbor.address)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }
            Spacer()
            if !neighbor.noteEntries.isEmpty {
                Text("\(neighbor.noteEntries.count)")
                    .font(.caption)
                    .foregroundStyle(.secondary)
                Image(systemName: "note.text")
                    .foregroundStyle(.secondary)
                    .font(.caption)
            }
        }
        .padding(.vertical, 4)
    }
}

#Preview {
    NeighborListView()
        .modelContainer(for: [Neighbor.self, Note.self], inMemory: true)
}
