//
//  DeckKind.swift
//  sison_swift_project
//
//  Created by STUDENT on 9/18/25.
//

// Models/DeckKind.swift
import Foundation

enum DeckKind: String, Codable, CaseIterable, Identifiable {
    case study
    case journal
    case notes
    case other

    var id: String { rawValue }
    var displayName: String {
        switch self {
        case .study:   return "Study"
        case .journal: return "Journal"
        case .notes:   return "Notes"
        case .other:   return "Other"
        }
    }
    var iconName: String {
        switch self {
        case .study:   return "rectangle.on.rectangle.angled"
        case .journal: return "book.closed"
        case .notes:   return "note.text"
        case .other:   return "square.grid.3x3"
        }
    }
}
