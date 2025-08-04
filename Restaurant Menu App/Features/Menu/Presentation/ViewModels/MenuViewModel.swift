//
//  MenuViewModel.swift
//  Restaurant Menu App
//
//  Created by Ahmed Elmemy on 04/08/2025.
//

import Combine
import SwiftUI

final class MenuViewModel: ObservableObject {
    @Published var categories: [MenuCategory] = []
    @Published var isLoading = false
    @Published var error: Error?
    @Published var isOffline = false
    @Published var activeFilters: [MenuSortOption] = []
    
    private let fetchMenuUseCase: FetchMenuUseCase
    private let networkMonitor: NetworkMonitorService
    private var cancellables = Set<AnyCancellable>()
    
    init(
        fetchMenuUseCase: FetchMenuUseCase,
        networkMonitor: NetworkMonitorService
    ) {
        self.fetchMenuUseCase = fetchMenuUseCase
        self.networkMonitor = networkMonitor
        
        setupNetworkMonitoring()
    }
    
    @MainActor
    func fetchMenu() async {
        isLoading = true
        error = nil
        
        do {
            let newCategories: [MenuCategory]
            
            if activeFilters.isEmpty {
                newCategories = try await fetchMenuUseCase.execute()
            } else {
                newCategories = try await fetchMenuUseCase.execute(with: activeFilters)
            }
            
            if !newCategories.isEmpty {
                categories = newCategories
            }
        } catch {
            print("[ViewModel] Fetch error: \(error)")
            self.error = error
            
            // Check if we have existing cached data to show
            if categories.isEmpty {
                do {
                    let cached = try await fetchMenuUseCase.fetchMenuFromCache()
                    if !cached.isEmpty {
                        categories = cached
                        self.error = nil
                    }
                } catch {
                    print("[ViewModel] Cache fetch failed: \(error)")
                }
            }
        }
        
        isLoading = false
    }

    
    @MainActor
    func applyFilters(_ filters: [MenuSortOption]) async {
        activeFilters = filters
        await fetchMenu()
    }
    
    private func setupNetworkMonitoring() {
        networkMonitor.networkStatus
            .receive(on: DispatchQueue.main)
            .sink { [weak self] isConnected in
                self?.isOffline = !isConnected
                Task { [weak self] in
                    await self?.fetchMenu()
                }
            }
            .store(in: &cancellables)
    }
}
