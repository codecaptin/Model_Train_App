// MyAppApp.swift
// Entry point for the app. Configures the root scene and any app-level setup.

import SwiftUI

@main
struct MyAppApp: App {

    // MARK: - App Storage / State
    // Add @StateObject for any app-wide ObservableObjects here later,
    // e.g. a UserSettingsViewModel or AppCoordinator.

    init() {
        // Perform any one-time setup before the first scene appears.
        // Example: configure logging, analytics, or local DB schema.
    }

    var body: some Scene {
        WindowGroup {
            // Replace with your real root view once HomeView exists (Phase 5).
            ContentView()
        }
    }
}

// MARK: - Temporary Root View
// Delete this and replace with HomeView once Phase 5 is complete.
struct ContentView: View {
    var body: some View {
        VStack(spacing: 16) {
            Image(systemName: "checkmark.seal.fill")
                .font(.system(size: 64))
                .foregroundStyle(.tint)
            Text("MyApp")
                .font(.largeTitle)
                .fontWeight(.bold)
            Text("Phase 1 scaffold is running ✓")
                .foregroundStyle(.secondary)
        }
        .padding()
    }
}
