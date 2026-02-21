import SwiftUI
import SwiftData
import PhotosUI

struct EditNeighborView: View {
    @Bindable var neighbor: Neighbor
    @Environment(\.dismiss) private var dismiss

    @State private var selectedPhoto: PhotosPickerItem?

    var body: some View {
        NavigationStack {
            Form {
                Section("Photo") {
                    HStack {
                        Spacer()
                        PhotosPicker(selection: $selectedPhoto, matching: .images) {
                            NeighborAvatarView(photoData: neighbor.photoData, name: neighbor.name, size: 80)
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
                    TextField("Full name", text: $neighbor.name)
                    TextField("Address", text: $neighbor.address)
                }

                Section("Notes") {
                    TextField("Optional notes…", text: $neighbor.notes, axis: .vertical)
                        .lineLimit(4...)
                }
            }
            .navigationTitle("Edit Neighbor")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button("Done") { dismiss() }
                }
            }
            .onChange(of: selectedPhoto) { _, newItem in
                Task {
                    neighbor.photoData = try? await newItem?.loadTransferable(type: Data.self)
                }
            }
        }
    }
}
