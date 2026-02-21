import SwiftUI
import SwiftData

struct NeighborDetailView: View {
    @Bindable var neighbor: Neighbor
    @Environment(\.modelContext) private var modelContext
    @State private var showingAddNote = false
    @State private var showingEditNeighbor = false

    var body: some View {
        List {
            Section {
                HStack {
                    Spacer()
                    NeighborAvatarView(photoData: neighbor.photoData, name: neighbor.name, size: 80)
                    Spacer()
                }
                .listRowBackground(Color.clear)
            }

            Section("Info") {
                LabeledContent("Address", value: neighbor.address)
                LabeledContent("Added", value: neighbor.createdAt.formatted(date: .abbreviated, time: .omitted))
            }

            if !neighbor.notes.isEmpty {
                Section("About") {
                    Text(neighbor.notes)
                        .foregroundStyle(.secondary)
                }
            }

            Section {
                ForEach(neighbor.noteEntries.sorted(by: { $0.createdAt > $1.createdAt })) { note in
                    VStack(alignment: .leading, spacing: 4) {
                        Text(note.title)
                            .font(.headline)
                        Text(note.content)
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                            .lineLimit(2)
                        Text(note.createdAt.formatted(date: .abbreviated, time: .shortened))
                            .font(.caption2)
                            .foregroundStyle(.tertiary)
                    }
                    .padding(.vertical, 2)
                }
                .onDelete(perform: deleteNotes)

                Button(action: { showingAddNote = true }) {
                    Label("Add Note", systemImage: "plus")
                }
            } header: {
                Text("Notes (\(neighbor.noteEntries.count))")
            }
        }
        .navigationTitle(neighbor.name)
        .navigationBarTitleDisplayMode(.large)
        .toolbar {
            ToolbarItem(placement: .primaryAction) {
                Button("Edit") { showingEditNeighbor = true }
            }
        }
        .sheet(isPresented: $showingAddNote) {
            AddNoteView(neighbor: neighbor)
        }
        .sheet(isPresented: $showingEditNeighbor) {
            EditNeighborView(neighbor: neighbor)
        }
    }

    private func deleteNotes(at offsets: IndexSet) {
        let sorted = neighbor.noteEntries.sorted(by: { $0.createdAt > $1.createdAt })
        for index in offsets {
            modelContext.delete(sorted[index])
        }
    }
}

#Preview {
    let config = ModelConfiguration(isStoredInMemoryOnly: true)
    let container = try! ModelContainer(for: Neighbor.self, Note.self, configurations: config)
    let neighbor = Neighbor(name: "Alice Smith", address: "123 Maple St")
    container.mainContext.insert(neighbor)
    return NavigationStack {
        NeighborDetailView(neighbor: neighbor)
    }
    .modelContainer(container)
}
