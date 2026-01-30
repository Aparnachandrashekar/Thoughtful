import SwiftUI
import SwiftData

@main
struct ThoughtfulApp: App {
    var body: some Scene {
        WindowGroup {
            HomeView()
        }
        .modelContainer(for: [Person.self, Note.self, Reminder.self])
    }
}
