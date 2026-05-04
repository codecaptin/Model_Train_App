//
//  Utilities.swift
//  Model Train App
//
//  Created by Aaron Thomas on 5/4/26.
//

import SwiftUI
import OSLog

// MARK: - Haptics

enum Haptics {
    static func light() {
        UIImpactFeedbackGenerator(style: .light).impactOccurred()
    }

    static func medium() {
        UIImpactFeedbackGenerator(style: .medium).impactOccurred()
    }

    static func success() {
        UINotificationFeedbackGenerator().notificationOccurred(.success)
    }

    static func error() {
        UINotificationFeedbackGenerator().notificationOccurred(.error)
    }
}

// MARK: - Formatters

enum Formatters {
    static let relative: RelativeDateTimeFormatter = {
        let f = RelativeDateTimeFormatter()
        f.unitsStyle = .full
        return f
    }()

    static let iso8601: ISO8601DateFormatter = {
        let f = ISO8601DateFormatter()
        f.formatOptions = [.withInternetDateTime, .withFractionalSeconds]
        return f
    }()
}

// MARK: - App Logger

enum AppLogger {
    private static let subsystem = Bundle.main.bundleIdentifier ?? "com.myapp"

    static let ui          = Logger(subsystem: subsystem, category: "UI")
    static let data        = Logger(subsystem: subsystem, category: "Data")
    static let persistence = Logger(subsystem: subsystem, category: "Persistence")
}
