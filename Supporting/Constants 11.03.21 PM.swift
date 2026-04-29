// Constants.swift
// Single source of truth for app-wide constants.
// Add to this file as your app grows — never hard-code magic values in Views or ViewModels.

import Foundation

// MARK: - App Info
enum AppInfo {
    static let name        = "MyApp"
    static let version     = Bundle.main.infoDictionary?["CFBundleShortVersionString"] as? String ?? "1.0"
    static let buildNumber = Bundle.main.infoDictionary?["CFBundleVersion"] as? String ?? "1"
}

// MARK: - UserDefaults Keys
// Use these keys with @AppStorage or UserDefaults directly.
// Keeps keys centralised so typos are caught at compile time.
enum DefaultsKey {
    static let hasCompletedOnboarding = "hasCompletedOnboarding"
    static let lastOpenedDate         = "lastOpenedDate"
    // Add more as needed, e.g.:
    // static let selectedTheme        = "selectedTheme"
    // static let dailyReminderEnabled = "dailyReminderEnabled"
}

// MARK: - Layout
enum Layout {
    static let horizontalPadding: CGFloat = 16
    static let verticalPadding: CGFloat   = 12
    static let cornerRadius: CGFloat      = 12
    static let cardSpacing: CGFloat       = 8
    static let iconSize: CGFloat          = 24
}

// MARK: - Animation
enum Animation {
    static let defaultDuration: Double = 0.3
    static let springResponse: Double  = 0.4
    static let springDamping: Double   = 0.75
}

// MARK: - Persistence (Local)
enum Persistence {
    // SwiftData / CoreData model container name
    static let containerName = "MyAppModel"

    // UserDefaults suite name — use nil for standard suite
    static let defaultsSuite: String? = nil
}

// MARK: - Feature Flags
// Toggle features during development without changing business logic.
enum FeatureFlag {
    static let enableDebugMenu = false
    // static let enableNewHomeLayout = false
}
