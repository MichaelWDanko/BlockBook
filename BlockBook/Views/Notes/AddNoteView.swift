import SwiftUI
import SwiftData

struct AddNoteView: View {
    let neighbor: Neighbor
    @Environment(\.modelContext) private var modelContext
    @Environment(\.dismiss) private var dismiss

    @State private var title = ""
    @State private var content = ""

    var isValid: Bool { !title.trimmingCharacters(in: .whitespaces).isEmpty }

    var body: some View {
        NavigationStack {
            Form {
                Section("Title") {
                    TextField("e.g. Borrowed ladder", text: $title)
                }
                Section("Note") {
                    TextField("Write your note here…", text: $content, axis: .vertical)
                        .lineLimit(6...)
                }
            }
            .navigationTitle("New Note")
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
        }
    }

    private func save() {
        let note = Note(
            title: title.trimmingCharacters(in: .whitespaces),
            content: content
        )
        note.neighbor = neighbor
        modelContext.insert(note)
        dismiss()
    }
}
