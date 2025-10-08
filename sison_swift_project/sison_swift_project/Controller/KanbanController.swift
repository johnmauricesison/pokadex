// Controllers/KanbanController.swift
import SwiftData

struct KanbanController {
    let context: ModelContext

    func ensureDefaultBoard() -> KanbanBoard {
        let descriptor = FetchDescriptor<KanbanBoard>()
        if let board = try? context.fetch(descriptor).first { return board }
        let board = KanbanBoard(title: "My Kanban Board")
        context.insert(board)
        // seed columns
        context.insert(KanbanColumn(title: "To Do", sortOrder: 0, board: board))
        context.insert(KanbanColumn(title: "In Progress", sortOrder: 1, board: board))
        context.insert(KanbanColumn(title: "Done", sortOrder: 2, board: board))
        return board
    }

    func addColumn(title: String, to board: KanbanBoard) {
        let next = (board.columns.map{$0.sortOrder}.max() ?? -1) + 1
        context.insert(KanbanColumn(title: title, sortOrder: next, board: board))
    }
    func renameColumn(_ column: KanbanColumn, title: String) { column.title = title }
    func deleteColumn(_ column: KanbanColumn) { context.delete(column) }

    func addTask(title: String, note: String = "", to column: KanbanColumn) {
        let next = (column.tasks.map{$0.sortOrder}.max() ?? -1) + 1
        context.insert(KanbanTask(title: title, note: note, sortOrder: next, column: column))
    }
    func updateTask(_ task: KanbanTask, title: String, note: String) {
        task.title = title; task.note = note
    }
    func deleteTask(_ task: KanbanTask) { context.delete(task) }
}
