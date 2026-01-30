import Foundation
import SwiftData

@Model
final class Person {
    var name: String
    @Attribute(.externalStorage) var photo: Data?
    var relationship: String?
    var createdAt: Date

    @Relationship(deleteRule: .cascade, inverse: \Note.person)
    var notes: [Note] = []

    init(name: String, photo: Data? = nil, relationship: String? = nil) {
        self.name = name
        self.photo = photo
        self.relationship = relationship
        self.createdAt = Date()
    }
}
