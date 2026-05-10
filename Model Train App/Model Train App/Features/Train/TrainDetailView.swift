// trainDetailView.swift
// Full detail screen for a single train.
// Shows brand, colorway, size, condition, price trend, and key stats.

import SwiftUI

// MARK: - TrainDetailView

struct trainDetailView: View {
    let train: TrainItem

    private let accent = Color("AccentColor")
    private let cardBg = Color("CardBgColor")
    private let pageBg = Color("PageBgColor")

    @Environment(\.dismiss) private var dismiss

    var body: some View {
        ZStack(alignment: .bottom) {
            pageBg.ignoresSafeArea()

            ScrollView(showsIndicators: false) {
                VStack(alignment: .leading, spacing: 0) {
                    heroSection
                    priceSection
                    priceTrendSection
                    detailsSection
                    statsSection
                }
                .padding(.bottom, Spacing.xxxl)
            }

            addToWatchlistButton
        }
        .preferredColorScheme(.dark)
        .navigationBarBackButtonHidden(true)
        .toolbar {
            ToolbarItem(placement: .navigationBarLeading) {
                Button {
                    dismiss()
                } label: {
                    HStack(spacing: Spacing.xxs) {
                        Image(systemName: "chevron.left")
                            .font(.system(size: 14, weight: .semibold))
                        Text("Back")
                            .font(AppFonts.subheadline)
                    }
                    .foregroundStyle(accent)
                }
            }
            ToolbarItem(placement: .navigationBarTrailing) {
                Button {
                    Haptics.light()
                } label: {
                    Image(systemName: "square.and.arrow.up")
                        .foregroundStyle(accent)
                }
            }
        }
    }

    // MARK: - Hero Section

    private var heroSection: some View {
        VStack(alignment: .leading, spacing: Spacing.sm) {
            // Brand + Year badge
            HStack {
                Text("\(train.brand.rawValue) · \(train.year)")
                    .font(AppFonts.caption)
                    .foregroundStyle(.white.opacity(0.5))

                Spacer()

                if train.isTrending {
                    Text("Trending")
                        .font(AppFonts.caption2)
                        .fontWeight(.semibold)
                        .foregroundStyle(accent)
                        .padding(.horizontal, Spacing.sm)
                        .padding(.vertical, Spacing.xxxs)
                        .background(accent.opacity(0.15))
                        .clipShape(Capsule())
                }

                if train.isNew {
                    Text("New")
                        .font(AppFonts.caption2)
                        .fontWeight(.semibold)
                        .foregroundStyle(Color(hex: "#3ECF8E"))
                        .padding(.horizontal, Spacing.sm)
                        .padding(.vertical, Spacing.xxxs)
                        .background(Color(hex: "#3ECF8E").opacity(0.15))
                        .clipShape(Capsule())
                }
            }

            // train name
            Text(train.name)
                .font(.system(size: 28, weight: .bold))
                .foregroundStyle(.white)
                .lineLimit(2)

            // Colorway
            Text(train.colorway)
                .font(AppFonts.subheadline)
                .foregroundStyle(accent)

            // train icon placeholder
            ZStack {
                RoundedRectangle(cornerRadius: Radius.xl, style: .continuous)
                    .fill(cardBg)
                    .frame(height: 220)
                    .overlay(
                        RoundedRectangle(cornerRadius: Radius.xl, style: .continuous)
                            .strokeBorder(Color.white.opacity(0.07), lineWidth: 1)
                    )

                VStack(spacing: Spacing.sm) {
                    Image(systemName: "shoeprints.fill")
                        .font(.system(size: 64))
                        .foregroundStyle(accent.opacity(0.4))
                    Text("No image available")
                        .font(AppFonts.caption)
                        .foregroundStyle(.white.opacity(0.2))
                }
            }
            .padding(.top, Spacing.xs)
        }
        .padding(.horizontal, Spacing.md)
        .padding(.top, Spacing.lg)
    }

    // MARK: - Price Section

    private var priceSection: some View {
        HStack(alignment: .bottom, spacing: Spacing.md) {
            VStack(alignment: .leading, spacing: Spacing.xxxs) {
                Text("Resell Price")
                    .font(AppFonts.caption)
                    .foregroundStyle(.white.opacity(0.4))
                Text(train.resellFormatted)
                    .font(.system(size: 36, weight: .heavy))
                    .foregroundStyle(.white)
            }

            Spacer()

            VStack(alignment: .trailing, spacing: Spacing.xxxs) {
                Text("Retail Price")
                    .font(AppFonts.caption)
                    .foregroundStyle(.white.opacity(0.4))
                Text({
                    let formatter = NumberFormatter()
                    formatter.numberStyle = .currency
                    formatter.currencyCode = "USD"
                    formatter.maximumFractionDigits = 0
                    return formatter.string(from: NSNumber(value: train.retailPrice)) ?? "$\(Int(train.retailPrice))"
                }())
                    .font(.system(size: 20, weight: .bold))
                    .foregroundStyle(.white.opacity(0.6))
            }

            VStack(alignment: .trailing, spacing: Spacing.xxxs) {
                Text("24h Change")
                    .font(AppFonts.caption)
                    .foregroundStyle(.white.opacity(0.4))
                Text(train.priceChangeFormatted)
                    .font(.system(size: 20, weight: .bold))
                    .foregroundStyle(
                        train.priceChange >= 0
                        ? Color(hex: "#3ECF8E")
                        : Color(hex: "#FF6B6B")
                    )
            }
        }
        .padding(Spacing.md)
        .background(cardBg)
        .clipShape(RoundedRectangle(cornerRadius: Radius.lg, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: Radius.lg, style: .continuous)
                .strokeBorder(accent.opacity(0.2), lineWidth: 1)
        )
        .padding(.horizontal, Spacing.md)
        .padding(.top, Spacing.lg)
    }

    // MARK: - Price Trend Section

    private var priceTrendSection: some View {
        VStack(alignment: .leading, spacing: Spacing.sm) {
            Text("Price Trend")
                .font(AppFonts.headline)
                .foregroundStyle(.white)

            // Simulated trend bar chart
            HStack(alignment: .bottom, spacing: Spacing.xxs) {
                ForEach(trendData, id: \.0) { item in
                    VStack(spacing: Spacing.xxxs) {
                        RoundedRectangle(cornerRadius: 3)
                            .fill(item.2 ? accent : accent.opacity(0.3))
                            .frame(height: item.1)
                        Text(item.0)
                            .font(AppFonts.caption2)
                            .foregroundStyle(.white.opacity(0.4))
                    }
                    .frame(maxWidth: .infinity)
                }
            }
            .frame(height: 100)
            .padding(Spacing.md)
            .background(cardBg)
            .clipShape(RoundedRectangle(cornerRadius: Radius.lg, style: .continuous))
            .overlay(
                RoundedRectangle(cornerRadius: Radius.lg, style: .continuous)
                    .strokeBorder(Color.white.opacity(0.07), lineWidth: 1)
            )

            // Trend summary
            HStack {
                Image(systemName: train.priceChange >= 0
                      ? "arrow.up.right.circle.fill"
                      : "arrow.down.right.circle.fill")
                    .foregroundStyle(train.priceChange >= 0
                                     ? Color(hex: "#3ECF8E")
                                     : Color(hex: "#FF6B6B"))
                Text(train.priceChange >= 0
                     ? "Price is trending up over the last 7 days."
                     : "Price is trending down over the last 7 days.")
                    .font(AppFonts.caption)
                    .foregroundStyle(.white.opacity(0.5))
            }
        }
        .padding(.horizontal, Spacing.md)
        .padding(.top, Spacing.lg)
    }

    // MARK: - Details Section

    private var detailsSection: some View {
        VStack(alignment: .leading, spacing: Spacing.sm) {
            Text("Details")
                .font(AppFonts.headline)
                .foregroundStyle(.white)

            VStack(spacing: 1) {
                DetailRow(label: "Brand",     value: train.brand.rawValue)
                DetailRow(label: "Colorway",  value: train.colorway)
                DetailRow(label: "Year",      value: train.year)
                DetailRow(label: "Condition", value: train.condition,
                          valueColor: conditionColor)
                DetailRow(label: "Size",      value: "US \(train.size.formatted())")
            }
            .background(cardBg)
            .clipShape(RoundedRectangle(cornerRadius: Radius.lg, style: .continuous))
            .overlay(
                RoundedRectangle(cornerRadius: Radius.lg, style: .continuous)
                    .strokeBorder(Color.white.opacity(0.07), lineWidth: 1)
            )
        }
        .padding(.horizontal, Spacing.md)
        .padding(.top, Spacing.lg)
    }

    // MARK: - Stats Section

    private var statsSection: some View {
        VStack(alignment: .leading, spacing: Spacing.sm) {
            Text("Market Stats")
                .font(AppFonts.headline)
                .foregroundStyle(.white)

            HStack(spacing: Spacing.sm) {
                StatCard(
                    title: "Premium",
                    value: {
                        let premium = ((train.resellPrice - train.retailPrice) / train.retailPrice) * 100
                        return "\(Int(premium))%"
                    }(),
                    icon: "chart.line.uptrend.xyaxis",
                    Accent: accent,
                    cardBg: cardBg
                )
                StatCard(
                    title: "Value Score",
                    value: "\(Int(train.valueRatio * 100))",
                    icon: "star.fill",
                    Accent: accent,
                    cardBg: cardBg
                )
                StatCard(
                    title: "Retail",
                    value: {
                        let formatter = NumberFormatter()
                        formatter.numberStyle = .currency
                        formatter.currencyCode = "USD"
                        formatter.maximumFractionDigits = 0
                        return formatter.string(from: NSNumber(value: train.retailPrice)) ?? "$\(Int(train.retailPrice))"
                    }(),
                    icon: "tag.fill",
                    Accent: accent,
                    cardBg: cardBg
                )
            }
        }
        .padding(.horizontal, Spacing.md)
        .padding(.top, Spacing.lg)
    }

    // MARK: - Add to Watchlist Button

    private var addToWatchlistButton: some View {
        Button {
            Haptics.success()
        } label: {
            HStack(spacing: Spacing.sm) {
                Image(systemName: "heart.fill")
                    .font(AppFonts.headline)
                Text("Add to Watchlist")
                    .font(AppFonts.headline)
            }
            .frame(maxWidth: .infinity)
            .padding(.vertical, Spacing.sm)
            .foregroundStyle(.white)
            .background(accent)
            .clipShape(RoundedRectangle(cornerRadius: Radius.md, style: .continuous))
            .appShadow(Shadows.modal)
        }
        .buttonStyle(.pressable)
        .padding(.horizontal, Spacing.md)
        .padding(.bottom, Spacing.lg)
    }

    // MARK: - Helpers

    private var conditionColor: Color {
        switch train.condition {
        case "DS":   return Color(hex: "#3ECF8E")
        case "VNDS": return Color(hex: "#FFD166")
        default:     return Color(hex: "#FF6B6B")
        }
    }

    // Simulated 7-day trend data based on priceChange direction
    private var trendData: [(String, CGFloat, Bool)] {
        let up = train.priceChange >= 0
        return [
            ("M",  up ? 45 : 80, false),
            ("T",  up ? 55 : 70, false),
            ("W",  up ? 50 : 65, false),
            ("T",  up ? 65 : 55, false),
            ("F",  up ? 70 : 50, false),
            ("S",  up ? 80 : 45, false),
            ("S",  up ? 90 : 35, true),
        ]
    }
}

// MARK: - Detail Row

private struct DetailRow: View {
    let label: String
    let value: String
    var valueColor: Color = .white

    var body: some View {
        HStack {
            Text(label)
                .font(AppFonts.subheadline)
                .foregroundStyle(.white.opacity(0.5))
            Spacer()
            Text(value)
                .font(AppFonts.subheadline)
                .fontWeight(.medium)
                .foregroundStyle(valueColor)
        }
        .padding(.horizontal, Spacing.md)
        .padding(.vertical, Spacing.sm)
        .overlay(alignment: .bottom) {
            Rectangle()
                .fill(Color.white.opacity(0.05))
                .frame(height: 0.5)
        }
    }
}

// MARK: - Stat Card

private struct StatCard: View {
    let title: String
    let value: String
    let icon: String
    let Accent: Color
    let cardBg: Color

    var body: some View {
        VStack(spacing: Spacing.xs) {
            Image(systemName: icon)
                .font(.system(size: 18))
                .foregroundStyle(Accent)
            Text(value)
                .font(.system(size: 16, weight: .bold))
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
        trainDetailView(train: .samples[0])
    }
}
