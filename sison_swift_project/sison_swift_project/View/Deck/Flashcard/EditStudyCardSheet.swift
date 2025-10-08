// Views/Decks/EditStudyCardSheet.swift
import SwiftUI
import SwiftData

struct EditStudyCardSheet: View {
    @Environment(\.dismiss) private var dismiss
    @Environment(\.modelContext) private var context
    let card: Flashcard

    @State private var question: String
    @State private var answer: String
    @State private var colorHex: String?

    private let swatches: [String] = [
        "#6E56CF","#0EA5E9","#F59E0B",
        "#10B981","#EF4444","#EC4899","#8B5CF6"
    ]

    init(card: Flashcard) {
        self.card = card
        _question = State(initialValue: card.question ?? "")
        _answer   = State(initialValue: card.answer ?? "")
        _colorHex = State(initialValue: card.colorHex)
    }

    var body: some View {
        NavigationStack {
            Form {
                Section("Edit") {
                    TextField("Question", text: $question, axis: .vertical)
                        .lineLimit(2...5)
                    TextField("Answer", text: $answer, axis: .vertical)
                        .lineLimit(2...5)
                }
                Section("Accent (optional)") {
                    ColorSwatches(
                        selection: Binding(
                            get: { colorHex ?? "" },
                            set: { colorHex = $0.isEmpty ? nil : $0 }
                        ),
                        swatches: swatches
                    )
                }
            }
            .scrollContentBackground(.hidden)
            .background(GlassBackground())
            .navigationTitle("Edit Card")
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") { dismiss() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") {
                        FlashcardController(context: context)
                            .updateStudy(card,
                                         question: question,
                                         answer: answer,
                                         colorHex: colorHex)
                        dismiss()
                    }
                }
            }
        }
    }
}
