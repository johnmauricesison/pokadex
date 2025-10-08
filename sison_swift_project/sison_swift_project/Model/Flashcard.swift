// Models/Flashcard.swift
import SwiftData
import Foundation

@Model
final class Flashcard {
    // common
    var createdAt: Date
    var colorHex: String?
    var deck: Deck?

    // study-specific
    var question: String?
    var answer: String?

    // rich/general card
    var title: String?
    var body: String?
    @Relationship(deleteRule: .cascade) var assets: [FlashcardAsset] = []

    init(
        deck: Deck?,
        // study
        question: String? = nil,
        answer: String? = nil,
        // general
        title: String? = nil,
        body: String? = nil,
        colorHex: String? = nil
    ) {
        self.deck = deck
        self.question = question
        self.answer = answer
        self.title = title
        self.body = body
        self.colorHex = colorHex
        self.createdAt = Date()
    }
}

