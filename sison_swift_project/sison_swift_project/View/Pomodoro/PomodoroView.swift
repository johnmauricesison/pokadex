// Views/Extras/PomodoroView.swift
import SwiftUI
import Combine

struct PomodoroView: View {
    // MARK: - State
    @State private var totalSeconds: Int = 25 * 60
    @State private var remaining: Int = 25 * 60
    @State private var isRunning: Bool = false

    // simple presets
    private let presets: [(label: String, seconds: Int)] = [
        ("Focus 25", 25 * 60),
        ("Short 10", 10 * 60),
        ("Quick 5",   5 * 60)
    ]

    // 1s tick publisher
    private let ticker = Timer.publish(every: 1, on: .main, in: .common).autoconnect()

    var body: some View {
        NavigationStack {
            VStack(spacing: 24) {
                Spacer(minLength: 8)

                // Preset duration
                HStack(spacing: 8) {
                    ForEach(presets, id: \.label) { p in
                        Button {
                            guard !isRunning else { return } // don’t change while running
                            withAnimation(.snappy) {
                                totalSeconds = p.seconds
                                remaining = p.seconds
                            }
                            haptic(.light)
                        } label: {
                            Text(p.label)
                                .font(.footnote).bold()
                                .padding(.vertical, 8)
                                .padding(.horizontal, 12)
                                .background(.ultraThinMaterial, in: Capsule())
                                .overlay(Capsule().stroke(.white.opacity(0.35)))
                        }
                    }
                }
                .padding(.horizontal)

                // Clock + progress ring
                ZStack {
                    // subtle glass card
                    RoundedRectangle(cornerRadius: 28)
                        .fill(.ultraThinMaterial)
                        .overlay(RoundedRectangle(cornerRadius: 28).stroke(.white.opacity(0.45)))
                        .shadow(color: .black.opacity(0.08), radius: 18, x: 0, y: 10)

                    // ring + label
                    VStack(spacing: 16) {
                        ZStack {
                            Circle()
                                .stroke(lineWidth: 14)
                                .foregroundStyle(.white.opacity(0.22))

                            Circle()
                                .trim(from: 0, to: progress)
                                .stroke(style: StrokeStyle(lineWidth: 14, lineCap: .round))
                                .foregroundStyle(.primary.opacity(0.85))
                                .rotationEffect(.degrees(-90))
                                .animation(.linear(duration: 1.0), value: progress)

                            VStack(spacing: 6) {
                                Text(timeString(remaining))
                                    .font(.system(size: 44, weight: .bold, design: .rounded))
                                    .monospacedDigit()

                                Text(isRunning ? "Running…" : "Paused")
                                    .font(.footnote)
                                    .foregroundStyle(.secondary)
                            }
                        }
                        .frame(width: 240, height: 240)

                        // Controls
                        HStack(spacing: 12) {
                            Button {
                                if isRunning {
                                    pause()
                                } else {
                                    start()
                                }
                            } label: {
                                Label(isRunning ? "Pause" : "Start",
                                      systemImage: isRunning ? "pause.fill" : "play.fill")
                                    .font(.headline)
                                    .frame(maxWidth: .infinity)
                                    .padding(.vertical, 12)
                                    .background(.ultraThinMaterial, in: Capsule())
                                    .overlay(Capsule().stroke(.white.opacity(0.5)))
                            }

                            Button(role: .none) {
                                reset()
                            } label: {
                                Label("Reset", systemImage: "arrow.counterclockwise")
                                    .font(.headline)
                                    .frame(maxWidth: .infinity)
                                    .padding(.vertical, 12)
                                    .background(.ultraThinMaterial, in: Capsule())
                                    .overlay(Capsule().stroke(.white.opacity(0.5)))
                            }
                            .disabled(remaining == totalSeconds && !isRunning)
                            .opacity((remaining == totalSeconds && !isRunning) ? 0.6 : 1)
                        }
                        .padding(.horizontal)
                    }
                    .padding(20)
                }
                .padding(.horizontal)

                // Why it works
                GlassCard {
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Why Pomodoro Works")
                            .font(.headline)
                        Text("Short, focused sprints reduce mental fatigue and make starting easy. A visible countdown adds urgency, and the reset ritual helps your brain switch contexts cleanly.")
                            .font(.caption)
                            .foregroundStyle(.secondary)
                    }
                }
                .padding(.horizontal)

                Spacer()
            }
            .background(GlassBackground())
            .navigationTitle("Pomodoro")
            .onReceive(ticker) { _ in
                guard isRunning else { return }
                guard remaining > 0 else {
                    complete()
                    return
                }
                remaining -= 1
            }
        }
    }

    // MARK: - Computed

    private var progress: CGFloat {
        guard totalSeconds > 0 else { return 0 }
        return 1 - CGFloat(remaining) / CGFloat(totalSeconds)
    }

    // MARK: - Actions

    private func start() {
        if remaining == 0 { remaining = totalSeconds }
        isRunning = true
        haptic(.light)
    }

    private func pause() {
        isRunning = false
        haptic(.soft)
    }

    private func reset() {
        isRunning = false
        withAnimation(.snappy) {
            remaining = totalSeconds
        }
        haptic(.rigid)
    }

    private func complete() {
        isRunning = false
        haptic(.success)
    }

    // MARK: - Util

    private func timeString(_ seconds: Int) -> String {
        let m = seconds / 60, s = seconds % 60
        return String(format: "%02d:%02d", m, s)
    }

    private func haptic(_ style: HapticStyle) {
        switch style {
        case .light:
            UIImpactFeedbackGenerator(style: .light).impactOccurred()
        case .soft:
            UIImpactFeedbackGenerator(style: .soft).impactOccurred()
        case .rigid:
            UIImpactFeedbackGenerator(style: .rigid).impactOccurred()
        case .success:
            UINotificationFeedbackGenerator().notificationOccurred(.success)
        }
    }

    private enum HapticStyle { case light, soft, rigid, success }
}
