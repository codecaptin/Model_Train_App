// ProfileView.swift
// Full profile screen — name, avatar placeholder, shoe size preference,
// favorite brand, and personal train stats.
// Preferences are saved using @AppStorage (UserDefaults).

import SwiftUI
import SwiftData

// MARK: - ProfileView

struct ProfileView: View {
    // Persisted preferences
    @AppStorage("profile_name")          private var name: String = ""
    @AppStorage("profile_shoe_size")     private var shoeSize: Double = 10.0
    @AppStorage("profile_fav_brand")     private var favBrand: String = TrainBrand.atlas.rawValue
    @AppStorage("profile_avatar_color")  private var avatarColorHex: String = "#6C63FF"

    // Watchlist stats from SwiftData
    @Query private var watchlist: [WatchlistItem]

    @State private var isEditing = false
    @State private var editName: String = ""
    @State private var editSize: Double = 10.0
    @State private var editBrand: TrainBrand = .atlas

    private let accent = Color("AccentColor")
    private let cardBg = Color("CardBgColor")
    private let pageBg = Color("PageBgColor")

    private let avatarColors = ["#6C63FF", "#3ECF8E", "#FF6B6B",
                                "#FFD166", "#06B6D4", "#F59E0B"]

    var body: some View {
        ZStack {
            pageBg.ignoresSafeArea()

            ScrollView(showsIndicators: false) {
                VStack(spacing: 0) {
                    avatarSection
                    statsSection
                        .padding(.top, Spacing.lg)
                    preferencesSection
                        .padding(.top, Spacing.lg)
                    favoritesSection
                        .padding(.top, Spacing.lg)
                    dangerSection
                        .padding(.top, Spacing.lg)
                }
                .padding(.bottom, Spacing.xxxl)
            }
        }
        .preferredColorScheme(.dark)
        .navigationTitle("")
        .toolbar {
            ToolbarItem(placement: .principal) {
                Text("Profile")
                    .font(AppFonts.headline)
                    .foregroundStyle(.white)
            }
            ToolbarItem(placement: .navigationBarTrailing) {
                Button(isEditing ? "Save" : "Edit") {
                    if isEditing { saveEdits() }
                    else { startEditing() }
                }
                .foregroundStyle(accent)
                .fontWeight(isEditing ? .semibold : .regular)
            }
            if isEditing {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("Cancel") {
                        isEditing = false
                        Haptics.light()
                    }
                    .foregroundStyle(.white.opacity(0.5))
                }
            }
        }
    }

    // MARK: - Avatar Section

    private var avatarSection: some View {
        VStack(spacing: Spacing.md) {
            ZStack {
                Circle()
                    .fill(Color(hex: avatarColorHex))
                    .frame(width: 96, height: 96)
                Text(initials)
                    .font(.system(size: 36, weight: .bold))
                    .foregroundStyle(.white)
            }
            .padding(.top, Spacing.lg)

            if isEditing {
                // Avatar color picker
                HStack(spacing: Spacing.sm) {
                    ForEach(avatarColors, id: \.self) { hex in
                        Button {
                            avatarColorHex = hex
                            Haptics.light()
                        } label: {
                            Circle()
                                .fill(Color(hex: hex))
                                .frame(width: 28, height: 28)
                                .overlay(
                                    Circle()
                                        .strokeBorder(.white,
                                                      lineWidth: avatarColorHex == hex ? 2 : 0)
                                )
                        }
                        .buttonStyle(.plain)
                    }
                }

                TextField("Your name", text: $editName)
                    .font(.system(size: 22, weight: .bold))
                    .foregroundStyle(.white)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, Spacing.xxl)
            } else {
                Text(name.isNotBlank ? name : "Tap Edit to add your name")
                    .font(.system(size: 22, weight: .bold))
                    .foregroundStyle(name.isNotBlank ? .white : .white.opacity(0.3))

                Text("Train Enthusiast")
                    .font(AppFonts.subheadline)
                    .foregroundStyle(Color(hex: avatarColorHex))
            }
        }
        .frame(maxWidth: .infinity)
    }

    // MARK: - Stats Section

    private var statsSection: some View {
        VStack(alignment: .leading, spacing: Spacing.sm) {
            sectionTitle("My Stats")

            HStack(spacing: Spacing.sm) {
                ProfileStatCard(
                    title: "Watching",
                    value: "\(watchlist.count)",
                    icon: "heart.fill",
                    Accent: accent,
                    cardBg: cardBg
                )
                ProfileStatCard(
                    title: "Total Value",
                    value: totalWatchlistValue,
                    icon: "dollarsign.circle.fill",
                    Accent: accent,
                    cardBg: cardBg
                )
                ProfileStatCard(
                    title: "Avg Premium",
                    value: "\(avgPremium)%",
                    icon: "percent",
                    Accent: accent,
                    cardBg: cardBg
                )
            }

            // Top brand in watchlist
            if let topBrand = topWatchlistBrand {
                HStack {
                    Image(systemName: "crown.fill")
                        .foregroundStyle(Color(hex: "#FFD166"))
                        .font(.system(size: 13))
                    Text("Most watched brand: ")
                        .font(AppFonts.caption)
                        .foregroundStyle(.white.opacity(0.5))
                    + Text(topBrand)
                        .font(AppFonts.caption)
                        .fontWeight(.semibold)
                        .foregroundStyle(.white)
                }
                .padding(.horizontal, Spacing.md)
                .padding(.vertical, Spacing.sm)
                .background(cardBg)
                .clipShape(RoundedRectangle(cornerRadius: Radius.md, style: .continuous))
                .overlay(
                    RoundedRectangle(cornerRadius: Radius.md, style: .continuous)
                        .strokeBorder(Color(hex: "#FFD166").opacity(0.2), lineWidth: 1)
                )
            }
        }
        .padding(.horizontal, Spacing.md)
    }

    // MARK: - Preferences Section

    private var preferencesSection: some View {
        VStack(alignment: .leading, spacing: Spacing.sm) {
            sectionTitle("Preferences")

            VStack(spacing: 1) {
                // Shoe size
                HStack {
                    Label("Shoe Size", systemImage: "shoeprints.fill")
                        .font(AppFonts.body)
                        .foregroundStyle(.white)
                    Spacer()
                    if isEditing {
                        Picker("Size", selection: $editSize) {
                            ForEach(shoeSizes, id: \.self) { size in
                                Text("US \(size.formatted())")
                                    .tag(size)
                            }
                        }
                        .pickerStyle(.menu)
                        .tint(accent)
                    } else {
                        Text("US \(shoeSize.formatted())")
                            .font(AppFonts.body)
                            .foregroundStyle(.white.opacity(0.5))
                    }
                }
                .padding(.horizontal, Spacing.md)
                .padding(.vertical, Spacing.sm)
                .overlay(alignment: .bottom) {
                    Rectangle()
                        .fill(Color.white.opacity(0.05))
                        .frame(height: 0.5)
                }

                // Favorite brand
                HStack {
                    Label("Favorite Brand", systemImage: "star.fill")
                        .font(AppFonts.body)
                        .foregroundStyle(.white)
                    Spacer()
                    if isEditing {
                        Picker("Brand", selection: $editBrand) {
                            ForEach(TrainBrand.allCases.filter { $0 != .all }) { brand in
                                Text(brand.rawValue).tag(brand)
                            }
                        }
                        .pickerStyle(.menu)
                        .tint(accent)
                    } else {
                        Text(favBrand)
                            .font(AppFonts.body)
                            .foregroundStyle(.white.opacity(0.5))
                    }
                }
                .padding(.horizontal, Spacing.md)
                .padding(.vertical, Spacing.sm)
            }
            .background(cardBg)
            .clipShape(RoundedRectangle(cornerRadius: Radius.lg, style: .continuous))
            .overlay(
                RoundedRectangle(cornerRadius: Radius.lg, style: .continuous)
                    .strokeBorder(Color.white.opacity(0.07), lineWidth: 1)
            )
        }
        .padding(.horizontal, Spacing.md)
    }

    // MARK: - Favorites Section

    private var favoritesSection: some View {
        VStack(alignment: .leading, spacing: Spacing.sm) {
            sectionTitle("Recently Watched")

            if watchlist.isEmpty {
                Text("No trains on your watchlist yet.")
                    .font(AppFonts.caption)
                    .foregroundStyle(.white.opacity(0.3))
                    .padding(.horizontal, Spacing.md)
            } else {
                VStack(spacing: Spacing.xs) {
                    ForEach(watchlist.prefix(3)) { item in
                        HStack(spacing: Spacing.sm) {
                            ZStack {
                                Circle()
                                    .fill(accent.opacity(0.15))
                                    .frame(width: 40, height: 40)
                                Image(systemName: "shoeprints.fill")
                                    .font(.system(size: 14))
                                    .foregroundStyle(accent)
                            }
                            VStack(alignment: .leading, spacing: 2) {
                                Text(item.trainName)
                                    .font(AppFonts.subheadline)
                                    .fontWeight(.semibold)
                                    .foregroundStyle(.white)
                                    .lineLimit(1)
                                Text(item.brand)
                                    .font(AppFonts.caption)
                                    .foregroundStyle(.white.opacity(0.4))
                            }
                            Spacer()
                            Text(item.resellFormatted)
                                .font(AppFonts.subheadline)
                                .fontWeight(.semibold)
                                .foregroundStyle(.white)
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
            }
        }
        .padding(.horizontal, Spacing.md)
    }

    // MARK: - Danger Section

    private var dangerSection: some View {
        VStack(alignment: .leading, spacing: Spacing.sm) {
            sectionTitle("Account")

            VStack(spacing: 1) {
                Button {
                    Haptics.medium()
                } label: {
                    HStack {
                        Label("Notifications", systemImage: "bell")
                            .font(AppFonts.body)
                            .foregroundStyle(.white)
                        Spacer()
                        Image(systemName: "chevron.right")
                            .font(.system(size: 12))
                            .foregroundStyle(.white.opacity(0.2))
                    }
                    .padding(.horizontal, Spacing.md)
                    .padding(.vertical, Spacing.sm)
                }
                .buttonStyle(.plain)
                .overlay(alignment: .bottom) {
                    Rectangle()
                        .fill(Color.white.opacity(0.05))
                        .frame(height: 0.5)
                }

                Button {
                    Haptics.medium()
                } label: {
                    HStack {
                        Label("Privacy Policy", systemImage: "hand.raised")
                            .font(AppFonts.body)
                            .foregroundStyle(.white)
                        Spacer()
                        Image(systemName: "chevron.right")
                            .font(.system(size: 12))
                            .foregroundStyle(.white.opacity(0.2))
                    }
                    .padding(.horizontal, Spacing.md)
                    .padding(.vertical, Spacing.sm)
                }
                .buttonStyle(.plain)
                .overlay(alignment: .bottom) {
                    Rectangle()
                        .fill(Color.white.opacity(0.05))
                        .frame(height: 0.5)
                }

                Button {
                    resetProfile()
                } label: {
                    HStack {
                        Label("Reset Profile", systemImage: "arrow.counterclockwise")
                            .font(AppFonts.body)
                            .foregroundStyle(Color(hex: "#FF6B6B"))
                        Spacer()
                    }
                    .padding(.horizontal, Spacing.md)
                    .padding(.vertical, Spacing.sm)
                }
                .buttonStyle(.plain)
            }
            .background(cardBg)
            .clipShape(RoundedRectangle(cornerRadius: Radius.lg, style: .continuous))
            .overlay(
                RoundedRectangle(cornerRadius: Radius.lg, style: .continuous)
                    .strokeBorder(Color.white.opacity(0.07), lineWidth: 1)
            )
        }
        .padding(.horizontal, Spacing.md)
    }

    // MARK: - Helpers

    private func sectionTitle(_ title: String) -> some View {
        Text(title)
            .font(AppFonts.headline)
            .foregroundStyle(.white)
    }

    private var initials: String {
        let parts = name.split(separator: " ")
        if parts.count >= 2 {
            return "\(parts[0].prefix(1))\(parts[1].prefix(1))".uppercased()
        } else if let first = name.first {
            return String(first).uppercased()
        }
        return "?"
    }

    private var totalWatchlistValue: String {
        let total = watchlist.reduce(0) { $0 + $1.resellPrice }
        let formatter = NumberFormatter()
        formatter.numberStyle = .currency
        formatter.currencyCode = "USD"
        formatter.maximumFractionDigits = 0
        return formatter.string(from: NSNumber(value: total)) ?? "$0"
    }

    private var avgPremium: Int {
        guard !watchlist.isEmpty else { return 0 }
        let total = watchlist.reduce(0) { $0 + $1.premium }
        return total / watchlist.count
    }

    private var topWatchlistBrand: String? {
        guard !watchlist.isEmpty else { return nil }
        let counts = Dictionary(grouping: watchlist, by: \.brand)
            .mapValues(\.count)
        return counts.max(by: { $0.value < $1.value })?.key
    }

    private var shoeSizes: [Double] {
        stride(from: 4.0, through: 18.0, by: 0.5).map { $0 }
    }

    private func startEditing() {
        editName  = name
        editSize  = shoeSize
        editBrand = TrainBrand(rawValue: favBrand) ?? .atlas
        isEditing = true
        Haptics.light()
    }

    private func saveEdits() {
        name      = editName.trimmed
        shoeSize  = editSize
        favBrand  = editBrand.rawValue
        isEditing = false
        Haptics.success()
    }

    private func resetProfile() {
        name            = ""
        shoeSize        = 10.0
        favBrand        = TrainBrand.atlas.rawValue
        avatarColorHex  = "#6C63FF"
        Haptics.medium()
    }
}

// MARK: - Profile Stat Card

private struct ProfileStatCard: View {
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
                .font(.system(size: 14, weight: .bold))
                .foregroundStyle(.white)
                .lineLimit(1)
                .minimumScaleFactor(0.7)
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
        ProfileView()
            .modelContainer(for: WatchlistItem.self, inMemory: true)
    }
}
