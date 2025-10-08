// Views/Decks/AddGeneralCardSheet.swift
import SwiftUI
import SwiftData
import PhotosUI
import UniformTypeIdentifiers

struct AddGeneralCardSheet: View {
    @Environment(\.dismiss) private var dismiss
    @Environment(\.modelContext) private var context
    let deck: Deck

    @State private var title = ""
    @State private var bodyText = ""
    @State private var colorHex: String? = nil
    @State private var picks: [PhotosPickerItem] = []
    @State private var assets: [FlashcardAsset] = []

    private let swatches: [String] = [
        "#6E56CF","#0EA5E9","#F59E0B",
        "#10B981","#EF4444","#EC4899","#8B5CF6"
    ]

    var body: some View {
        NavigationStack {
            Form {
                Section("Card") {
                    TextField("Title", text: $title)
                    TextField("Body", text: $bodyText, axis: .vertical).lineLimit(4...10)
                }

                Section("Color (optional)") {
                    ColorSwatches(
                        selection: Binding(
                            get: { colorHex ?? "" },
                            set: { colorHex = $0.isEmpty ? nil : $0 }
                        ),
                        swatches: swatches
                    )
                }

                Section("Images") {
                    PhotosPicker(selection: $picks, maxSelectionCount: 6, matching: .images) {
                        Label("Add Images", systemImage: "photo.on.rectangle.angled")
                    }
                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack(spacing: 10) {
                            ForEach(assets.indices, id: \.self) { i in
                                if let ui = UIImage(data: assets[i].data) {
                                    Image(uiImage: ui)
                                        .resizable()
                                        .scaledToFill()
                                        .frame(width: 72, height: 72)
                                        .clipShape(RoundedRectangle(cornerRadius: 10))
                                        .overlay(RoundedRectangle(cornerRadius: 10).stroke(.white.opacity(0.35)))
                                }
                            }
                        }
                        .padding(.vertical, 6)
                    }
                }
            }
            .onChange(of: picks) {
                Task { await loadPicked() }
            }
            .scrollContentBackground(.hidden)
            .background(GlassBackground())
            .navigationTitle("Add Card")
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") { dismiss() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") {
                        guard !title.trimmingCharacters(in: .whitespaces).isEmpty
                           || !bodyText.trimmingCharacters(in: .whitespaces).isEmpty else { return }
                        FlashcardController(context: context)
                            .addGeneral(to: deck,
                                        title: title,
                                        body: bodyText,      // <- use bodyText
                                        colorHex: colorHex,
                                        assets: assets)
                        dismiss()
                    }
                }
            }
        }
    }

    // MARK: - Helpers

    private func loadPicked() async {
        var newAssets: [FlashcardAsset] = []
        for item in picks {
            if let asset = await makeAsset(from: item) {
                newAssets.append(asset)
            }
        }
        assets = newAssets
    }

    private func makeAsset(from item: PhotosPickerItem) async -> FlashcardAsset? {
        guard let data = try? await item.loadTransferable(type: Data.self) else { return nil }
        let utType = item.supportedContentTypes.first
        let ext  = utType?.preferredFilenameExtension ?? "jpg"
        let mime = utType?.preferredMIMEType ?? "image/jpeg"
        let name = "image-\(UUID().uuidString).\(ext)"
        return FlashcardAsset(data: data, filename: name, mime: mime)
    }
}
