
import SwiftUI
import SwiftData

struct EditTaskSheet: View, Identifiable {
    var id: UUID { task.id }
    @Environment(\.dismiss) private var dismiss
    @Environment(\.modelContext) private var context
    let task: KanbanTask
    @State private var title: String
    @State private var note: String

    init(task: KanbanTask) {
        self.task = task
        _title = State(initialValue: task.title)
        _note  = State(initialValue: task.note)
    }

    var body: some View {
        NavigationStack {
            Form {
                Section("Task") {
                    TextField("Title", text: $title)
                    TextField("Note", text: $note, axis: .vertical).lineLimit(2...5)
                }
            }
            .scrollContentBackground(.hidden)
            .background(GlassBackground())
            .navigationTitle("Edit Task")
            .toolbar {
                ToolbarItem(placement: .cancellationAction) { Button("Cancel") { dismiss() } }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") {
                        KanbanController(context: context).updateTask(task, title: title, note: note)
                        dismiss()
                    }
                }
            }
        }
    }
}
