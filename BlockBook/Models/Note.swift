import SwiftData
import Foundation

@Model
final class Note {
    var title: String
    var content: String
    var createdAt: Date

    var neighbor: Neighbor?

    init(title: String, content: String) {
        self.title = title
        self.content = content
        self.createdAt = Date()
    }
}
