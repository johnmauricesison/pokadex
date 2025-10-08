// Views/Home/HomeView.swift
import SwiftUI
import SwiftData

struct HomeView: View {
    @Query(sort: \Deck.title, order: .forward, animation: .snappy) private var decks: [Deck]

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 20) {
                    GreetingCard()
                    GoalCard(completed: 15, total: 20)

                    HStack { Text("Recent Decks").font(.headline); Spacer() }.padding(.horizontal, 6)

                    VStack(spacing: 12) {
                        ForEach(decks.prefix(3)) { deck in
                            NavigationLink { DeckDetailView(deck: deck) } label: {
                                DeckRowGlass(deck: deck)
                            }.buttonStyle(.plain)
                        }
                    }
                }
                .padding()
            }
            .background(GlassBackground())
            .navigationTitle("Home")
        }
    }
}

private struct GreetingCard: View {
    var body: some View {
        GlassCard {
            HStack(spacing: 16) {
                VStack(alignment: .leading, spacing: 4) {
                    Text("Good Morning,").font(.subheadline).foregroundStyle(.secondary)
                    Text("John Maurice").font(.title).fontWeight(.semibold)
                }
                Spacer()
                Image("sisonprofile")
                    .resizable().scaledToFill()
                    .frame(width: 44, height: 44)
                    .clipShape(RoundedRectangle(cornerRadius: 12))
                    .overlay(RoundedRectangle(cornerRadius: 12).strokeBorder(.white.opacity(0.6)))
            }
        }
    }
}

private struct GoalCard: View {
    let completed: Double; let total: Double
    var body: some View {
        GlassCard {
            VStack(alignment: .leading, spacing: 12) {
                HStack {
                    Text("Daily Goal").font(.headline); Spacer()
                    Text("\(Int(completed))/\(Int(total)) cards").font(.subheadline).foregroundStyle(.green)
                }
                ProgressView(value: completed, total: total)
                Text("\(Int(total - completed)) more cards to reach your goal")
                    .font(.caption).foregroundStyle(.secondary)
            }
        }
    }
}
