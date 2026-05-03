// Color+Extensions.swift
// SwiftUI Color helpers — hex initialiser, asset shortcuts, and utilities.

import SwiftUI

extension Color {

    // MARK: - Hex Initialiser

    /// Creates a Color from a hex string, e.g. "#FF6B6B" or "FF6B6B".
    init(hex: String) {
        let hex = hex.trimmingCharacters(in: .init(charactersIn: "#"))
        let int = UInt64(hex, radix: 16) ?? 0
        let r   = Double((int >> 16) & 0xFF) / 255
        let g   = Double((int >> 8)  & 0xFF) / 255
        let b   = Double(int         & 0xFF) / 255
        self.init(red: r, green: g, blue: b)
    }

    /// Returns a hex string representation, e.g. "#FF6B6B".
    var hexString: String {
        let ui = UIColor(self)
        var r: CGFloat = 0, g: CGFloat = 0, b: CGFloat = 0, a: CGFloat = 0
        ui.getRed(&r, green: &g, blue: &b, alpha: &a)
        return String(format: "#%02X%02X%02X",
                      Int(r * 255), Int(g * 255), Int(b * 255))
    }

    // MARK: - Named Asset Shortcuts
    // These reference the color sets you created in Assets.xcassets (Phase 1).

    static let appAccent           = Color("AccentColor")
    static let appBackground       = Color("Background")
    static let appSecondaryBg      = Color("SecondaryBackground")
    static let appPrimaryText      = Color("PrimaryText")
    static let appSecondaryText    = Color("SecondaryText")
    static let appSeparator        = Color("Separator")
    static let appDestructive      = Color("Destructive")
    static let appSuccess          = Color("Success")

    // MARK: - Priority Colors

    static func priorityColor(for priority: Task.Priority) -> Color {
        switch priority {
        case .low:    return .appSecondaryText
        case .medium: return .orange
        case .high:   return .appDestructive
        }
    }
}
