//
//  PortfolioView.swift
//  StockTrader
//
//  Created by Alex Artamonov on 12/22/26.
//


import SwiftUI

struct PortfolioView: View {

    @State private var virtualBalance: Double = 10000

    private let virtualHoldings = [
        ("AAPL", 5),
        ("MSFT", 3),
        ("NVDA", 2)
    ]

    var body: some View {

        NavigationStack {

            ScrollView {

                VStack(alignment: .leading, spacing: 24) {

                    Text("Paper Portfolio")
                        .font(.largeTitle)
                        .fontWeight(.bold)

                    balanceCard

                    holdingsSection

                    Text(
                        "This portfolio is simulated. " +
                        "It does not represent actual investments."
                    )
                    .font(.caption)
                    .foregroundStyle(.secondary)
                }
                .padding()
            }
            .background(Color(.systemGroupedBackground))
            .navigationTitle("Portfolio")
        }
    }

    private var balanceCard: some View {

        VStack(alignment: .leading, spacing: 12) {

            Text("Virtual Cash Balance")
                .foregroundStyle(.secondary)

            Text(
                virtualBalance,
                format: .currency(code: "USD")
            )
            .font(.largeTitle)
            .fontWeight(.bold)

            Label(
                "Practice with virtual funds",
                systemImage: "graduationcap.fill"
            )
            .foregroundStyle(.green)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding()
        .background(.background)
        .clipShape(RoundedRectangle(cornerRadius: 20))
    }

    private var holdingsSection: some View {

        VStack(alignment: .leading, spacing: 16) {

            Text("Simulated Holdings")
                .font(.title2)
                .fontWeight(.bold)

            ForEach(
                virtualHoldings,
                id: \.0
            ) { holding in

                HStack {

                    VStack(alignment: .leading) {

                        Text(holding.0)
                            .font(.headline)

                        Text("\(holding.1) virtual shares")
                            .font(.caption)
                            .foregroundStyle(.secondary)
                    }

                    Spacer()

                    Image(systemName: "chart.line.uptrend.xyaxis")
                        .foregroundStyle(.green)
                }
                .padding()
                .background(.background)
                .clipShape(RoundedRectangle(cornerRadius: 12))
            }
        }
    }
}
