//
//  ErrorView.swift
//  Restaurant Menu App
//
//  Created by Ahmed Elmemy on 04/08/2025.
//
import SwiftUI

struct ErrorView: View {
    let error: Error
    let retryAction: () -> Void
    
    var body: some View {
        VStack(spacing: 20) {
            if (error as NSError).code == -1 {
                Image(systemName: Assets.Icons.wifiSlash)
                    .font(.system(size: 50))
                    .foregroundColor(Assets.Colors.Tags.offline)
                Text(Localizable.noInternet)
                    .font(.title2.bold())
                Text(Localizable.firstTimeInternetRequired)
                    .font(.subheadline)
                    .foregroundColor(Assets.Colors.secondaryText)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal)
            } else {
                Image(systemName: Assets.Icons.warning)
                    .font(.system(size: 50))
                    .foregroundColor(.red)
                Text(Localizable.errorLoadingMenu)
                    .font(.title2.bold())
                Text(error.localizedDescription)
                    .font(.subheadline)
                    .foregroundColor(Assets.Colors.secondaryText)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal)
            }
            
            Button(action: retryAction) {
                Label(Localizable.retry, systemImage: Assets.Icons.retry)
                    .font(.headline)
                    .padding(.horizontal, 24)
                    .padding(.vertical, 12)
            }
            .buttonStyle(.borderedProminent)
            .tint(Assets.Colors.accent)
            .shadow(color: Assets.Colors.accent.opacity(0.2), radius: 10, y: 5)
        }
        .padding()
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Assets.Colors.background)
    }
}
