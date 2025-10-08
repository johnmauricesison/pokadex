
import SwiftUI
import SwiftData

@Model
final class Deck {
    @Attribute(.unique) var id: UUID
    var title: String
    var details: String
    var colorHex: String
    var kind: DeckKind
    @Relationship(deleteRule: .cascade, inverse: \Flashcard.deck) var cards: [Flashcard] = []

    init(
        id: UUID = UUID(),
        title: String,
        details: String,
        colorHex: String = "#6E56CF",
        kind: DeckKind = .study
    ) {
        self.id = id
        self.title = title
        self.details = details
        self.colorHex = colorHex
        self.kind = kind
    }
}

extension Deck {
    var color: Color { Color(hex: colorHex) ?? .purple }
}
