//
//  StockChartView.swift
//  StockTrader
//
//  Created by Alex Artamonov on 12/22/26.
//


import SwiftUI
import Charts

struct DailyPrice: Identifiable, Decodable {

    var id: String {
        date
    }

    let date: String
    let close: Double

    enum CodingKeys: String, CodingKey {
        case date
        case close = "4. close"
    }
}

struct DailyHistoryResponse: Decodable {

    let prices: [String: DailyPrice]

    enum CodingKeys: String, CodingKey {
        case prices = "Time Series (Daily)"
    }
}

struct StockChartView: View {

    let symbol: String

    @State private var prices: [DailyPrice] = []
    @State private var errorMessage: String?

    private let apiKey = "TU6E8LE19FM1B7B9"

    var body: some View {

        VStack(alignment: .leading, spacing: 16) {

            Text("\(symbol) Price History")
                .font(.title2)
                .fontWeight(.bold)

            if prices.isEmpty {

                ProgressView("Loading historical data...")

            } else {

                Chart {

                    ForEach(prices) { price in

                        if let date = dateFromString(price.date) {

                            LineMark(
                                x: .value("Date", date),
                                y: .value("Price", price.close)
                            )
                            .foregroundStyle(.green)
                            .interpolationMethod(.catmullRom)

                            AreaMark(
                                x: .value("Date", date),
                                y: .value("Price", price.close)
                            )
                            .foregroundStyle(
                                .green.opacity(0.12)
                            )
                        }
                    }
                }
                .frame(height: 250)
                .chartYAxis {
                    AxisMarks(position: .leading)
                }
            }

            if let errorMessage {

                Text(errorMessage)
                    .foregroundStyle(.red)
                    .font(.caption)

            }
        }
        .padding()
        .task {
            await loadHistory()
        }
    }

    private func loadHistory() async {

        guard let url = URL(
            string: "https://www.alphavantage.co/query?function=TIME_SERIES_DAILY&symbol=\(symbol)&outputsize=compact&apikey=\(apiKey)"
        ) else {
            errorMessage = "Invalid URL."
            return
        }

        do {

            let (data, _) = try await URLSession.shared.data(
                from: url
            )

            let response = try JSONDecoder().decode(
                DailyHistoryResponse.self,
                from: data
            )

            prices = response.prices.values
                .sorted { $0.date < $1.date }

        } catch {

            errorMessage = error.localizedDescription

        }
    }

    private func dateFromString(_ string: String) -> Date? {

        let formatter = DateFormatter()

        formatter.dateFormat = "yyyy-MM-dd"

        return formatter.date(from: string)
    }
}
