//
//  FetchMenuUseCase.swift
//  Restaurant Menu App
//
//  Created by Ahmed Elmemy on 04/08/2025.
//

protocol FetchMenuUseCase {
    func execute() async throws -> [MenuCategory]
    func execute(with filters: [MenuSortOption]) async throws -> [MenuCategory]
    func fetchMenuFromCache() async throws -> [MenuCategory] 
}

final class DefaultFetchMenuUseCase: FetchMenuUseCase {
    private let menuRepository: MenuRepository
    
    init(menuRepository: MenuRepository) {
        self.menuRepository = menuRepository
    }
    
    func execute() async throws -> [MenuCategory] {
        try await menuRepository.fetchMenu()
    }
    
    func execute(with filters: [MenuSortOption]) async throws -> [MenuCategory] {
        let categories = try await menuRepository.fetchMenu()
        return applyFilters(filters, to: categories)
    }
    
    func fetchMenuFromCache() async throws -> [MenuCategory] {
        try await menuRepository.fetchMenuFromCache()
    }
    
    private func applyFilters(_ filters: [MenuSortOption], to categories: [MenuCategory]) -> [MenuCategory] {
        var result = categories
        
        for filter in filters {
            result = result.map { category in
                var items = category.items
                
                switch filter {
                case .price(let ascending):
                    items.sort { ascending ? $0.price < $1.price : $0.price > $1.price }
                case .rating:
                    items.sort { $0.rating > $1.rating }
                case .vegan:
                    items = items.filter { $0.isVegan }
                case .hot:
                    items = items.filter { $0.isHot }
                case .availability:
                    items = items.filter { $0.isAvailable }
                }
                
                return MenuCategory(id: category.id, name: category.name, items: items)
            }
        }
        
        return result
    }
}
