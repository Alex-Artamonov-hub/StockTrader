//
//  AlphaVantageService.swift
//  StockTrader
//
//  Created by Alex Artamonov on 12/21/26.
//


import Foundation
import Observation

@Observable
class AlphaVantageService {

    private let apiKey = "TU6E8LE19FM1B7B9"

    var stocks: [Stock] = []
    var isLoading = false
    var errorMessage: String?

    func fetchStock(symbol: String) async {

        isLoading = true
        errorMessage = nil

        defer {
            isLoading = false
        }

        guard let url = URL(
            string: "https://www.alphavantage.co/query?function=GLOBAL_QUOTE&symbol=\(symbol)&apikey=\(apiKey)"
        ) else {
            errorMessage = "Invalid API URL."
            return
        }

        do {

            let (data, _) = try await URLSession.shared.data(
                from: url
            )
            let responseText = String(
                data: data,
                encoding: .utf8
            ) ?? "Could not read response"

            print("ALPHA VANTAGE RESPONSE:")
            print(responseText)
            
            
            let response = try JSONDecoder().decode(
                GlobalQuoteResponse.self,
                from: data
            )

            guard let quote = response.globalQuote,
                  let price = Double(quote.price),
                  let change = Double(quote.change),
                  let changePercent = Double(
                    quote.changePercent
                  ) else {

                errorMessage = "No stock data found. Check your API key or ticker."
                return
            }

            let stock = Stock(
                symbol: quote.symbol,
                price: price,
                change: change,
                changePercent: changePercent,
                volume: quote.volume
            )

            if let index = stocks.firstIndex(
                where: { $0.symbol == stock.symbol }
            ) {

                stocks[index] = stock

            } else {

                stocks.append(stock)
            }

        } catch {

            errorMessage = "Failed to load stock data: \(error.localizedDescription)"
        }
    }
}

struct GlobalQuoteResponse: Decodable {

    let globalQuote: GlobalQuote?

    enum CodingKeys: String, CodingKey {
        case globalQuote = "Global Quote"
    }
}

struct GlobalQuote: Decodable {

    let symbol: String
    let price: String
    let change: String
    let changePercent: String
    let volume: String

    enum CodingKeys: String, CodingKey {

        case symbol = "01. symbol"
        case price = "05. price"
        case change = "09. change"
        case changePercent = "10. change percent"
        case volume = "06. volume"
    }
}
