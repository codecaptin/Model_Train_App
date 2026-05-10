// SearchView.swift
// Dedicated full-screen search experience.
// Supports live filtering by name, brand, colorway,
// recent searches, and sort options.

import SwiftUI

// MARK: - SearchView

struct SearchView: View {
    @State private var query: String = ""
    @State private var selectedSort: SortOption = .relevance
    @State private var recentSearches: [String] = ["Air Jordan 1", "Yeezy", "Dunk Low"]
    @FocusState private var isSearchFocused: Bool

    private let accent = Color("AccentColor")
    private let cardBg = Color("CardBgColor")
    private let pageBg = Color("PageBgColor")

    private var results: [TrainItem] {
        var items = TrainItem.samples

        if query.isNotBlank {
            let q = query.lowercased()
            items = items.filter {
                $0.name.localizedStandardContains(q) ||
                $0.brand.rawValue.localizedStandardContains(q) ||
                $0.colorway.localizedStandardContains(q)
            }
        }

        switch selectedSort {
        case .relevance:    break
        case .priceLow:     items.sort { $0.resellPrice < $1.resellPrice }
        case .priceHigh:    items.sort { $0.resellPrice > $1.resellPrice }
        case .trending:     items.sort { $0.isTrending && !$1.isTrending }
        case .newest:       items.sort { $0.year > $1.year }
        }

        return items
    }

    var body: some View {
        ZStack {
            pageBg.ignoresSafeArea()

            VStack(spacing: 0) {
                searchHeader
                sortBar
                    .padding(.top, Spacing.sm)

                if query.isBlank && recentSearches.isNotEmpty {
                    recentSearchesSection
                } else if results.isEmpty {
                    noResultsState
                } else {
                    resultsList
                }
            }
        }
        .preferredColorScheme(.dark)
        .navigationTitle("")
        .toolbar {
            ToolbarItem(placement: .principal) {
                Text("Search")
                    .font(AppFonts.headline)
                    .foregroundStyle(.white)
            }
        }
        .onAppear {
            isSearchFocused = true
        }
    }

    // MARK: - Search Header

    private var searchHeader: some View {
        HStack(spacing: Spacing.sm) {
            Image(systemName: "magnifyingglass")
                .foregroundStyle(.white.opacity(0.4))
                .font(.system(size: 15))

            TextField("", text: $query,
                      prompt: Text("Search trains, brands, colorways…")
                          .foregroundStyle(.white.opacity(0.25)))
                .foregroundStyle(.white)
                .font(.system(size: 15))
                .autocorrectionDisabled()
                .textInputAutocapitalization(.never)
                .focused($isSearchFocused)
                .submitLabel(.search)
                .onSubmit {
                    saveRecentSearch()
                }

            if query.isNotBlank {
                Button {
                    query = ""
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

    // MARK: - Sort Bar

    private var sortBar: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: Spacing.xs) {
                ForEach(SortOption.allCases) { option in
                    Button {
                        selectedSort = option
                        Haptics.light()
                    } label: {
                        Text(option.label)
                            .font(.system(size: 12, weight: .medium))
                            .foregroundStyle(
                                selectedSort == option
                                ? .white
                                : .white.opacity(0.5)
                            )
                            .padding(.horizontal, Spacing.md)
                            .padding(.vertical, Spacing.xs)
                            .background(
                                selectedSort == option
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
                                       value: selectedSort)
                    }
                    .buttonStyle(.plain)
                }
            }
            .padding(.horizontal, Spacing.md)
        }
    }

    // MARK: - Recent Searches

    private var recentSearchesSection: some View {
        VStack(alignment: .leading, spacing: Spacing.sm) {
            HStack {
                Text("Recent Searches")
                    .font(AppFonts.headline)
                    .foregroundStyle(.white)
                Spacer()
                Button("Clear") {
                    recentSearches.removeAll()
                    Haptics.light()
                }
                .font(AppFonts.caption)
                .foregroundStyle(accent)
            }
            .padding(.horizontal, Spacing.md)
            .padding(.top, Spacing.lg)

            VStack(spacing: Spacing.xxs) {
                ForEach(recentSearches, id: \.self) { search in
                    Button {
                        query = search
                        Haptics.light()
                    } label: {
                        HStack {
                            Image(systemName: "clock")
                                .font(.system(size: 13))
                                .foregroundStyle(.white.opacity(0.3))
                            Text(search)
                                .font(AppFonts.body)
                                .foregroundStyle(.white)
                            Spacer()
                            Image(systemName: "arrow.up.left")
                                .font(.system(size: 12))
                                .foregroundStyle(.white.opacity(0.2))
                        }
                        .padding(.horizontal, Spacing.md)
                        .padding(.vertical, Spacing.sm)
                        .background(cardBg)
                    }
                    .buttonStyle(.plain)
                }
            }
            .clipShape(RoundedRectangle(cornerRadius: Radius.lg, style: .continuous))
            .overlay(
                RoundedRectangle(cornerRadius: Radius.lg, style: .continuous)
                    .strokeBorder(Color.white.opacity(0.07), lineWidth: 1)
            )
            .padding(.horizontal, Spacing.md)

            // Trending tags
            trendingTags
        }
    }

    // MARK: - Trending Tags

    private var trendingTags: some View {
        VStack(alignment: .leading, spacing: Spacing.sm) {
            Text("Trending")
                .font(AppFonts.headline)
                .foregroundStyle(.white)
                .padding(.horizontal, Spacing.md)
                .padding(.top, Spacing.md)

            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: Spacing.xs) {
                    ForEach(["Jordan 1", "Yeezy 350", "Dunk Low",
                             "Air Max", "New Balance 550",
                             "Samba", "Gel-Kayano"], id: \.self) { tag in
                        Button {
                            query = tag
                            Haptics.light()
                        } label: {
                            HStack(spacing: Spacing.xxs) {
                                Image(systemName: "flame.fill")
                                    .font(.system(size: 10))
                                    .foregroundStyle(Color(hex: "#FF6B6B"))
                                Text(tag)
                                    .font(.system(size: 12, weight: .medium))
                                    .foregroundStyle(.white)
                            }
                            .padding(.horizontal, Spacing.sm)
                            .padding(.vertical, Spacing.xs)
                            .background(cardBg)
                            .clipShape(Capsule())
                            .overlay(
                                Capsule().strokeBorder(
                                    Color.white.opacity(0.08),
                                    lineWidth: 1
                                )
                            )
                        }
                        .buttonStyle(.plain)
                    }
                }
                .padding(.horizontal, Spacing.md)
            }
        }
    }

    // MARK: - Results List

    private var resultsList: some View {
        ScrollView(showsIndicators: false) {
            VStack(alignment: .leading, spacing: 0) {
                Text("\(results.count) results for \"\(query)\"")
                    .font(AppFonts.caption)
                    .foregroundStyle(.white.opacity(0.4))
                    .padding(.horizontal, Spacing.md)
                    .padding(.top, Spacing.md)
                    .padding(.bottom, Spacing.sm)

                VStack(spacing: Spacing.xs) {
                    ForEach(results) { train in
                        NavigationLink(destination: trainDetailView(train: train)) {
                            SearchResultRow(train: train,
                                            query: query,
                                            Accent: accent,
                                            cardBg: cardBg)
                                .padding(.horizontal, Spacing.md)
                        }
                        .buttonStyle(.plain)
                    }
                }
                .padding(.bottom, Spacing.xxxl)
            }
        }
    }

    // MARK: - No Results

    private var noResultsState: some View {
        VStack(spacing: Spacing.lg) {
            Image(systemName: "magnifyingglass")
                .font(.system(size: 56, weight: .thin))
                .foregroundStyle(.white.opacity(0.2))

            VStack(spacing: Spacing.xxs) {
                Text("No results found")
                    .font(AppFonts.title)
                    .foregroundStyle(.white)
                Text("Try a different name, brand, or colorway.")
                    .font(AppFonts.subheadline)
                    .foregroundStyle(.white.opacity(0.4))
                    .multilineTextAlignment(.center)
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }

    // MARK: - Helpers

    private func saveRecentSearch() {
        guard query.isNotBlank else { return }
        if !recentSearches.contains(query) {
            recentSearches.insert(query, at: 0)
            if recentSearches.count > 5 {
                recentSearches = Array(recentSearches.prefix(5))
            }
        }
    }
}

// MARK: - Search Result Row

private struct SearchResultRow: View {
    let train: TrainItem
    let query: String
    let Accent: Color
    let cardBg: Color

    var body: some View {
        HStack(spacing: Spacing.sm) {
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

// MARK: - Sort Option

enum SortOption: String, CaseIterable, Identifiable {
    case relevance = "Relevance"
    case priceLow  = "Price: Low"
    case priceHigh = "Price: High"
    case trending  = "Trending"
    case newest    = "Newest"

    var id: String { rawValue }
    var label: String { rawValue }
}

// MARK: - Preview

#Preview {
    NavigationStack {
        SearchView()
    }
}
