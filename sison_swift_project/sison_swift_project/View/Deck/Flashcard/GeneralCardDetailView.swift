//
//  GeneralCardDetailView.swift
//  sison_swift_project
//
//  Created by STUDENT on 9/18/25.
//

import SwiftUI

struct GeneralCardDetailView: View {
    let card: Flashcard
    var accent: Color = .black

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                HStack(spacing: 10) {
                    Circle().fill((Color(hex: card.colorHex ?? "") ?? accent).opacity(0.9))
                        .frame(width: 10, height: 10)
                    Text(card.title ?? "Untitled").font(.title2).bold()
                }

                if let body = card.body, !body.isEmpty {
                    Text(body).font(.body)
                }

                if !card.assets.isEmpty {
                    LazyVGrid(columns: [GridItem(.adaptive(minimum: 120), spacing: 12)], spacing: 12) {
                        ForEach(card.assets) { asset in
                            if let ui = UIImage(data: asset.data) {
                                Image(uiImage: ui)
                                    .resizable().scaledToFill()
                                    .frame(height: 140)
                                    .clipShape(RoundedRectangle(cornerRadius: 14))
                                    .overlay(RoundedRectangle(cornerRadius: 14).stroke(.white.opacity(0.35)))
                            }
                        }
                    }
                }
            }
            .padding()
        }
        .background(GlassBackground())
        .navigationTitle("Card")
        .navigationBarTitleDisplayMode(.inline)
    }
}
