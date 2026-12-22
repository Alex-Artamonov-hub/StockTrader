//
//  StockSearchView.swift
//  StockTrader
//
//  Created by Alex Artamonov on 12/22/26.
//


import SwiftUI

struct StockSearchView: View {

    @State private var service = AlphaVantageService()
    @State private var searchText = ""

    var body: some View {

        NavigationStack {

            VStack {

                HStack {

                    TextField(
                        "Enter stock symbol",
                        text: $searchText
                    )
                    .textInputAutocapitalization(.characters)
                    .autocorrectionDisabled()
                    .padding()
                    .background(Color(.secondarySystemBackground))
                    .clipShape(RoundedRectangle(cornerRadius: 12))

                    Button {
                        Task {
                            await searchStock()
                        }
                    } label: {
                        Image(systemName: "magnifyingglass")
                            .font(.title2)
                    }
                    .disabled(searchText.isEmpty || service.isLoading)
                }
                .padding()

                if service.isLoading {
                    ProgressView("Searching stock...")
                }

                if let error = service.errorMessage {
                    Text(error)
                        .foregroundStyle(.red)
                        .padding()
                }

                List(service.stocks) { stock in

                    StockRowView(stock: stock)

                }
            }
            .navigationTitle("Stock Search")
        }
    }

    private func searchStock() async {

        let symbol = searchText
            .trimmingCharacters(in: .whitespacesAndNewlines)
            .uppercased()

        guard !symbol.isEmpty else {
            return
        }

        await service.fetchStock(symbol: symbol)
    }
}
