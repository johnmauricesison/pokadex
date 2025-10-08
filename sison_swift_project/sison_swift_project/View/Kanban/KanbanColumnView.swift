//
//  KanbanColumnView.swift
//  sison_swift_project
//
//  Created by STUDENT on 9/18/25.
//


import SwiftUI
import SwiftData

struct KanbanColumnView: View {
    @Environment(\.modelContext) private var context
    let column: KanbanColumn

    @State private var showAddTask = false
    @State private var showRename = false
    @State private var newTitle = ""

    @Query private var tasks: [KanbanTask]

    init(column: KanbanColumn) {
        self.column = column
        let cID = column.persistentModelID
        _tasks = Query(
            filter: #Predicate<KanbanTask> { $0.column?.persistentModelID == cID },
            sort: \.sortOrder,
            order: .forward,
            animation: .snappy
        )
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack {
                Text(column.title).font(.headline)
                Spacer()
                Menu {
                    Button("Rename") { newTitle = column.title; showRename = true }
                    Button(role: .destructive) {
                        KanbanController(context: context).deleteColumn(column)
                    } label: { Label("Delete Column", systemImage: "trash") }
                } label: {
                    Image(systemName: "ellipsis.circle").foregroundStyle(.secondary)
                }
            }

            ForEach(tasks) { task in
                TaskCard(task: task)
                    .contextMenu {
                        Button("Edit") { showEdit(task) }
                        Button(role: .destructive) {
                            KanbanController(context: context).deleteTask(task)
                        } label: { Label("Delete", systemImage: "trash") }
                    }
            }

            Button { showAddTask = true } label: {
                Label("Add Task", systemImage: "plus").font(.subheadline)
            }
            .buttonStyle(.bordered)
        }
        .padding(12)
        .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 16))
        .overlay(RoundedRectangle(cornerRadius: 16).stroke(.white.opacity(0.35)))
        .shadow(color: .black.opacity(0.06), radius: 10, x: 0, y: 6)
        .sheet(isPresented: $showAddTask) { AddTaskSheet(column: column) }
        .alert("Rename Column", isPresented: $showRename) {
            TextField("Title", text: $newTitle)
            Button("Save") {
                let name = newTitle.trimmingCharacters(in: .whitespaces)
                guard !name.isEmpty else { return }
                KanbanController(context: context).renameColumn(column, title: name)
            }
            Button("Cancel", role: .cancel) {}
        }
    }

    private func showEdit(_ task: KanbanTask) {
        // quick inline edit via alert; switch to sheet if you prefer
        _ = task.title
        _  = task.note
        let alertID = UUID()
        // present an editing alert using a temporary view:
        // For brevity, use the sheet-based editor instead:
        _ = alertID
    }
}

struct TaskCard: View {
    let task: KanbanTask
    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(task.title).font(.body)
            if !task.note.isEmpty {
                Text(task.note).font(.caption).foregroundStyle(.secondary)
            }
        }
        .padding(.vertical, 10)
        .padding(.horizontal, 12)
        .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 12))
        .overlay(RoundedRectangle(cornerRadius: 12).stroke(.white.opacity(0.35)))
    }
}
