//
//  DashboardView.swift
//  StockTrader
//
//  Created by Alex Artamonov on 12/21/26.
//


import SwiftUI

struct DashboardView: View {

    @State private var service = AlphaVantageService()

    private let popularStocks = [
        "AAPL",
        "MSFT",
        "NVDA"
    ]

    var body: some View {

        NavigationStack {

            ScrollView {

                VStack(alignment: .leading, spacing: 24) {

                    welcomeSection

                    marketOverview

                    stockList

                }
                .padding()
            }
            .background(Color(.systemGroupedBackground))
            .navigationTitle("StockPilot")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        Task {
                            await refreshStocks()
                        }
                    } label: {
                        Image(systemName: "arrow.clockwise")
                    }
                }
            }
            .task {
                await refreshStocks()
            }
        }
    }

    private var welcomeSection: some View {

        VStack(alignment: .leading, spacing: 8) {

            Text("Welcome back!")
                .font(.largeTitle)
                .fontWeight(.bold)

            Text("Explore the stock market.")
                .foregroundStyle(.secondary)
        }
    }

    private var marketOverview: some View {

        VStack(alignment: .leading, spacing: 12) {

            Text("Market Overview")
                .font(.title2)
                .fontWeight(.bold)

            HStack {

                Image(systemName: "chart.line.uptrend.xyaxis")
                    .font(.title)
                    .foregroundStyle(.green)

                VStack(alignment: .leading) {

                    Text("Your Watchlist")
                        .font(.headline)

                    Text("\(service.stocks.count) stocks tracked")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }

                Spacer()

                if service.isLoading {
                    ProgressView()
                }
            }
            .padding()
            .background(.background)
            .clipShape(RoundedRectangle(cornerRadius: 16))
        }
    }

    private var stockList: some View {

        VStack(alignment: .leading, spacing: 12) {

            Text("Popular Stocks")
                .font(.title2)
                .fontWeight(.bold)

            if let error = service.errorMessage {

                Text(error)
                    .foregroundStyle(.red)
                    .font(.caption)

            }

            ForEach(service.stocks) { stock in

                NavigationLink {
                    StockDetailView(stock: stock)
                } label: {
                    StockRowView(stock: stock)
                }
                .buttonStyle(.plain)

            }
        }
    }

    private func refreshStocks() async {

        for symbol in popularStocks {

            await service.fetchStock(symbol: symbol)

        }
    }
}

struct StockRowView: View {

    let stock: Stock

    var body: some View {

        HStack {

            VStack(alignment: .leading, spacing: 5) {

                Text(stock.symbol)
                    .font(.headline)

                Text("US Stock")
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }

            Spacer()

            VStack(alignment: .trailing, spacing: 5) {

                Text(stock.formattedPrice)
                    .fontWeight(.semibold)

                Text(stock.formattedChangePercent)
                    .font(.caption)
                    .foregroundStyle(
                        stock.isPositive ? .green : .red
                    )
            }
        }
        .padding()
        .background(.background)
        .clipShape(RoundedRectangle(cornerRadius: 16))
    }
}
