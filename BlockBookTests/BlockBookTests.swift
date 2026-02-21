import Testing
import SwiftData
@testable import BlockBook

@Suite("BlockBook Tests")
struct BlockBookTests {

    @Test("Neighbor initializes with correct defaults")
    func neighborDefaults() {
        let neighbor = Neighbor(name: "Alice Smith", address: "123 Maple St")
        #expect(neighbor.name == "Alice Smith")
        #expect(neighbor.address == "123 Maple St")
        #expect(neighbor.notes == "")
        #expect(neighbor.noteEntries.isEmpty)
        #expect(neighbor.photoData == nil)
    }

    @Test("Note associates with neighbor")
    func noteNeighborRelationship() {
        let neighbor = Neighbor(name: "Bob Jones", address: "456 Oak Ave")
        let note = Note(title: "Friendly", content: "Always waves hello.")
        note.neighbor = neighbor
        #expect(note.neighbor?.name == "Bob Jones")
    }
}
