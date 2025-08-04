//
//  FilterView.swift
//  Restaurant Menu App
//
//  Created by Ahmed Elmemy on 04/08/2025.
//

import SwiftUI

struct FilterView: View {
    @Binding var activeFilters: [MenuSortOption]
    let applyAction: () -> Void
    
    @State private var priceSort: PriceSortOption?
    @State private var showOnlyVegan = false
    @State private var showOnlyHot = false
    @State private var showOnlyAvailable = false
    
    enum PriceSortOption {
        case ascending, descending
    }
    
    var body: some View {
        NavigationStack {
            Form {
                Section(header: Text(Localizable.sortBy)) {
                    Picker(Localizable.sortPrice, selection: $priceSort) {
                        Text(Localizable.sortNone).tag(PriceSortOption?.none)
                        Text(Localizable.sortLowToHigh).tag(PriceSortOption?.some(.ascending))
                        Text(Localizable.sortHighToLow).tag(PriceSortOption?.some(.descending))
                    }
                }
                Section(header: Text(Localizable.filtersSectionTitle)) {
                    Toggle(Localizable.filterOnlyVegan, isOn: $showOnlyVegan)
                    Toggle(Localizable.filterOnlyHot, isOn: $showOnlyHot)
                    Toggle(Localizable.filterOnlyAvailable, isOn: $showOnlyAvailable)
                }

            }
            .navigationTitle(Localizable.filtersTitle)
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button(Localizable.cancel) {
                        resetFilters()
                    }
                }
                
                ToolbarItem(placement: .confirmationAction) {
                    Button(Localizable.apply) {
                        applyFilters()
                        applyAction()
                    }
                }
            }
            .onAppear {
                loadCurrentFilters()
            }
        }
    }
    
    private func loadCurrentFilters() {
        for filter in activeFilters {
            switch filter {
            case .price(let ascending):
                priceSort = ascending ? .ascending : .descending
            case .vegan:
                showOnlyVegan = true
            case .hot:
                showOnlyHot = true
            case .availability:
                showOnlyAvailable = true
            default:
                break
            }
        }
    }
    
    private func applyFilters() {
        activeFilters.removeAll()
        
        if let priceSort = priceSort {
            activeFilters.append(.price(ascending: priceSort == .ascending))
        }
        
        if showOnlyVegan {
            activeFilters.append(.vegan)
        }
        
        if showOnlyHot {
            activeFilters.append(.hot)
        }
        
        if showOnlyAvailable {
            activeFilters.append(.availability)
        }
    }
    
    private func resetFilters() {
        priceSort = nil
        showOnlyVegan = false
        showOnlyHot = false
        showOnlyAvailable = false
    }
}

