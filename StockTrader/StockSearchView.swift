//
//  StockSearchView.swift
//  StockTrader
//
//  Created by Alex Artamonov on 12/22/26.
//



import SwiftUI

struct StockSearchView: View {

    @State private var service = StockSearchService()
    @State private var searchText = ""

    var body: some View {

        NavigationStack {

            VStack(spacing: 16) {

                

                HStack {

                    Image(systemName: "magnifyingglass")
                        .foregroundStyle(.secondary)

                    TextField(
                        "Search company or ticker...",
                        text: $searchText
                    )
                    .textInputAutocapitalization(.never)
                    .autocorrectionDisabled()
                    .submitLabel(.search)
                    .onSubmit {
                        Task {
                            await service.searchStocks(
                                query: searchText
                            )
                        }
                    }

                    if !searchText.isEmpty {

                        Button {
                            searchText = ""
                            service.results = []
                            service.errorMessage = nil
                        } label: {
                            Image(systemName: "xmark.circle.fill")
                                .foregroundStyle(.secondary)
                        }
                    }
                }
                .padding()
                .background(Color(.secondarySystemBackground))
                .clipShape(RoundedRectangle(cornerRadius: 14))
                .padding(.horizontal)

                

                Button {

                    Task {
                        await service.searchStocks(
                            query: searchText
                        )
                    }

                } label: {

                    HStack {

                        Image(systemName: "magnifyingglass")

                        Text("Search Stocks")
                            .fontWeight(.semibold)
                    }
                    .frame(maxWidth: .infinity)
                    .padding()
                    .foregroundStyle(.white)
                    .background(.green)
                    .clipShape(RoundedRectangle(cornerRadius: 14))
                }
                .disabled(
                    searchText.trimmingCharacters(
                        in: .whitespacesAndNewlines
                    ).isEmpty || service.isLoading
                )
                .padding(.horizontal)

                

                if service.isLoading {

                    ProgressView("Searching companies...")
                        .padding()

                }

                

                if let error = service.errorMessage {

                    Text(error)
                        .foregroundStyle(.red)
                        .font(.caption)
                        .padding(.horizontal)

                }

                

                List(service.results) { stock in

                    VStack(alignment: .leading, spacing: 6) {

                        HStack {

                            Text(stock.symbol)
                                .font(.headline)

                            Spacer()

                            Text(stock.currency)
                                .font(.caption)
                                .foregroundStyle(.secondary)
                        }

                        Text(stock.name)
                            .font(.subheadline)

                        Text("\(stock.type) • \(stock.region)")
                            .font(.caption)
                            .foregroundStyle(.secondary)
                    }
                    .padding(.vertical, 5)
                }
                .listStyle(.plain)
            }
            .navigationTitle("Stock Search")
        }
    }
}

#Preview {
    StockSearchView()
}
