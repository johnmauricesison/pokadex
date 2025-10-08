// Models/Kanban.swift
import SwiftUI
import SwiftData

@Model
final class KanbanBoard {
    @Attribute(.unique) var id: UUID
    var title: String
    @Relationship(deleteRule: .cascade) var columns: [KanbanColumn] = []

    init(id: UUID = UUID(), title: String = "My Kanban Board") {
        self.id = id
        self.title = title
    }
}

@Model
final class KanbanColumn {
    @Attribute(.unique) var id: UUID
    var title: String
    var sortOrder: Int
    var board: KanbanBoard?
    @Relationship(deleteRule: .cascade, inverse: \KanbanTask.column) var tasks: [KanbanTask] = []

    init(id: UUID = UUID(), title: String, sortOrder: Int, board: KanbanBoard?) {
        self.id = id
        self.title = title
        self.sortOrder = sortOrder
        self.board = board
    }
}

@Model
final class KanbanTask {
    @Attribute(.unique) var id: UUID
    var title: String
    var note: String
    var createdAt: Date
    var sortOrder: Int
    var column: KanbanColumn?

    init(id: UUID = UUID(), title: String, note: String = "", createdAt: Date = .now, sortOrder: Int, column: KanbanColumn?) {
        self.id = id
        self.title = title
        self.note = note
        self.createdAt = createdAt
        self.sortOrder = sortOrder
        self.column = column
    }
}
