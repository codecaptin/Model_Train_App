//
//  TrainLandingViewModel.swift
//  Model Train App
//
//  Created by Aaron Thomas on 5/3/26.
//
import Observation
import SwiftUI

@MainActor
@Observable
final class TrainLandingViewModel {

    // MARK: - State
    var allTrains: [TrainItem] = TrainItem.samples
    var filteredTrains: [TrainItem] = []

    var searchQuery: String = "" {
        didSet { applyFilters() }
    }

    var selectedBrand: TrainBrand = .all {
        didSet { applyFilters() }
    }

    // MARK: - Computed Properties
    var greetingText: String {
        let hour = Calendar.current.component(.hour, from: Date())
        switch hour {
        case 5..<12:  return "Good morning"
        case 12..<17: return "Good afternoon"
        default:      return "Good evening"
        }
    }

    var trendingItems: [TrainItem] {
        allTrains.filter(\.isTrending)
    }

    var featuredItem: TrainItem? {
        trendingItems.max(by: { $0.priceChange < $1.priceChange })
    }

    // MARK: - Init
    init() {
        applyFilters()
    }

    // MARK: - Filter
    private func applyFilters() {
        var result = allTrains

        if selectedBrand != .all {
            result = result.filter { $0.brand == selectedBrand }
        }

        if searchQuery.isNotBlank {
            let q = searchQuery.lowercased()
            result = result.filter {
                $0.name.localizedStandardContains(q) ||
                $0.brand.rawValue.localizedStandardContains(q) ||
                $0.colorway.localizedStandardContains(q)
            }
        }

        filteredTrains = result
    }

    // MARK: - Actions
    func selectBrand(_ brand: TrainBrand) {
        selectedBrand = brand
        Haptics.light()
    }
}
