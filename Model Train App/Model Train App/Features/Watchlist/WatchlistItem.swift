// WatchlistItem.swift
// SwiftData model that persists a train on the user's watchlist.
// Created when the user taps "Add to Watchlist" on TrainDetailView.

import Foundation
import SwiftData

// MARK: - WatchlistItem

@Model
final class WatchlistItem {

    // MARK: Stored Properties
    var id: UUID
    var trainName: String
    var brand: String
    var colorway: String
    var year: String
    var condition: String
    var retailPrice: Double
    var resellPrice: Double
    var priceChange: Double
    var isTrending: Bool
    var isNew: Bool
    var size: Double
    var addedAt: Date

    // MARK: Init
    init(from train: TrainItem) {
        self.id          = UUID()
        self.trainName = train.name
        self.brand       = train.brand.rawValue
        self.colorway    = train.colorway
        self.year        = train.year
        self.condition   = train.condition
        self.retailPrice = train.retailPrice
        self.resellPrice = train.resellPrice
        self.priceChange = train.priceChange
        self.isTrending  = train.isTrending
        self.isNew       = train.isNew
        self.size        = train.size
        self.addedAt     = Date()
    }
}

// MARK: - Computed Properties

extension WatchlistItem {
    var resellFormatted: String {
        let formatter = NumberFormatter()
        formatter.numberStyle = .currency
        formatter.currencyCode = "USD"
        formatter.maximumFractionDigits = 0
        return formatter.string(from: NSNumber(value: resellPrice)) ?? "$\(Int(resellPrice))"
    }

    var priceChangeFormatted: String {
        let sign = priceChange >= 0 ? "+" : ""
        return "\(sign)\(String(format: "%.1f", priceChange))%"
    }

    var premium: Int {
        Int(((resellPrice - retailPrice) / retailPrice) * 100)
    }
}
