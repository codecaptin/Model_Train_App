//
//  TrainItem.swift
//  Model Train App
//
//  Created by Aaron Thomas on 5/3/26.
//
import SwiftUI

enum TrainBrand: String, CaseIterable, Identifiable {
        case all          = "All"
        case athearn      = "Athearn"
        case atlas        = "Atlas"
        case bachmann     = "Bachmann"
        case bowser       = "Bowser"
        case broadway     = "Broadway Limited"
        case kato         = "Kato"
        case microTrains  = "Micro-Trains"
        case rapido       = "Rapido"
        case scaleTrains  = "ScaleTrains"
        case walthers     = "Walthers"
    var id: String { rawValue }
}

struct TrainItem: Identifiable {
    let id: UUID
    let name: String
    let brand: TrainBrand
    let colorway: String
    let year: String
    let retailPrice: Double
    let resellPrice: Double
    let priceChange: Double   // e.g. 12.4 means +12.4%
    let isTrending: Bool
    let isNew: Bool
    let condition: String     // "DS", "VNDS", "Used"
    let size: Double
}

extension TrainItem {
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

    var valueRatio: Double {
        min(resellPrice / 1000.0, 1.0)
    }


    // UUID on init. Assign rest of properties
    init(
        name: String,
        brand: TrainBrand,
        colorway: String,
        year: String,
        retailPrice: Double,
        resellPrice: Double,
        priceChange: Double = 0,
        isTrending: Bool = false,
        isNew: Bool = false,
        condition: String = "DS",
        size: Double = 10.0
    ) {
        self.id          = UUID()
        self.name        = name
        self.brand       = brand
        self.colorway    = colorway
        self.year        = year
        self.retailPrice = retailPrice
        self.resellPrice = resellPrice
        self.priceChange = priceChange
        self.isTrending  = isTrending
        self.isNew       = isNew
        self.condition   = condition
        self.size        = size

    }
}

extension TrainItem {
    static let samples: [TrainItem] = [
        TrainItem(
            name: "Air Jordan 1 Retro High OG",
            brand: .athearn,
            colorway: "Chicago",
            year: "2023",
            retailPrice: 180,
            resellPrice: 320,
            priceChange: 14.2,
            isTrending: true,
            isNew: true,
            condition: "DS",
            size: 10.0
        ),
        TrainItem(
            name: "Nike Dunk Low",
            brand: .atlas,
            colorway: "Panda",
            year: "2023",
            retailPrice: 110,
            resellPrice: 160,
            priceChange: 5.8,
            isTrending: true,
            isNew: false,
            condition: "DS",
            size: 10.0
        ),
        TrainItem(
            name: "Adidas Yeezy Boost 350 V2",
            brand: .bachmann,
            colorway: "Zebra",
            year: "2022",
            retailPrice: 220,
            resellPrice: 290,
            priceChange: -3.1,
            isTrending: false,
            isNew: false,
            condition: "VNDS",
            size: 10.5
        ),
        TrainItem(
            name: "New Balance 550",
            brand: .bowser,
            colorway: "White Green",
            year: "2023",
            retailPrice: 110,
            resellPrice: 145,
            priceChange: 8.4,
            isTrending: true,
            isNew: false,
            condition: "DS",
            size: 11.0
        ),
        TrainItem(
            name: "Air Jordan 4 Retro",
            brand: .broadway,
            colorway: "Military Black",
            year: "2024",
            retailPrice: 210,
            resellPrice: 380,
            priceChange: 22.6,
            isTrending: true,
            isNew: true,
            condition: "DS",
            size: 10.0
        ),
        TrainItem(
            name: "Nike Air Max 1",
            brand: .kato,
            colorway: "Anniversary Red",
            year: "2022",
            retailPrice: 130,
            resellPrice: 195,
            priceChange: 4.3,
            isTrending: false,
            isNew: false,
            condition: "DS",
            size: 9.5
        ),
        TrainItem(
            name: "Adidas Samba OG",
            brand: .rapido,
            colorway: "Core Black",
            year: "2023",
            retailPrice: 100,
            resellPrice: 175,
            priceChange: 18.9,
            isTrending: true,
            isNew: false,
            condition: "DS",
            size: 10.0
        ),
        TrainItem(
            name: "ASICS Gel-Kayano 14",
            brand: .microTrains,
            colorway: "Cream Black",
            year: "2023",
            retailPrice: 120,
            resellPrice: 210,
            priceChange: 11.2,
            isTrending: true,
            isNew: true,
            condition: "DS",
            size: 10.5
        ),
    ]

    static var trending: [TrainItem] { samples.filter(\.isTrending) }
    static var featured: TrainItem   { samples[0] }
}
