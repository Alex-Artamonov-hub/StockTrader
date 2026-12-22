//
//  WatchlistView.swift
//  StockTrader
//
//  Created by Alex Artamonov on 12/22/26.
//


import SwiftUI

struct WatchlistView: View {

    @State private var service = AlphaVantageService()

    private let watchlistSymbols = [
        "AAPL",
        "MSFT",
        "NVDA"
    ]

    var body: some View {

        NavigationStack {

            List {

                Section("Favorite Stocks") {

                    ForEach(service.stocks) { stock in

                        NavigationLink {
                            StockDetailView(stock: stock)
                        } label: {
                            StockRowView(stock: stock)
                        }
                        .buttonStyle(.plain)

                    }
                }

                if let error = service.errorMessage {

                    Text(error)
                        .foregroundStyle(.red)

                }
            }
            .navigationTitle("Watchlist")
            .toolbar {

                ToolbarItem(
                    placement: .topBarTrailing
                ) {

                    Button {
                        Task {
                            await loadWatchlist()
                        }
                    } label: {
                        Image(systemName: "arrow.clockwise")
                    }
                }
            }
            .task {
                await loadWatchlist()
            }
        }
    }

    private func loadWatchlist() async {

        for symbol in watchlistSymbols {

            await service.fetchStock(symbol: symbol)

        }
    }
}
