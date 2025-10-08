//
//  FlashcardAsset.swift
//  sison_swift_project
//
//  Created by STUDENT on 9/18/25.
//

// Models/FlashcardAsset.swift
import SwiftData
import Foundation

@Model
final class FlashcardAsset {
    var data: Data
    var filename: String
    var mime: String
    var createdAt: Date

    init(data: Data, filename: String, mime: String) {
        self.data = data
        self.filename = filename
        self.mime = mime
        self.createdAt = Date()
    }
}
