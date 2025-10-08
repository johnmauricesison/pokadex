// Views/Decks/DeckDetailView.swift
import SwiftUI
import SwiftData

struct DeckDetailView: View {
    @Environment(\.modelContext) private var context
    @State private var showAddCard = false
    @State private var editCard: Flashcard?

    @Query private var cards: [Flashcard]
    let deck: Deck

    init(deck: Deck) {
        self.deck = deck
        let deckID = deck.persistentModelID
        _cards = Query(
            filter: #Predicate<Flashcard> { $0.deck?.persistentModelID == deckID },
            sort: \.createdAt, order: .reverse, animation: .snappy
        )
    }

    var body: some View {
        VStack(spacing: 0) {
            header
            if deck.kind == .study {
                studyList
            } else {
                generalList
            }
            footer
        }
        .background(GlassBackground())
        .navigationTitle(deck.title)
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .navigationBarTrailing) {
                Button { showAddCard = true } label: { Image(systemName: "plus") }
            }
        }
        .sheet(isPresented: $showAddCard) {
            if deck.kind == .study {
                AddStudyCardSheet(deck: deck)
            } else {
                AddGeneralCardSheet(deck: deck)
            }
        }
        .sheet(item: $editCard) { card in
            if deck.kind == .study {
                EditStudyCardSheet(card: card)
            } else {
                EditGeneralCardSheet(card: card)
            }
        }
    }

    // MARK: Header
    private var header: some View {
        GlassCard {
            HStack(spacing: 12) {
                RoundedRectangle(cornerRadius: 10)
                    .fill(deck.color.opacity(0.95))
                    .frame(width: 14, height: 50)
                    .overlay(RoundedRectangle(cornerRadius: 10).stroke(.white.opacity(0.4)))
                VStack(alignment: .leading, spacing: 4) {
                    Text(deck.title).font(.headline)
                    Text("\(deck.kind.displayName) • \(deck.details)")
                        .font(.caption).foregroundStyle(.secondary)
                }
                Spacer()
                Text("\(cards.count) items")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }
        }
        .padding([.horizontal, .top])
    }

    // MARK: Study list
    private var studyList: some View {
        Group {
            if cards.isEmpty {
                ContentUnavailableView("No Cards", systemImage: "square.on.square", description: Text("Add your first study card."))
                    .padding()
            } else {
                List {
                    ForEach(cards) { card in
                        StudyCardRow(card: card, accent: deck.color)
                            .listRowBackground(Color.clear)
                            .contentShape(Rectangle())
                            .contextMenu {
                                Button("Edit") { editCard = card }
                                Button(role: .destructive) {
                                    FlashcardController(context: context).delete(card)
                                } label: { Label("Delete", systemImage: "trash") }
                            }
                            .swipeActions {
                                Button { editCard = card } label: { Label("Edit", systemImage: "pencil") }.tint(.blue)
                                Button(role: .destructive) {
                                    FlashcardController(context: context).delete(card)
                                } label: { Label("Delete", systemImage: "trash") }
                            }
                    }
                }
                .listStyle(.plain)
                .scrollContentBackground(.hidden)
            }
        }
    }

    // MARK: General list
    private var generalList: some View {
        Group {
            if cards.isEmpty {
                ContentUnavailableView("Nothing here", systemImage: "square", description: Text("Add notes, journal, or some cards."))
                    .padding()
            } else {
                List {
                    ForEach(cards) { card in
                        NavigationLink {
                            GeneralCardDetailView(card: card, accent: deck.color)
                        } label: {
                            GeneralCardRow(card: card)
                        }
                        .listRowBackground(Color.clear)
                        .contextMenu {
                            Button("Edit") { editCard = card }
                            Button(role: .destructive) {
                                FlashcardController(context: context).delete(card)
                            } label: { Label("Delete", systemImage: "trash") }
                        }
                        .swipeActions {
                            Button { editCard = card } label: { Label("Edit", systemImage: "pencil") }.tint(.blue)
                            Button(role: .destructive) {
                                FlashcardController(context: context).delete(card)
                            } label: { Label("Delete", systemImage: "trash") }
                        }
                    }
                }
                .listStyle(.plain)
                .scrollContentBackground(.hidden)
            }
        }
    }

    // MARK: Footer
    private var footer: some View {
        VStack {
            if deck.kind == .study, !cards.isEmpty {
                NavigationLink {
                    // study only
                    StudyView(flashcards: cards, accent: deck.color)
                } label: {
                    Text("Study")
                        .font(.headline)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 14)
                        .background(.ultraThinMaterial, in: Capsule())
                        .overlay(Capsule().stroke(deck.color.opacity(0.5)))
                }
                .padding()
            }
        }
    }
}

// MARK: Rows & Detail for both kinds

struct StudyCardRow: View {
    let card: Flashcard
    let accent: Color
    @State private var reveal = false

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack(alignment: .top) {
                Text(card.question ?? "—").font(.headline)
                Spacer()
                Button {
                    withAnimation(.easeInOut(duration: 0.2)) { reveal.toggle() }
                } label: {
                    Image(systemName: reveal ? "eye.slash" : "eye").foregroundStyle(.secondary)
                }
            }
            if reveal {
                Text(card.answer ?? "")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                    .transition(.opacity.combined(with: .move(edge: .top)))
            }
        }
        .padding(14)
        .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 14))
        .overlay(RoundedRectangle(cornerRadius: 14).stroke((Color(hex: card.colorHex ?? "") ?? accent).opacity(0.5)))
        .shadow(color: .black.opacity(0.05), radius: 8, x: 0, y: 6)
    }
}

struct GeneralCardRow: View {
    let card: Flashcard
    var body: some View {
        HStack(alignment: .top, spacing: 12) {
            Circle()
                .fill((Color(hex: card.colorHex ?? "") ?? .gray).opacity(0.9))
                .frame(width: 10, height: 10)
                .padding(.top, 6)

            VStack(alignment: .leading, spacing: 6) {
                Text(card.title ?? "Untitled").font(.headline)
                if let body = card.body, !body.isEmpty {
                    Text(body).font(.caption).foregroundStyle(.secondary).lineLimit(3)
                }
                if !card.assets.isEmpty {
                    HStack(spacing: 6) {
                        ForEach(card.assets.prefix(3)) { asset in
                            if let ui = UIImage(data: asset.data) {
                                Image(uiImage: ui).resizable().scaledToFill()
                                    .frame(width: 36, height: 36).clipShape(RoundedRectangle(cornerRadius: 6))
                                    .overlay(RoundedRectangle(cornerRadius: 6).stroke(.white.opacity(0.35)))
                            }
                        }
                        if card.assets.count > 3 {
                            Text("+\(card.assets.count - 3)")
                                .font(.caption2).padding(6)
                                .background(.ultraThinMaterial, in: Capsule())
                        }
                    }
                }
            }
            Spacer()
        }
        .padding(12)
        .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 14))
        .overlay(RoundedRectangle(cornerRadius: 14).stroke(.white.opacity(0.35)))
    }
}
