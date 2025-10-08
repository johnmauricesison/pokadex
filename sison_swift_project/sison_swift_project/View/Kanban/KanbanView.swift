// Views/Extras/KanbanView.swift
import SwiftUI
import SwiftData


struct KanbanView: View {
    @Environment(\.modelContext) private var context
    @Query private var boards: [KanbanBoard]
    @State private var activeBoard: KanbanBoard?

    var body: some View {
        Group {
            if let board = activeBoard ?? boards.first {
                KanbanBoardView(board: board)
            } else {
                ProgressView().task {
                    let board = KanbanController(context: context).ensureDefaultBoard()
                    activeBoard = board
                }
            }
        }
    }
}
