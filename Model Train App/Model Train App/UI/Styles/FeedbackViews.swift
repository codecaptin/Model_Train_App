//
//  EmptyStateView.swift
//  Model Train App
//
//  Created by Aaron Thomas on 5/5/26.
//
// FeedbackViews.swift
import SwiftUI

// MARK: - Empty State View

struct EmptyStateView: View {
    let icon: String
    let title: String
    let message: String
    var actionTitle: String? = nil
    var action: (() -> Void)? = nil

    var body: some View {
        VStack(spacing: Spacing.lg) {
            Image(systemName: icon)
                .font(.system(size: 56, weight: .thin))
                .foregroundStyle(.secondary)
                .symbolEffect(.pulse, options: .repeating)

            VStack(spacing: Spacing.xxs) {
                Text(title)
                    .font(AppFonts.title)
                    .multilineTextAlignment(.center)

                Text(message)
                    .font(AppFonts.subheadline)
                    .foregroundStyle(.secondary)
                    .multilineTextAlignment(.center)
            }

            if let actionTitle, let action {
                Button(actionTitle, action: action)
                    .buttonStyle(.borderedProminent)
            }
        }
        .padding(Spacing.xl)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
}

// MARK: - Loading View

struct LoadingView: View {
    var message: String = "Loading…"

    var body: some View {
        VStack(spacing: Spacing.md) {
            ProgressView()
                .controlSize(.large)
            Text(message)
                .font(AppFonts.subheadline)
                .foregroundStyle(.secondary)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
}

// MARK: - Error View

struct ErrorView: View {
    let message: String
    var retryTitle: String = "Try Again"
    var onRetry: (() -> Void)? = nil

    var body: some View {
        VStack(spacing: Spacing.lg) {
            Image(systemName: "exclamationmark.triangle")
                .font(.system(size: 48, weight: .thin))
                .foregroundStyle(.red)

            VStack(spacing: Spacing.xxs) {
                Text("Something went wrong")
                    .font(AppFonts.headline)
                Text(message)
                    .font(AppFonts.subheadline)
                    .foregroundStyle(.secondary)
                    .multilineTextAlignment(.center)
            }

            if let onRetry {
                Button(retryTitle, action: onRetry)
                    .buttonStyle(.borderedProminent)
            }
        }
        .padding(Spacing.xl)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
}

// MARK: - Previews

#Preview("Empty State") {
    EmptyStateView(
        icon: "tray",
        title: "No Items Yet",
        message: "Tap the button below to add your first item.",
        actionTitle: "Add Item"
    ) { }
}

#Preview("Loading") {
    LoadingView(message: "Loading…")
}

#Preview("Error") {
    ErrorView(message: "Something went wrong.") { }
}
