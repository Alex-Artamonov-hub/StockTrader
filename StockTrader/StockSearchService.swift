//
//  StockSearchService.swift
//  StockTrader
//
//  Created by Alex Artamonov on 12/22/26.
//



import Foundation
import Observation


struct StockSearchResult: Identifiable, Decodable {

    var id: String {
        symbol
    }

    let symbol: String
    let name: String
    let type: String
    let region: String
    let currency: String

    enum CodingKeys: String, CodingKey {
        case symbol = "1. symbol"
        case name = "2. name"
        case type = "3. type"
        case region = "4. region"
        case currency = "8. currency"
    }
}

struct StockSearchResponse: Decodable {

    let results: [StockSearchResult]

    enum CodingKeys: String, CodingKey {
        case results = "bestMatches"
    }
}


@Observable
class StockSearchService {

    private let apiKey = "TU6E8LE19FM1B7B9"
    var results: [StockSearchResult] = []
    var isLoading = false
    var errorMessage: String?

    func searchStocks(query: String) async {

        let searchQuery = query.trimmingCharacters(
            in: .whitespacesAndNewlines
        )

        guard !searchQuery.isEmpty else {
            results = []
            return
        }

        isLoading = true
        errorMessage = nil

        defer {
            isLoading = false
        }

        var components = URLComponents(
            string: "https://www.alphavantage.co/query"
        )

        components?.queryItems = [
            URLQueryItem(
                name: "function",
                value: "SYMBOL_SEARCH"
            ),
            URLQueryItem(
                name: "keywords",
                value: searchQuery
            ),
            URLQueryItem(
                name: "apikey",
                value: apiKey
            )
        ]

        guard let url = components?.url else {
            errorMessage = "Invalid API URL."
            return
        }

        do {

            let (data, response) = try await URLSession.shared.data(
                from: url
            )

            guard let httpResponse = response as? HTTPURLResponse,
                  (200...299).contains(httpResponse.statusCode) else {
                errorMessage = "Server connection failed."
                return
            }

            let json = try JSONSerialization.jsonObject(
                with: data
            ) as? [String: Any]

            if let message = json?["Error Message"] as? String {
                errorMessage = message
                return
            }

            if let message = json?["Information"] as? String {
                errorMessage = message
                return
            }

            if let message = json?["Note"] as? String {
                errorMessage = message
                return
            }

            let decodedResponse = try JSONDecoder().decode(
                StockSearchResponse.self,
                from: data
            )

            results = decodedResponse.results

            if results.isEmpty {
                errorMessage = "No matching companies found."
            }

        } catch {

            errorMessage = "Search failed: \(error.localizedDescription)"
        }
    }
}
