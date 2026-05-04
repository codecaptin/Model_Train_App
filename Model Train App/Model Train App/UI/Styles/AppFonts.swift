//
//  AppFonts.swift
//  Model Train App
//
//  Created by Aaron Thomas on 5/5/26.
//

// AppFonts.swift
import SwiftUI

enum AppFonts {
    static let largeTitle  = Font.largeTitle.weight(.bold)
    static let title       = Font.title2.weight(.semibold)
    static let headline    = Font.headline
    static let body        = Font.body
    static let subheadline = Font.subheadline
    static let caption     = Font.caption
    static let caption2    = Font.caption2
    static let mono        = Font.body.monospaced()
    static let monoCaption = Font.caption.monospaced()
}

extension View {
    func appFont(_ font: Font) -> some View {
        self.font(font)
    }
}
