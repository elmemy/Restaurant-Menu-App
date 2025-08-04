//
//  MenuView.swift
//  Restaurant Menu App
//
//  Created by Ahmed Elmemy on 04/08/2025.
//

import SwiftUI

struct MenuView: View {
    @StateObject var viewModel: MenuViewModel
    @State private var showingFilters = false

    var body: some View {
        NavigationStack {
            Group {
                if viewModel.isLoading && viewModel.categories.isEmpty {
                    ProgressView()
                } else if viewModel.categories.isEmpty {
                    ErrorView(
                        error: viewModel.error ?? NSError(domain: "Unknown", code: -1),
                        retryAction: { Task { await viewModel.fetchMenu() } }
                    )
                } else {
                    List {
                        ForEach(viewModel.categories) { category in
                            Section(header: Text(category.name)) {
                                ForEach(category.items) { item in
                                    MenuItemView(item: item)
                                }
                            }
                        }
                    }
                }
            }
            .navigationTitle(Localizable.menuTitle)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    filterButton
                }
            }
            .sheet(isPresented: $showingFilters) {
                FilterView(activeFilters: $viewModel.activeFilters) {
                    Task { await viewModel.fetchMenu() }
                }
                .presentationDetents([.medium, .large])
            }
            .overlay(offlineBanner)
        }
        .task(loadMenu)
    }

    private var menuContent: some View {
        List {
            ForEach(viewModel.categories) { category in
                Section(header: sectionHeader(for: category)) {
                    ForEach(category.items) { item in
                        NavigationLink {
                            // Destination view would go here
                        } label: {
                            MenuItemView(item: item)
                        }
                    }
                }
            }
        }
        .refreshable {
            await viewModel.fetchMenu()
        }
    }

    private func sectionHeader(for category: MenuCategory) -> some View {
        HStack {
            Text(category.name)
                .font(.headline)
                .textCase(.none)
            Spacer()
            Text("\(category.items.count) items")
                .font(.subheadline)
                .foregroundColor(.secondary)
        }
    }

    private var filterButton: some View {
        Button(action: { showingFilters = true }) {
            Label(Localizable.filtersTitle, systemImage: Assets.Icons.filter)
                .symbolVariant(viewModel.activeFilters.isEmpty ? .none : .fill)
                .foregroundColor(viewModel.activeFilters.isEmpty ? .primary : Assets.Colors.accent)
        }
    }

    private var offlineBanner: some View {
        Group {
            if viewModel.isOffline {
                OfflineBanner()
                    .transition(.move(edge: .bottom))
            }
        }
        .animation(.easeInOut, value: viewModel.isOffline)
    }

    @Sendable private func loadMenu() async {
        await viewModel.fetchMenu()
    }
}
