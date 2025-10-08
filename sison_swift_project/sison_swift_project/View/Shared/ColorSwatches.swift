//
//  ColorSwatches.swift
//  sison_swift_project
//
//  Created by STUDENT on 9/18/25.
//


import SwiftUI


struct ColorSwatches: View {
    @Binding var selection: String
    let swatches: [String]
    var showsClear: Bool = true

    var body: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 12) {
                if showsClear {
                    Button {
                        selection = ""
                    } label: {
                        HStack(spacing: 6) {
                            Image(systemName: selection.isEmpty ? "checkmark.circle.fill" : "circle")
                                .font(.caption)
                            Text("Clear")
                                .font(.caption)
                        }
                        .padding(.vertical, 6)
                        .padding(.horizontal, 10)
                        .background(.ultraThinMaterial, in: Capsule())
                        .overlay(Capsule().stroke(.white.opacity(0.35)))
                    }
                }

                ForEach(swatches, id: \.self) { hex in
                    let c = Color(hex: hex) ?? .gray
                    ZStack {
                        Circle()
                            .fill(c)
                            .frame(width: 32, height: 32)
                            .overlay(Circle().stroke(.white.opacity(0.6), lineWidth: 1))
                            .shadow(color: .black.opacity(0.08), radius: 3, x: 0, y: 2)
                        if selection == hex {
                            Image(systemName: "checkmark")
                                .font(.caption2)
                                .foregroundStyle(.white)
                        }
                    }
                    .onTapGesture { selection = hex }
                    .accessibilityLabel(Text(hex))
                }
            }
            .padding(.vertical, 6)
        }
    }
}
