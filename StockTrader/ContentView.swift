//
//  ContentView.swift
//  StockTrader
//
//  Created by Alex Artamonov on 12/14/26.
//




import SwiftUI

struct ContentView: View {

    var body: some View {

        TabView {

            DashboardView()
                .tabItem {
                    Label(
                        "Dashboard",
                        systemImage: "chart.bar.fill"
                    )
                }

            StockSearchView()
                .tabItem {
                    Label(
                        "Search",
                        systemImage: "magnifyingglass"
                    )
                }

            WatchlistView()
                .tabItem {
                    Label(
                        "Watchlist",
                        systemImage: "star.fill"
                    )
                }

            PortfolioView()
                .tabItem {
                    Label(
                        "Portfolio",
                        systemImage: "briefcase.fill"
                    )
                }
        }
        .tint(.green)
    }
}
#Preview {
    ContentView()
}
