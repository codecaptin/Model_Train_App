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

    var allTrains: [TrainItem] = TrainItem.samples
    var filteredTrains: [TrainItem] = []

    var searchQuery: String = "" {
        didSet { applyFilters() }
    }

    var selectedBrand: TrainBrand = .all {
        didSet { applyFilters() }
    }

    init() {
        applyFilters()
    }

    func applyFilters() {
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

    func selectBrand(_ brand: TrainBrand) {
        selectedBrand = brand
        Haptics.light()
    }
}
