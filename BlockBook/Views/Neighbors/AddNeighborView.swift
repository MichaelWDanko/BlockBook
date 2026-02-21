import SwiftUI
import SwiftData
import PhotosUI

struct AddNeighborView: View {
    @Environment(\.modelContext) private var modelContext
    @Environment(\.dismiss) private var dismiss

    @State private var name = ""
    @State private var address = ""
    @State private var notes = ""
    @State private var selectedPhoto: PhotosPickerItem?
    @State private var photoData: Data?

    var isValid: Bool { !name.trimmingCharacters(in: .whitespaces).isEmpty }

    var body: some View {
        NavigationStack {
            Form {
                Section("Photo") {
                    HStack {
                        Spacer()
                        PhotosPicker(selection: $selectedPhoto, matching: .images) {
                            NeighborAvatarView(photoData: photoData, name: name.isEmpty ? "?" : name, size: 80)
                                .overlay(alignment: .bottomTrailing) {
                                    Image(systemName: "pencil.circle.fill")
                                        .symbolRenderingMode(.multicolor)
                                        .font(.title3)
                                        .offset(x: 4, y: 4)
                                }
                        }
                        Spacer()
                    }
                    .listRowBackground(Color.clear)
                }

                Section("Details") {
                    TextField("Full name", text: $name)
                    TextField("Address", text: $address)
                }

                Section("Notes") {
                    TextField("Optional notes about this neighbor…", text: $notes, axis: .vertical)
                        .lineLimit(4...)
                }
            }
            .navigationTitle("New Neighbor")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") { dismiss() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") { save() }
                        .disabled(!isValid)
                }
            }
            .onChange(of: selectedPhoto) { _, newItem in
                Task {
                    photoData = try? await newItem?.loadTransferable(type: Data.self)
                }
            }
        }
    }

    private func save() {
        let neighbor = Neighbor(
            name: name.trimmingCharacters(in: .whitespaces),
            address: address.trimmingCharacters(in: .whitespaces),
            notes: notes
        )
        neighbor.photoData = photoData
        modelContext.insert(neighbor)
        dismiss()
    }
}

#Preview {
    AddNeighborView()
        .modelContainer(for: [Neighbor.self, Note.self], inMemory: true)
}
