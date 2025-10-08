//
//  AddColumnSheet.swift
//  sison_swift_project
//
//  Created by STUDENT on 9/18/25.
//

import SwiftUI
import SwiftData

struct AddColumnSheet: View {
    @Environment(\.dismiss) private var dismiss
    @Environment(\.modelContext) private var context
    let board: KanbanBoard
    @State private var title = ""

    var body: some View {
        NavigationStack {
            Form {
                Section("Column") { TextField("Title", text: $title) }
            }
            .scrollContentBackground(.hidden)
            .background(GlassBackground())
            .navigationTitle("New Column")
            .toolbar {
                ToolbarItem(placement: .cancellationAction) { Button("Cancel") { dismiss() } }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") {
                        guard !title.trimmingCharacters(in: .whitespaces).isEmpty else { return }
                        KanbanController(context: context).addColumn(title: title, to: board)
                        dismiss()
                    }
                }
            }
        }
    }
}
