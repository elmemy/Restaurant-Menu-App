//
//  DefaultMenuRepository.swift
//  Restaurant Menu App
//
//  Created by Ahmed Elmemy on 04/08/2025.
//

import Foundation

final class DefaultMenuRepository: MenuRepository {
    private let remoteDataSource: RemoteMenuDataSource
    private let localStorage: LocalFileStorage
    private let networkMonitor: NetworkMonitorService
    private let cacheFileName = "menu_cache.json"
    
    init(
        remoteDataSource: RemoteMenuDataSource,
        localStorage: LocalFileStorage,
        networkMonitor: NetworkMonitorService
    ) {
        self.remoteDataSource = remoteDataSource
        self.localStorage = localStorage
        self.networkMonitor = networkMonitor
    }
    
    func fetchMenu() async throws -> [MenuCategory] {
        let cachedMenu = try? await fetchMenuFromCache()
        
        if networkMonitor.isConnected {
            print("[MenuRepo] Connected to internet")
            do {
                let remoteMenu = try await fetchRemoteMenu()
                print("[MenuRepo] Remote fetch succeeded")
                try? localStorage.save(remoteMenu, to: cacheFileName)
                return remoteMenu
            } catch {
                print("[MenuRepo] Remote fetch failed: \(error)")
                // Return cached data if available
                if let cachedMenu = cachedMenu, !cachedMenu.isEmpty {
                    print("[MenuRepo] Falling back to cached data")
                    return cachedMenu
                }
                throw error
            }
        } else {
            print("[MenuRepo] Offline mode")
            if let cachedMenu = cachedMenu, !cachedMenu.isEmpty {
                print("[MenuRepo] Returning cached data")
                return cachedMenu
            }
            throw NSError(domain: "OfflineError", code: -1,
                         userInfo: [NSLocalizedDescriptionKey: "No internet connection and no cached data available"])
        }
    }
    
    func fetchMenuFromCache() async throws -> [MenuCategory] {
        try localStorage.load([MenuCategory].self, from: cacheFileName)
    }
    
    private func fetchRemoteMenu() async throws -> [MenuCategory] {
        let response = try await remoteDataSource.fetchMenu()
        return response.record.menu.allCategories.map { category in
            let items = category.items.map { $0.toDomain(category: category.name) }
            return MenuCategory(id: category.id, name: category.name, items: items)
        }
    }
}
