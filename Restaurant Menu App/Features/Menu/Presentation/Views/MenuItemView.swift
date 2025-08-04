//
//  MenuItemView.swift
//  Restaurant Menu App
//
//  Created by Ahmed Elmemy on 04/08/2025.
//
import SwiftUI

struct MenuItemView: View {
    let item: MenuItem
    
    var body: some View {
        HStack(alignment: .top, spacing: 12) {
            AsyncImage(url: item.imageURL) { phase in
                switch phase {
                case .success(let image):
                    image
                        .resizable()
                        .scaledToFill()
                        .frame(width: 80, height: 80)
                        .clipShape(RoundedRectangle(cornerRadius: 8))
                default:
                    Image(systemName: Assets.Icons.photo)
                        .frame(width: 80, height: 80)
                        .background(Color.gray.opacity(0.1))
                        .clipShape(RoundedRectangle(cornerRadius: 8))
                }
            }
            
            VStack(alignment: .leading, spacing: 4) {
                HStack {
                    Text(item.name)
                        .font(.headline)
                    
                    Spacer()
                    
                    Text(item.price, format: .currency(code: "USD"))
                        .font(.subheadline.bold())
                }
                
                Text(item.description)
                    .font(.subheadline)
                    .foregroundColor(Assets.Colors.secondaryText)
                    .lineLimit(2)
                
                HStack(spacing: 8) {
                    if item.isVegan {
                        TagView(text: Localizable.veganTag, color: Assets.Colors.Tags.vegan)
                    }
                    
                    if item.isHot {
                        TagView(text: Localizable.hotTag, color: Assets.Colors.Tags.hot)
                    }
                    
                    RatingView(rating: item.rating)
                    
                    if !item.isAvailable {
                        TagView(text: Localizable.unavailableTag, color: Assets.Colors.Tags.unavailable)
                    }
                }
            }
        }
        .padding(.vertical, 8)
    }
}
