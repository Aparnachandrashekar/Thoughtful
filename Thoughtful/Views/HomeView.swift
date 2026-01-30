import SwiftUI
import SwiftData

struct HomeView: View {
    @Query(sort: \Note.createdAt, order: .reverse) private var notes: [Note]
    @State private var isShowingComposer = false

    var body: some View {
        NavigationStack {
            Group {
                if notes.isEmpty {
                    emptyState
                } else {
                    notesList
                }
            }
            .navigationTitle("Thoughtful")
            .toolbar {
                ToolbarItem(placement: .primaryAction) {
                    Button(action: addNote) {
                        Image(systemName: "plus")
                    }
                }
            }
            .sheet(isPresented: $isShowingComposer) {
                NoteComposerView()
            }
        }
    }

    private var emptyState: some View {
        ContentUnavailableView(
            "No notes yet",
            systemImage: "heart.text.square",
            description: Text("Tap + to add a note about someone")
        )
    }

    private var notesList: some View {
        List(notes) { note in
            VStack(alignment: .leading, spacing: 4) {
                if let person = note.person {
                    Text(person.name)
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }
                Text(note.text)
                    .font(.body)
                    .lineLimit(2)
            }
            .padding(.vertical, 4)
        }
        .listStyle(.plain)
    }

    private func addNote() {
        isShowingComposer = true
    }
}

#Preview {
    HomeView()
        .modelContainer(for: [Person.self, Note.self, Reminder.self], inMemory: true)
}
