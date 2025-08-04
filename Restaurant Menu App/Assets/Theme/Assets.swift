//
//  Assets.swift
//  Restaurant Menu App
//
//  Created by Ahmed Elmemy on 04/08/2025.
//

import SwiftUI

enum Assets {
    enum Colors {
        static let accent = Color.blue 
        static let background = Color(.systemBackground)
        static let secondaryText = Color.secondary
        
        enum Tags {
            static let vegan = Color.green
            static let hot = Color.red
            static let unavailable = Color.gray
            static let rating = Color.yellow
            static let offline = Color.orange
        }
    }
    
    enum Icons {
        static let wifiSlash = "wifi.slash"
        static let warning = "exclamationmark.triangle"
        static let retry = "arrow.clockwise"
        static let filter = "line.3.horizontal.decrease.circle"
        static let star = "star.fill"
        static let photo = "photo"
    }
    
    enum Images {
        static let placeholder = "photo"
    }
}
