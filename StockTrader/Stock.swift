//
//  Stock.swift
//  StockTrader
//
//  Created by Alex Artamonov on 12/21/26.
//


import Foundation

struct Stock: Identifiable, Codable, Hashable {

    var id: String {
        symbol
    }

    let symbol: String
    let price: Double
    let change: Double
    let changePercent: Double
    let volume: String

    var isPositive: Bool {
        change >= 0
    }

    var formattedPrice: String {
        price.formatted(
            .currency(code: "USD")
        )
    }

    var formattedChange: String {
        let sign = change >= 0 ? "+" : ""

        return "\(sign)\(change.formatted(.currency(code: "USD")))"
    }

    var formattedChangePercent: String {
        let sign = changePercent >= 0 ? "+" : ""

        return "\(sign)\(String(format: "%.2f", changePercent))%"
    }
}
