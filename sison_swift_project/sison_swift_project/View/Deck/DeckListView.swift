// Views/Decks/DeckListView.swift
import SwiftUI
import SwiftData

struct DeckListView: View {
    @Environment(\.modelContext) private var context
    @Query(sort: \Deck.title, order: .forward, animation: .snappy) private var decks: [Deck]
    @State private var showAdd = false
    @State private var editDeck: Deck?

    var body: some View {
        NavigationStack {
            Group {
                if decks.isEmpty {
                    ContentUnavailableView("No Decks Yet", systemImage: "square.stack.3d.up.slash", description: Text("Create your first deck to get started."))
                } else {
                    List {
                        ForEach(decks) { deck in
                            NavigationLink(destination: DeckDetailView(deck: deck)) {
                                DeckRowGlass(deck: deck)
                                    .listRowBackground(Color.clear)
                            }
                            .swipeActions(edge: .trailing, allowsFullSwipe: true) {
                                Button(role: .destructive) {
                                    DeckController(context: context).delete(deck)
                                } label: {
                                    Label("Delete", systemImage: "trash")
                                }
                                Button {
                                    editDeck = deck
                                } label: {
                                    Label("Edit", systemImage: "pencil")
                                }.tint(.blue)
                            }
                        }
                    }
                    .listStyle(.plain)
                    .scrollContentBackground(.hidden)
                }
            }
            .background(GlassBackground())
            .navigationTitle("Decks")
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button { showAdd = true } label: { Image(systemName: "plus") }
                }
            }
            .sheet(isPresented: $showAdd) { AddDeckSheet() }
            .sheet(item: $editDeck) { deck in EditDeckSheet(deck: deck) }
        }
    }
}

struct DeckRowGlass: View {
    let deck: Deck
    var body: some View {
        HStack(spacing: 12) {
            RoundedRectangle(cornerRadius: 8)
                .fill(deck.color.opacity(0.95))
                .frame(width: 10, height: 48)
                .overlay(RoundedRectangle(cornerRadius: 8).stroke(.white.opacity(0.35), lineWidth: 0.5))
            VStack(alignment: .leading, spacing: 4) {
                Text(deck.title).font(.headline)
                Text(deck.details).font(.caption).lineLimit(2).foregroundStyle(.secondary)
            }
            Spacer()
            Image(systemName: "chevron.right").font(.footnote).foregroundStyle(.secondary)
        }
        .padding(12)
        .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 14))
        .overlay(RoundedRectangle(cornerRadius: 14).stroke(.white.opacity(0.35)))
        .shadow(color: .black.opacity(0.06), radius: 10, x: 0, y: 6)
    }
}
