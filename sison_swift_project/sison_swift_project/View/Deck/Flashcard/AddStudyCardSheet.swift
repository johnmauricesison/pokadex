//
//  AddStudyCardSheet.swift
//  sison_swift_project
//
//  Created by STUDENT on 9/18/25.
//


import SwiftUI
import SwiftData

struct AddStudyCardSheet: View {
    @Environment(\.dismiss) private var dismiss
    @Environment(\.modelContext) private var context
    let deck: Deck
    @State private var question = ""
    @State private var answer = ""
    @State private var colorHex: String? = nil
    private let swatches: [String] = ["#6E56CF","#0EA5E9","#F59E0B","#10B981","#EF4444","#EC4899","#8B5CF6"]

    var body: some View {
        NavigationStack {
            Form {
                Section("Study Card") {
                    TextField("Question", text: $question, axis: .vertical).lineLimit(2...5)
                    TextField("Answer", text: $answer, axis: .vertical).lineLimit(2...5)
                }
                Section("Accent (optional)") {
                    ColorSwatches(selection: Binding(
                        get: { colorHex ?? "" },
                        set: { colorHex = $0.isEmpty ? nil : $0 }
                    ), swatches: swatches)
                }
            }
            .scrollContentBackground(.hidden)
            .background(GlassBackground())
            .navigationTitle("Add Card")
            .toolbar {
                ToolbarItem(placement: .cancellationAction) { Button("Cancel") { dismiss() } }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") {
                        guard !question.trimmingCharacters(in: .whitespaces).isEmpty,
                              !answer.trimmingCharacters(in: .whitespaces).isEmpty else { return }
                        FlashcardController(context: context).addStudy(to: deck, question: question, answer: answer, colorHex: colorHex)
                        dismiss()
                    }
                }
            }
        }
    }
}
