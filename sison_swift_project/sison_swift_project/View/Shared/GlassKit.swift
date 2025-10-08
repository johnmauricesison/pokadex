// Views/Shared/GlassKit.swift
import SwiftUI

struct GlassBackground: View {
    var body: some View {
        ZStack {
            LinearGradient(
                colors: [Color.white.opacity(0.97), Color(.systemGray6).opacity(0.94)],
                startPoint: .topLeading, endPoint: .bottomTrailing
            ).ignoresSafeArea()
            RadialGradient(
                colors: [Color.white.opacity(0.4), .clear],
                center: .topLeading, startRadius: 8, endRadius: 420
            ).ignoresSafeArea()
            Color.black.opacity(0.02).blendMode(.overlay) // subtle noise
        }
    }
}

struct GlassCard<Content: View>: View {
    @ViewBuilder var content: Content
    var body: some View {
        VStack(alignment: .leading, spacing: 12) { content }
            .padding(16)
            .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 20))
            .overlay(RoundedRectangle(cornerRadius: 20).stroke(.white.opacity(0.4)))
            .shadow(color: .black.opacity(0.06), radius: 14, x: 0, y: 10)
    }
}
