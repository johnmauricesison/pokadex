// Views/Decks/EditDeckSheet.swift
import SwiftUI
import SwiftData

struct EditDeckSheet: View, Identifiable {
    var id: UUID { deck.id }
    @Environment(\.dismiss) private var dismiss
    @Environment(\.modelContext) private var context
    let deck: Deck

    @State private var title: String
    @State private var details: String
    @State private var colorHex: String
    @State private var kind: DeckKind
    private let swatches: [String] = ["#6E56CF","#0EA5E9","#F59E0B","#10B981","#EF4444","#EC4899","#8B5CF6"]

    init(deck: Deck) {
        self.deck = deck
        _title = State(initialValue: deck.title)
        _details = State(initialValue: deck.details)
        _colorHex = State(initialValue: deck.colorHex)
        _kind = State(initialValue: deck.kind)
    }

    var body: some View {
        NavigationStack {
            Form {
                Section("Deck Info") {
                    TextField("Title", text: $title)
                    TextField("Description", text: $details, axis: .vertical).lineLimit(2...4)
                }
                Section("Purpose") {
                    Picker("Deck Type", selection: $kind) {
                        ForEach(DeckKind.allCases) { k in
                            Label(k.displayName, systemImage: k.iconName).tag(k)
                        }
                    }
                    .pickerStyle(.navigationLink)
                }
                Section("Accent Color") { ColorSwatches(selection: $colorHex, swatches: swatches) }
            }
            .scrollContentBackground(.hidden)
            .background(GlassBackground())
            .navigationTitle("Edit Deck")
            .toolbar {
                ToolbarItem(placement: .cancellationAction) { Button("Cancel") { dismiss() } }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") {
                        DeckController(context: context).update(deck, title: title, details: details, colorHex: colorHex, kind: kind)
                        dismiss()
                    }
                }
            }
        }
    }
}
