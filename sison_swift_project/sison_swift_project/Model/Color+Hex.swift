// Models/Color+Hex.swift
import SwiftUI

extension Color {
    init?(hex: String) {
        var s = hex.trimmingCharacters(in: .whitespacesAndNewlines).uppercased()
        if s.hasPrefix("#") { s.removeFirst() }
        guard s.count == 6 || s.count == 8 else { return nil }

        var rgba: UInt64 = 0
        guard Scanner(string: s).scanHexInt64(&rgba) else { return nil }

        let r, g, b, a: Double
        if s.count == 8 {
            r = Double((rgba & 0xFF00_0000) >> 24) / 255
            g = Double((rgba & 0x00FF_0000) >> 16) / 255
            b = Double((rgba & 0x0000_FF00) >> 8)  / 255
            a = Double( rgba & 0x0000_00FF)        / 255
        } else {
            r = Double((rgba & 0xFF0000) >> 16) / 255
            g = Double((rgba & 0x00FF00) >> 8)  / 255
            b = Double( rgba & 0x0000FF)        / 255
            a = 1
        }
        self = .init(red: r, green: g, blue: b, opacity: a)
    }
}
