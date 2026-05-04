// TrainLandingView.swift
// Post-login home/landing screen for the Train app.
// Dark premium aesthetic with search, brand filters,
// featured card tiles, and a full Train list.

import Foundation
import SwiftUI

// MARK: - TrainLandingView

struct TrainLandingView: View {
    @State private var viewModel = TrainLandingViewModel()

    // Color palette — using Color(hex:) from Color+Extensions.swift (Phase 2)
    private let accent = Color(hex: "#6C63FF")
    private let cardBg = Color(hex: "#1A1A2E")
    private let pageBg = Color(hex: "#0D0D1A")

    var body: some View {
        ZStack(alignment: .bottom) {
            pageBg.ignoresSafeArea()

            ScrollView(showsIndicators: false) {
                VStack(alignment: .leading, spacing: 0) {
                    headerSection
                    searchBar
                    brandFilterBar
                    contentArea
                }
                .padding(.bottom, 100)
            }

            tabBar
        }
        .preferredColorScheme(.dark)
    }

    // MARK: - Header

    private var headerSection: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(viewModel.greetingText.uppercased())
                .font(.system(size: 11, weight: .medium))
                .tracking(1.5)
                .foregroundStyle(Color.white.opacity(0.4))

            HStack(alignment: .bottom) {
                (Text("Find your ")
                    .foregroundStyle(.white)
                + Text("next Train")
                    .foregroundStyle(accent))
                    .font(.system(size: 26, weight: .bold))

                Spacer()

                // Notification bell with accent dot badge
                ZStack(alignment: .topTrailing) {
                    Image(systemName: "bell")
                        .font(.system(size: 20))
                        .foregroundStyle(.white.opacity(0.7))
                    Circle()
                        .fill(accent)
                        .frame(width: 8, height: 8)
                        .offset(x: 2, y: -2)
                }
            }
        }
        .padding(.horizontal, Spacing.md)
        .padding(.top, Spacing.lg)
    }

    // MARK: - Search Bar

    private var searchBar: some View {
        HStack(spacing: Spacing.sm) {
            Image(systemName: "magnifyingglass")
                .foregroundStyle(.white.opacity(0.4))
                .font(.system(size: 15))

            TextField("", text: $viewModel.searchQuery,
                      prompt: Text("Search Trains, brands, colorways…")
                          .foregroundStyle(.white.opacity(0.25)))
                .foregroundStyle(.white)
                .font(.system(size: 15))
                .autocorrectionDisabled()
                .textInputAutocapitalization(.never)

            if viewModel.searchQuery.isNotBlank {
                Button {
                    viewModel.searchQuery = ""
                    Haptics.light()
                } label: {
                    Image(systemName: "xmark.circle.fill")
                        .foregroundStyle(.white.opacity(0.4))
                }
            }
        }
        .padding(.horizontal, Spacing.md)
        .padding(.vertical, 13)
        .background(cardBg)
        .clipShape(RoundedRectangle(cornerRadius: Radius.lg, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: Radius.lg, style: .continuous)
                .strokeBorder(Color.white.opacity(0.08), lineWidth: 1)
        )
        .padding(.horizontal, Spacing.md)
        .padding(.top, Spacing.sm)
    }

    // MARK: - Brand Filter Bar

    private var brandFilterBar: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: Spacing.xs) {
                ForEach(TrainBrand.allCases) { brand in
                    Button {
                        viewModel.selectBrand(brand)
                    } label: {
                        Text(brand.rawValue)
                            .font(.system(size: 12, weight: .medium))
                            .foregroundStyle(
                                viewModel.selectedBrand == brand
                                ? .white
                                : .white.opacity(0.5)
                            )
                            .padding(.horizontal, Spacing.md)
                            .padding(.vertical, Spacing.xs)
                            .background(
                                viewModel.selectedBrand == brand
                                ? accent
                                : cardBg
                            )
                            .clipShape(Capsule())
                            .overlay(
                                Capsule().strokeBorder(
                                    Color.white.opacity(0.08),
                                    lineWidth: 1
                                )
                            )
                            .animation(.easeInOut(duration: 0.2),
                                       value: viewModel.selectedBrand)
                    }
                    .buttonStyle(.plain)
                }
            }
            .padding(.horizontal, Spacing.md)
        }
        .padding(.top, Spacing.md)
    }

    // MARK: - Content Area

    @ViewBuilder
    private var contentArea: some View {
        if viewModel.searchQuery.isNotBlank {
            // Search results mode
            VStack(alignment: .leading, spacing: Spacing.xs) {
                Text("\(viewModel.filteredTrains.count) results")
                    .font(AppFonts.caption)
                    .foregroundStyle(.white.opacity(0.4))
                    .padding(.horizontal, Spacing.md)
                    .padding(.top, Spacing.lg)

                if viewModel.filteredTrains.isEmpty {
                    EmptyStateView(
                        icon: "magnifyingglass",
                        title: "No Trains found",
                        message: "Try a different name, brand, or colorway."
                    )
                    .colorScheme(.dark)
                } else {
                    ForEach(viewModel.filteredTrains) { Train in
                        TrainListRow(Train: Train,
                                       accent: accent,
                                       cardBg: cardBg)
                            .padding(.horizontal, Spacing.md)
                    }
                }
            }
        } else {
            // Normal browse mode
            VStack(alignment: .leading, spacing: 0) {
                sectionHeader(title: "Featured")

                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: Spacing.sm) {
                        ForEach(Array(viewModel.trendingItems.prefix(5))) { Train in
                            TrainCardTile(Train: Train,
                                            accent: accent,
                                            cardBg: cardBg)
                        }
                    }
                    .padding(.horizontal, Spacing.md)
                }
                .padding(.top, Spacing.xs)

                sectionHeader(title: "All Trains")
                    .padding(.top, Spacing.lg)

                VStack(spacing: Spacing.xs) {
                    ForEach(viewModel.filteredTrains) { Train in
                        TrainListRow(Train: Train,
                                       accent: accent,
                                       cardBg: cardBg)
                            .padding(.horizontal, Spacing.md)
                    }
                }
                .padding(.top, Spacing.xxs)
            }
            .padding(.top, Spacing.lg)
        }
    }
    // MARK: - Section Header

    private func sectionHeader(title: String) -> some View {
        HStack {
            Text(title)
                .font(AppFonts.headline)
                .foregroundStyle(.white)
            Spacer()
            Button("See all") { }
                .font(AppFonts.caption)
                .foregroundStyle(accent)
        }
        .padding(.horizontal, Spacing.md)
        .padding(.bottom, Spacing.xs)
    }

    // MARK: - Tab Bar

    private var tabBar: some View {
        HStack(spacing: 0) {
            TrainTabBarItem(icon: "house.fill",
                              label: "Home",
                              isActive: true,
                              accent: accent)
            TrainTabBarItem(icon: "magnifyingglass",
                              label: "Search",
                              isActive: false,
                              accent: accent)
            TrainTabBarItem(icon: "heart",
                              label: "Watchlist",
                              isActive: false,
                              accent: accent)
            TrainTabBarItem(icon: "person",
                              label: "Profile",
                              isActive: false,
                              accent: accent)
        }
        .padding(.horizontal, Spacing.md)
        .padding(.vertical, Spacing.sm)
        .background(Color(hex: "#0D0D1A").opacity(0.97))
        .overlay(alignment: .top) {
            Rectangle()
                .fill(Color.white.opacity(0.07))
                .frame(height: 0.5)
        }
    }
}

// MARK: - Train Card Tile

private struct TrainCardTile: View {
    let Train: TrainItem
    let accent: Color
    let cardBg: Color

    var body: some View {
        VStack(alignment: .leading, spacing: Spacing.xxs) {
            Text("\(Train.brand.rawValue) · \(Train.year)")
                .font(AppFonts.caption2)
                .foregroundStyle(.white.opacity(0.4))

            Text(Train.name)
                .font(.system(size: 13, weight: .bold))
                .foregroundStyle(.white)
                .lineLimit(2)

            Text(Train.colorway)
                .font(AppFonts.caption2)
                .foregroundStyle(accent)

            // Progress bar
            GeometryReader { geo in
                ZStack(alignment: .leading) {
                    Capsule()
                        .fill(Color.white.opacity(0.08))
                        .frame(height: 3)
                    Capsule()
                        .fill(accent)
                        .frame(width: geo.size.width * Train.valueRatio,
                               height: 3)
                }
            }
            .frame(height: 3)
            .padding(.vertical, Spacing.xxs)

            Text(Train.resellFormatted)
                .font(.system(size: 20, weight: .heavy))
                .foregroundStyle(.white)
        }
        .padding(Spacing.md)
        .frame(width: 148)
        .background(cardBg)
        .clipShape(RoundedRectangle(cornerRadius: Radius.lg, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: Radius.lg, style: .continuous)
                .strokeBorder(Color.white.opacity(0.07), lineWidth: 1)
        )
    }
}

// MARK: - Train List Row

private struct TrainListRow: View {
    let Train: TrainItem
    let accent: Color
    let cardBg: Color

    var body: some View {
        HStack(spacing: Spacing.sm) {
            // Price circle
            ZStack {
                Circle()
                    .fill(accent.opacity(0.15))
                    .frame(width: 52, height: 52)
                Text(Train.resellFormatted)
                    .font(.system(size: 11, weight: .heavy))
                    .foregroundStyle(accent)
                    .multilineTextAlignment(.center)
            }

            VStack(alignment: .leading, spacing: 2) {
                Text(Train.name)
                    .font(AppFonts.body)
                    .fontWeight(.semibold)
                    .foregroundStyle(.white)
                    .lineLimit(1)
                Text("\(Train.brand.rawValue) · \(Train.colorway)")
                    .font(AppFonts.caption)
                    .foregroundStyle(.white.opacity(0.45))
            }

            Spacer()

            VStack(alignment: .trailing, spacing: 2) {
                Text(Train.condition)
                    .font(AppFonts.caption)
                    .fontWeight(.semibold)
                    .foregroundStyle(.white)
                Text(Train.priceChangeFormatted)
                    .font(AppFonts.caption)
                    .fontWeight(.medium)
                    .foregroundStyle(
                        Train.priceChange >= 0
                        ? Color(hex: "#3ECF8E")
                        : Color(hex: "#FF6B6B")
                    )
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

// MARK: - Train Tab Bar Item

private struct TrainTabBarItem: View {
    let icon: String
    let label: String
    let isActive: Bool
    let accent: Color

    var body: some View {
        VStack(spacing: 4) {
            Image(systemName: icon)
                .font(.system(size: 20))
                .foregroundStyle(isActive ? accent : .white.opacity(0.3))
            Text(label)
                .font(AppFonts.caption2)
                .fontWeight(.medium)
                .foregroundStyle(isActive ? accent : .white.opacity(0.3))
        }
        .frame(maxWidth: .infinity)
    }
}

// MARK: - Preview

#Preview {
    TrainLandingView()
}
