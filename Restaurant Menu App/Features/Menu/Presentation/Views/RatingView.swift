//
//  RatingView.swift
//  Restaurant Menu App
//
//  Created by Ahmed Elmemy on 04/08/2025.
//

import SwiftUI

struct RatingView: View {
    let rating: Double
    
    var body: some View {
        HStack(spacing: 2) {
            Image(systemName: Assets.Icons.star)
                .foregroundColor(Assets.Colors.Tags.rating)
            
            Text(String(format: "%.1f", rating))
                .font(.caption2.bold())
        }
    }
}
