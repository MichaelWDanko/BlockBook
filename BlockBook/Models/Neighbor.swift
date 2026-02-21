import SwiftData
import Foundation

@Model
final class Neighbor {
    var name: String
    var address: String
    var notes: String
    var photoData: Data?
    var latitude: Double?
    var longitude: Double?
    var createdAt: Date

    @Relationship(deleteRule: .cascade, inverse: \Note.neighbor)
    var noteEntries: [Note]

    init(name: String, address: String, notes: String = "") {
        self.name = name
        self.address = address
        self.notes = notes
        self.createdAt = Date()
        self.noteEntries = []
    }
}
