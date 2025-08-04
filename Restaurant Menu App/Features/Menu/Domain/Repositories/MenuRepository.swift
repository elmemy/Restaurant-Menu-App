//
//  MenuRepository.swift
//  Restaurant Menu App
//
//  Created by Ahmed Elmemy on 04/08/2025.
//

import Foundation

protocol MenuRepository {
    func fetchMenu() async throws -> [MenuCategory]
    func fetchMenuFromCache() async throws -> [MenuCategory]
}

final class FileMenuRepository: MenuRepository {
    private let remoteDataSource: RemoteMenuDataSource
    private let localStorage: LocalFileStorage
    private let networkMonitor: NetworkMonitorService
    private let cacheFileName = "menu_cache.json"
    private let cacheExpirationTime: TimeInterval = 86400
    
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
        if localStorage.fileExists(cacheFileName),
           !localStorage.isCacheExpired(for: cacheFileName, expirationTime: cacheExpirationTime) {
            do {
                let cachedMenu = try await fetchMenuFromCache()
                return cachedMenu
            } catch {
                print("Failed to load cached menu: \(error)")
            }
        }
        
        if networkMonitor.isConnected {
            do {
                let remoteMenu = try await fetchRemoteMenu()
                try? localStorage.save(remoteMenu, to: cacheFileName)
                return remoteMenu
            } catch {
                if localStorage.fileExists(cacheFileName) {
                    let cachedMenu = try await fetchMenuFromCache()
                    return cachedMenu
                }
                throw error
            }
        } else {
            if localStorage.fileExists(cacheFileName) {
                let cachedMenu = try await fetchMenuFromCache()
                return cachedMenu
            }
            throw NSError(domain: "OfflineError", code: -1, userInfo: [NSLocalizedDescriptionKey: "No internet connection and no cached data available"])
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
