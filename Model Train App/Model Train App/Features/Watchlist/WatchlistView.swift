// WatchlistView.swift
// Displays the user's saved trains using SwiftData.
// Trains are added from TrainDetailView and persist between launches.

import SwiftUI
import SwiftData

// MARK: - WatchlistView

struct WatchlistView: View {
    @Query(sort: \WatchlistItem.addedAt, order: .reverse)
    private var watchlist: [WatchlistItem]

    @Environment(\.modelContext) private var context

    private let accent = Color("AccentColor")
    private let cardBg = Color("CardBgColor")
    private let pageBg = Color("PageBgColor")

    var body: some View {
        ZStack {
            pageBg.ignoresSafeArea()

            if watchlist.isEmpty {
                emptyState
            } else {
                scrollContent
            }
        }
        .preferredColorScheme(.dark)
        .navigationTitle("")
        .toolbar {
            ToolbarItem(placement: .principal) {
                Text("Watchlist")
                    .font(AppFonts.headline)
                    .foregroundStyle(.white)
            }
            if !watchlist.isEmpty {
                ToolbarItem(placement: .navigationBarTrailing) {
                    EditButton()
                        .foregroundStyle(accent)
                }
            }
        }
    }

    // MARK: - Scroll Content

    private var scrollContent: some View {
        ScrollView(showsIndicators: false) {
            VStack(alignment: .leading, spacing: 0) {
                // Summary header
                summaryHeader
                    .padding(.horizontal, Spacing.md)
                    .padding(.top, Spacing.lg)
                    .padding(.bottom, Spacing.md)

                // Watchlist rows
                VStack(spacing: Spacing.xs) {
                    ForEach(watchlist) { item in
                        WatchlistRow(item: item,
                                     Accent: accent,
                                     cardBg: cardBg)
                            .padding(.horizontal, Spacing.md)
                            .swipeActions(edge: .trailing, allowsFullSwipe: true) {
                                Button(role: .destructive) {
                                    remove(item)
                                } label: {
                                    Label("Remove", systemImage: "trash")
                                }
                            }
                    }
                }
                .padding(.bottom, Spacing.xxxl)
            }
        }
    }

    // MARK: - Summary Header

    private var summaryHeader: some View {
        HStack(spacing: Spacing.sm) {
            SummaryCard(
                title: "Watching",
                value: "\(watchlist.count)",
                icon: "heart.fill",
                Accent: accent,
                cardBg: cardBg
            )
            SummaryCard(
                title: "Total Value",
                value: totalValue,
                icon: "dollarsign.circle.fill",
                Accent: accent,
                cardBg: cardBg
            )
            SummaryCard(
                title: "Trending",
                value: "\(watchlist.filter(\.isTrending).count)",
                icon: "chart.line.uptrend.xyaxis",
                Accent: accent,
                cardBg: cardBg
            )
        }
    }

    // MARK: - Empty State

    private var emptyState: some View {
        VStack(spacing: Spacing.lg) {
            Image(systemName: "heart.slash")
                .font(.system(size: 56, weight: .thin))
                .foregroundStyle(.white.opacity(0.2))

            VStack(spacing: Spacing.xxs) {
                Text("No Trains Saved")
                    .font(AppFonts.title)
                    .foregroundStyle(.white)
                Text("Tap the heart on any train\nto add it to your watchlist.")
                    .font(AppFonts.subheadline)
                    .foregroundStyle(.white.opacity(0.4))
                    .multilineTextAlignment(.center)
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }

    // MARK: - Helpers

    private var totalValue: String {
        let total = watchlist.reduce(0) { $0 + $1.resellPrice }
        let formatter = NumberFormatter()
        formatter.numberStyle = .currency
        formatter.currencyCode = "USD"
        formatter.maximumFractionDigits = 0
        return formatter.string(from: NSNumber(value: total)) ?? "$\(Int(total))"
    }

    private func remove(_ item: WatchlistItem) {
        context.delete(item)
        Haptics.medium()
        try? context.save()
    }
}

// MARK: - Watchlist Row

private struct WatchlistRow: View {
    let item: WatchlistItem
    let Accent: Color
    let cardBg: Color

    var body: some View {
        HStack(spacing: Spacing.sm) {
            // Price circle
            ZStack {
                Circle()
                    .fill(Accent.opacity(0.15))
                    .frame(width: 52, height: 52)
                Text(item.resellFormatted)
                    .font(.system(size: 11, weight: .heavy))
                    .foregroundStyle(Accent)
                    .multilineTextAlignment(.center)
            }

            VStack(alignment: .leading, spacing: 2) {
                Text(item.trainName)
                    .font(AppFonts.body)
                    .fontWeight(.semibold)
                    .foregroundStyle(.white)
                    .lineLimit(1)
                Text("\(item.brand) · \(item.colorway)")
                    .font(AppFonts.caption)
                    .foregroundStyle(.white.opacity(0.45))
                Text("Added \(item.addedAt.relativeLabel)")
                    .font(AppFonts.caption2)
                    .foregroundStyle(.white.opacity(0.25))
            }

            Spacer()

            VStack(alignment: .trailing, spacing: 2) {
                Text(item.condition)
                    .font(AppFonts.caption)
                    .fontWeight(.semibold)
                    .foregroundStyle(.white)
                Text(item.priceChangeFormatted)
                    .font(AppFonts.caption)
                    .fontWeight(.medium)
                    .foregroundStyle(
                        item.priceChange >= 0
                        ? Color(hex: "#3ECF8E")
                        : Color(hex: "#FF6B6B")
                    )
                if item.isTrending {
                    Image(systemName: "flame.fill")
                        .font(.system(size: 10))
                        .foregroundStyle(Color(hex: "#FF6B6B"))
                }
            }
        }
        .padding(Spacing.sm)
        .background(cardBg)
        .clipShape(RoundedRectangle(cornerRadius: Radius.md, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: Radius.md, style: .continuous)
                .strokeBorder(Color.white.opacity(0.06), lineWidth: 1)
        )
    }
}

// MARK: - Summary Card

private struct SummaryCard: View {
    let title: String
    let value: String
    let icon: String
    let Accent: Color
    let cardBg: Color

    var body: some View {
        VStack(spacing: Spacing.xxs) {
            Image(systemName: icon)
                .font(.system(size: 16))
                .foregroundStyle(Accent)
            Text(value)
                .font(.system(size: 15, weight: .bold))
                .foregroundStyle(.white)
            Text(title)
                .font(AppFonts.caption2)
                .foregroundStyle(.white.opacity(0.4))
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, Spacing.md)
        .background(cardBg)
        .clipShape(RoundedRectangle(cornerRadius: Radius.md, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: Radius.md, style: .continuous)
                .strokeBorder(Color.white.opacity(0.07), lineWidth: 1)
        )
    }
}

// MARK: - Preview

#Preview {
    NavigationStack {
        WatchlistView()
            .modelContainer(for: WatchlistItem.self, inMemory: true)
    }
}
