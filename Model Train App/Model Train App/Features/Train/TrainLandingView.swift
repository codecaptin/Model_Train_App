// trainLandingView.swift
// Post-login home/landing screen for the train app.
// Dark premium aesthetic with search, brand filters,
// featured card tiles, and a full train list.
// Navigation to trainDetailView is fully wired up.

import Observation
import Foundation
import SwiftUI

// MARK: - trainLandingView

struct TrainLandingView: View {
    @State private var viewModel = TrainLandingViewModel()
    
    // Color palette — using Color(hex:) from Color+Extensions.swift (Phase 2)
    private let accent = Color("AccentColor")
    private let cardBg = Color("CardBgColor")
    private let pageBg = Color("PageBgColor")

    var body: some View {
        NavigationStack {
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
                + Text("next train")
                    .foregroundStyle(accent))
                    .font(.system(size: 26, weight: .bold))

                Spacer()

                // Notification bell with Accent dot badge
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
                      prompt: Text("Search trains, brands, colorways…")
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
                Text("\($viewModel.filteredTrains.count) results")
                    .font(AppFonts.caption)
                    .foregroundStyle(.white.opacity(0.4))
                    .padding(.horizontal, Spacing.md)
                    .padding(.top, Spacing.lg)

                if viewModel.filteredTrains.isEmpty {
                    EmptyStateView(
                        icon: "magnifyingglass",
                        title: "No trains found",
                        message: "Try a different name, brand, or colorway."
                    )
                    .colorScheme(.dark)
                } else {
                    ForEach(viewModel.filteredTrains) { train in
                        NavigationLink(destination: trainDetailView(train: train)) {
                            trainListRow(train: train,
                                           Accent: accent,
                                           cardBg: cardBg)
                                .padding(.horizontal, Spacing.md)
                        }
                        .buttonStyle(.plain)
                    }
                }
            }
        } else {
            // Normal browse mode
            VStack(alignment: .leading, spacing: 0) {
                sectionHeader(title: "Featured")

                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: Spacing.sm) {
                        ForEach(Array(viewModel.trendingItems.prefix(5))) { train in
                            NavigationLink(destination: trainDetailView(train: train)) {
                                trainCardTile(train: train,
                                                Accent: accent,
                                                cardBg: cardBg)
                            }
                            .buttonStyle(.plain)
                        }
                    }
                    .padding(.horizontal, Spacing.md)
                }
                .padding(.top, Spacing.xs)

                sectionHeader(title: "All trains")
                    .padding(.top, Spacing.lg)

                VStack(spacing: Spacing.xs) {
                    ForEach(viewModel.filteredTrains) { train in
                        NavigationLink(destination: trainDetailView(train: train)) {
                            trainListRow(train: train,
                                           Accent: accent,
                                           cardBg: cardBg)
                                .padding(.horizontal, Spacing.md)
                        }
                        .buttonStyle(.plain)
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
            trainTabBarItem(icon: "house.fill",
                              label: "Home",
                              isActive: true,
                              Accent: accent)
            trainTabBarItem(icon: "magnifyingglass",
                              label: "Search",
                              isActive: false,
                              Accent: accent)
            trainTabBarItem(icon: "heart",
                              label: "Watchlist",
                              isActive: false,
                              Accent: accent)
            trainTabBarItem(icon: "person",
                              label: "Profile",
                              isActive: false,
                              Accent: accent)
        }
        .padding(.horizontal, Spacing.md)
        .padding(.vertical, Spacing.sm)
        .background(Color(hex: "BackgroundColor").opacity(0.97))
        .overlay(alignment: .top) {
            Rectangle()
                .fill(Color.white.opacity(0.07))
                .frame(height: 0.5)
        }
    }
}

// MARK: - train Card Tile

private struct trainCardTile: View {
    let train: TrainItem
    let Accent: Color
    let cardBg: Color

    var body: some View {
        VStack(alignment: .leading, spacing: Spacing.xxs) {
            Text("\(train.brand.rawValue) · \(train.year)")
                .font(AppFonts.caption2)
                .foregroundStyle(.white.opacity(0.4))

            Text(train.name)
                .font(.system(size: 13, weight: .bold))
                .foregroundStyle(.white)
                .lineLimit(2)

            Text(train.colorway)
                .font(AppFonts.caption2)
                .foregroundStyle(Accent)

            // Progress bar
            GeometryReader { geo in
                ZStack(alignment: .leading) {
                    Capsule()
                        .fill(Color.white.opacity(0.08))
                        .frame(height: 3)
                    Capsule()
                        .fill(Accent)
                        .frame(width: geo.size.width * train.valueRatio,
                               height: 3)
                }
            }
            .frame(height: 3)
            .padding(.vertical, Spacing.xxs)

            Text(train.resellFormatted)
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

// MARK: - train List Row

private struct trainListRow: View {
    let train: TrainItem
    let Accent: Color
    let cardBg: Color

    var body: some View {
        HStack(spacing: Spacing.sm) {
            // Price circle
            ZStack {
                Circle()
                    .fill(Accent.opacity(0.15))
                    .frame(width: 52, height: 52)
                Text(train.resellFormatted)
                    .font(.system(size: 11, weight: .heavy))
                    .foregroundStyle(Accent)
                    .multilineTextAlignment(.center)
            }

            VStack(alignment: .leading, spacing: 2) {
                Text(train.name)
                    .font(AppFonts.body)
                    .fontWeight(.semibold)
                    .foregroundStyle(.white)
                    .lineLimit(1)
                Text("\(train.brand.rawValue) · \(train.colorway)")
                    .font(AppFonts.caption)
                    .foregroundStyle(.white.opacity(0.45))
            }

            Spacer()

            VStack(alignment: .trailing, spacing: 2) {
                Text(train.condition)
                    .font(AppFonts.caption)
                    .fontWeight(.semibold)
                    .foregroundStyle(.white)
                Text(train.priceChangeFormatted)
                    .font(AppFonts.caption)
                    .fontWeight(.medium)
                    .foregroundStyle(
                        train.priceChange >= 0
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

// MARK: - train Tab Bar Item

private struct trainTabBarItem: View {
    let icon: String
    let label: String
    let isActive: Bool
    let Accent: Color

    var body: some View {
        VStack(spacing: 4) {
            Image(systemName: icon)
                .font(.system(size: 20))
                .foregroundStyle(isActive ? Accent : .white.opacity(0.3))
            Text(label)
                .font(AppFonts.caption2)
                .fontWeight(.medium)
                .foregroundStyle(isActive ? Accent : .white.opacity(0.3))
        }
        .frame(maxWidth: .infinity)
    }
}

// MARK: - Preview

#Preview {
    TrainLandingView()
}
