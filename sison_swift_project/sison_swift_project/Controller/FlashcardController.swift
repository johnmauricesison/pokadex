
import SwiftData

struct FlashcardController {
    let context: ModelContext

    func addStudy(to deck: Deck, question: String, answer: String, colorHex: String? = nil) {
        context.insert(Flashcard(deck: deck, question: question, answer: answer, colorHex: colorHex))
    }
    func updateStudy(_ card: Flashcard, question: String, answer: String, colorHex: String? = nil) {
        card.question = question
        card.answer = answer
        card.colorHex = colorHex
    }

    func addGeneral(to deck: Deck, title: String, body: String, colorHex: String? = nil, assets: [FlashcardAsset] = []) {
        let c = Flashcard(deck: deck, title: title, body: body, colorHex: colorHex)
        c.assets.append(contentsOf: assets)
        context.insert(c)
    }
    func updateGeneral(_ card: Flashcard, title: String, body: String, colorHex: String? = nil, assets: [FlashcardAsset]) {
        card.title = title
        card.body = body
        card.colorHex = colorHex
        card.assets = assets
    }

    func delete(_ card: Flashcard) { context.delete(card) }
}
