//
//  StockDetailView.swift
//  StockTrader
//
//  Created by Alex Artamonov on 12/22/26.
//


import SwiftUI

struct StockDetailView: View {

    let stock: Stock

    var body: some View {

        ScrollView {

            VStack(alignment: .leading, spacing: 24) {

                VStack(alignment: .leading, spacing: 12) {

                    Text(stock.symbol)
                        .font(.largeTitle)
                        .fontWeight(.bold)

                    Text(stock.formattedPrice)
                        .font(.system(
                            size: 36,
                            weight: .bold
                        ))

                    Text(stock.formattedChangePercent)
                        .foregroundStyle(
                            stock.isPositive ? .green : .red
                        )
                }

                Divider()

                StockChartView(
                    symbol: stock.symbol
                )

                VStack(alignment: .leading, spacing: 8) {

                    Text("Trading Volume")
                        .font(.headline)

                    Text(stock.volume)
                        .font(.title3)
                }
            }
            .padding()
        }
        .navigationTitle(stock.symbol)
        .navigationBarTitleDisplayMode(.inline)
    }
}
