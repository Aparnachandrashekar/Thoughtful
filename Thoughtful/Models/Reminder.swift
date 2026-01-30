import Foundation
import SwiftData

@Model
final class Reminder {
    var triggerDate: Date
    var isCompleted: Bool
    var note: Note?

    init(triggerDate: Date, note: Note) {
        self.triggerDate = triggerDate
        self.note = note
        self.isCompleted = false
    }
}
