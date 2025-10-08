// Views/Study/StudyView.swift
import SwiftUI

struct StudyView: View {
    let flashcards: [Flashcard]
    var accent: Color = .black

    @Environment(\.dismiss) private var dismiss
    @State private var index = 0
    @State private var showAnswer = false

    var body: some View {
        NavigationStack {
            VStack(spacing: 20) {
                Text("Card \(flashcards.isEmpty ? 0 : index + 1) / \(flashcards.count)")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                    .padding(.top, 8)

                Spacer(minLength: 0)

                ZStack {
                    RoundedRectangle(cornerRadius: 24)
                        .fill(.ultraThinMaterial)
                        .overlay(RoundedRectangle(cornerRadius: 24).stroke(.white.opacity(0.4)))
                        .shadow(color: .black.opacity(0.08), radius: 16, x: 0, y: 10)

                    VStack(spacing: 14) {
                        if flashcards.isEmpty {
                            Text("No flashcards to study").font(.headline)
                        } else {
                            Text(
                                (showAnswer ? flashcards[index].answer : flashcards[index].question) ?? "—"
                            )
                                .font(.title2)
                                .multilineTextAlignment(.center)
                                .padding(.horizontal)
                                .transition(.opacity)
                        }
                    }
                    .padding()
                }
                .frame(maxWidth: .infinity, minHeight: 280, maxHeight: 320)
                .padding(.horizontal)
                .onTapGesture { withAnimation(.easeInOut(duration: 0.25)) { showAnswer.toggle() } }

                Spacer(minLength: 0)

                HStack {
                    Button {
                        guard index > 0 else { return }
                        withAnimation(.snappy) { index -= 1; showAnswer = false }
                    } label: { capsuleLabel("Prev", systemImage: "chevron.left") }
                    .disabled(index == 0 || flashcards.isEmpty)

                    Spacer()

                    Button {
                        guard index < flashcards.count - 1 else { return }
                        withAnimation(.snappy) { index += 1; showAnswer = false }
                    } label: { capsuleLabel("Next", systemImage: "chevron.right") }
                    .disabled(flashcards.isEmpty || index >= flashcards.count - 1)
                }
                .padding(.horizontal)

                Button { dismiss() } label: {
                    Text("Done")
                        .font(.headline)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 12)
                        .background(.ultraThinMaterial, in: Capsule())
                        .overlay(Capsule().stroke(accent.opacity(0.5)))
                }
                .padding()
            }
            .background(GlassBackground())
            .navigationTitle("Study Mode")
            .navigationBarTitleDisplayMode(.inline)
        }
    }

    @ViewBuilder
    private func capsuleLabel(_ title: String, systemImage: String) -> some View {
        Label(title, systemImage: systemImage)
            .font(.headline)
            .padding(.vertical, 10)
            .padding(.horizontal, 16)
            .background(.ultraThinMaterial, in: Capsule())
            .overlay(Capsule().stroke(accent.opacity(0.5)))
    }
}
