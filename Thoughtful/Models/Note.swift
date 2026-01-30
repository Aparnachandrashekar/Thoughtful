import Foundation
import SwiftData

@Model
final class Note {
    var text: String
    var createdAt: Date
    var person: Person?

    @Relationship(deleteRule: .cascade, inverse: \Reminder.note)
    var reminders: [Reminder] = []

    init(text: String, person: Person) {
        self.text = text
        self.person = person
        self.createdAt = Date()
    }
}
