import SwiftUI
import SwiftData

struct NoteComposerView: View {
    @Environment(\.modelContext) private var modelContext
    @Environment(\.dismiss) private var dismiss

    @Query(sort: \Person.name) private var people: [Person]

    @State private var noteText = ""
    @State private var selectedPerson: Person?
    @State private var isCreatingNewPerson = false
    @State private var newPersonName = ""

    private var canSave: Bool {
        let hasText = !noteText.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
        let hasPerson = selectedPerson != nil || !newPersonName.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
        return hasText && hasPerson
    }

    var body: some View {
        NavigationStack {
            Form {
                personSection
                noteSection
            }
            .navigationTitle("New Note")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") { dismiss() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save", action: save)
                        .disabled(!canSave)
                }
            }
        }
    }

    private var personSection: some View {
        Section {
            if isCreatingNewPerson {
                TextField("Name", text: $newPersonName)
                    .textInputAutocapitalization(.words)
            } else if people.isEmpty {
                TextField("Name", text: $newPersonName)
                    .textInputAutocapitalization(.words)
            } else {
                Picker("Person", selection: $selectedPerson) {
                    Text("Select someone").tag(nil as Person?)
                    ForEach(people) { person in
                        Text(person.name).tag(person as Person?)
                    }
                }
            }

            if !people.isEmpty {
                Toggle("Add new person", isOn: $isCreatingNewPerson)
                    .onChange(of: isCreatingNewPerson) { _, isNew in
                        if isNew {
                            selectedPerson = nil
                        } else {
                            newPersonName = ""
                        }
                    }
            }
        } header: {
            Text("About")
        }
    }

    private var noteSection: some View {
        Section {
            TextEditor(text: $noteText)
                .frame(minHeight: 120)
        } header: {
            Text("Note")
        }
    }

    private func save() {
        let person: Person
        if let selected = selectedPerson {
            person = selected
        } else {
            let trimmedName = newPersonName.trimmingCharacters(in: .whitespacesAndNewlines)
            person = Person(name: trimmedName)
            modelContext.insert(person)
        }

        let trimmedText = noteText.trimmingCharacters(in: .whitespacesAndNewlines)
        let note = Note(text: trimmedText, person: person)
        modelContext.insert(note)

        dismiss()
    }
}

#Preview {
    NoteComposerView()
        .modelContainer(for: [Person.self, Note.self, Reminder.self], inMemory: true)
}
