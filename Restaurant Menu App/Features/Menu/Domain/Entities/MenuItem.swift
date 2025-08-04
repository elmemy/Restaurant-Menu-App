//
//  MenuItem.swift
//  Restaurant Menu App
//
//  Created by Ahmed Elmemy on 04/08/2025.
//

import Foundation

struct MenuItem: Codable, Equatable, Identifiable {
    let id: String
    let name: String
    let description: String
    let price: Double
    let imageURL: URL?
    let category: String
    let isAvailable: Bool
    let rating: Double
    let isVegan: Bool
    let isHot: Bool
}

struct MenuCategory: Codable, Equatable, Identifiable {
    let id: String
    let name: String
    let items: [MenuItem]
}

enum MenuSortOption {
    case price(ascending: Bool)
    case rating
    case vegan
    case hot
    case availability
}
