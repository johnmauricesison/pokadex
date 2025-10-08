//
//  KanbanBoardView.swift
//  sison_swift_project
//
//  Created by STUDENT on 9/18/25.
//

import SwiftUI
import SwiftData

struct KanbanBoardView: View {
    @Environment(\.modelContext) private var context
    let board: KanbanBoard

    @State private var showAddColumn = false
    @State private var newColumnTitle = ""

    @Query private var columns: [KanbanColumn]

    init(board: KanbanBoard) {
        self.board = board
        let bID = board.persistentModelID
        _columns = Query(
            filter: #Predicate<KanbanColumn> { $0.board?.persistentModelID == bID },
            sort: \.sortOrder,
            order: .forward,
            animation: .snappy
        )
    }

    var body: some View {
        NavigationStack {
            ScrollView(.horizontal) {
                HStack(spacing: 16) {
                    ForEach(columns) { column in
                        KanbanColumnView(column: column)
                            .frame(width: 300)
                    }
                    addColumnCard.frame(width: 260)
                }
                .padding()
            }
            .background(GlassBackground())
            .navigationTitle(board.title)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button { showAddColumn = true } label: {
                        Label("Add Column", systemImage: "plus")
                    }
                }
            }
            .alert("New Column", isPresented: $showAddColumn) {
                TextField("Title", text: $newColumnTitle)
                Button("Add") {
                    let title = newColumnTitle.trimmingCharacters(in: .whitespaces)
                    guard !title.isEmpty else { return }
                    KanbanController(context: context).addColumn(title: title, to: board)
                    newColumnTitle = ""
                }
                Button("Cancel", role: .cancel) { newColumnTitle = "" }
            } message: {
                Text("Add a column to your board.")
            }
        }
    }

    private var addColumnCard: some View {
        GlassCard {
            VStack(spacing: 12) {
                Image(systemName: "plus.rectangle.on.rectangle")
                    .font(.title)
                    .foregroundStyle(.secondary)
                Button("Add Column") { showAddColumn = true }
                    .buttonStyle(.borderedProminent)
            }
        }
    }
}
