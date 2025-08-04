//
//  MenuResponseDTO.swift
//  Restaurant Menu App
//
//  Created by Ahmed Elmemy on 04/08/2025.
//

import Foundation

struct MenuResponseDTO: Decodable {
    let record: MenuRecordDTO
}

struct MenuRecordDTO: Decodable {
    let menu: MenuCategoriesDTO
}

struct MenuCategoriesDTO: Decodable {
    let hamburgers: [MenuItemDTO]
    let pasta: [MenuItemDTO]
    let drinks: [MenuItemDTO]
    let sandwiches: [MenuItemDTO]
    
    var allCategories: [(id: String, name: String, items: [MenuItemDTO])] {
        return [
            ("hamburgers", "Hamburgers", hamburgers),
            ("pasta", "Pasta", pasta),
            ("drinks", "Drinks", drinks),
            ("sandwiches", "Sandwiches", sandwiches)
        ]
    }
}

struct MenuItemDTO: Decodable {
    let id: Int
    let name: String
    let price: Double
    let description: String
    let vegan: Bool
    let hot: Bool
    let rating: Double
    let image: String?
    let available: Bool
    
    func toDomain(category: String) -> MenuItem {
        MenuItem(
            id: String(id),
            name: name,
            description: description,
            price: price,
            imageURL: URL(string: image ?? ""),
            category: category,
            isAvailable: available,
            rating: rating,
            isVegan: vegan,
            isHot: hot
        )
    }
}
