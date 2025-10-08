// Views/Decks/AddDeckSheet.swift
import SwiftUI
import SwiftData

struct AddDeckSheet: View {
    @Environment(\.dismiss) private var dismiss
    @Environment(\.modelContext) private var context
    @State private var title = ""
    @State private var details = ""
    @State private var colorHex = "#6E56CF"
    @State private var kind: DeckKind = .study

    private let swatches: [String] = ["#6E56CF","#0EA5E9","#F59E0B","#10B981","#EF4444","#EC4899","#8B5CF6"]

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
                Section("Accent Color") {
                    ColorSwatches(selection: $colorHex, swatches: swatches)
                }
            }
            .scrollContentBackground(.hidden)
            .background(GlassBackground())
            .navigationTitle("New Deck")
            .toolbar {
                ToolbarItem(placement: .cancellationAction) { Button("Cancel") { dismiss() } }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") {
                        guard !title.trimmingCharacters(in: .whitespaces).isEmpty else { return }
                        DeckController(context: context).create(title: title, details: details, colorHex: colorHex, kind: kind)
                        dismiss()
                    }
                }
            }
        }
    }
}
