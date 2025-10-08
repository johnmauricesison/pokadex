//
//  DeckInfo.swift
//  sison_swift_project
//
//  Created by STUDENT on 9/18/25.
//

import SwiftUI

struct DeckInfo: Identifiable, Hashable {
    let id = UUID()
    let title: String
    let description: String
    let color: Color
    let category: String
}
