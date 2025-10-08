//
//  sison_swift_projectApp.swift
//  sison_swift_project
//
//  Created by STUDENT on 8/28/25.
//

import SwiftUI
import SwiftData
import FirebaseCore
import FirebaseAuth

@main
struct sison_swift_projectApp: App {
    init() { FirebaseApp.configure() }

    var body: some Scene {
        WindowGroup { AuthGateView() }
            .modelContainer(for: [Deck.self, Flashcard.self, FlashcardAsset.self,
                                  KanbanBoard.self, KanbanColumn.self, KanbanTask.self])
    }
}
