
import SwiftData

struct DeckController {
    let context: ModelContext

    func create(title: String, details: String, colorHex: String, kind: DeckKind) {
        context.insert(Deck(title: title, details: details, colorHex: colorHex, kind: kind))
    }
    func update(_ deck: Deck, title: String, details: String, colorHex: String, kind: DeckKind) {
        deck.title = title
        deck.details = details
        deck.colorHex = colorHex
        deck.kind = kind
    }
    func delete(_ deck: Deck) {
        context.delete(deck)
    }
}
