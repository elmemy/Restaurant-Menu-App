//
//  OfflineBanner.swift
//  Restaurant Menu App
//
//  Created by Ahmed Elmemy on 04/08/2025.
//

import SwiftUI

struct OfflineBanner: View {
    @State private var isVisible = true
    var autoDismiss: Bool = true
    var dismissAfter: TimeInterval = 3.0
    
    var body: some View {
        if isVisible {
            HStack {
                Image(systemName: Assets.Icons.wifiSlash)
                Text(Localizable.offlineMode)
                    .font(.caption)
            }
            .padding(8)
            .background(Assets.Colors.Tags.offline.opacity(0.2))
            .foregroundColor(Assets.Colors.Tags.offline)
            .clipShape(Capsule())
            .padding(.bottom)
            .transition(.move(edge: .bottom))
            .onAppear {
                if autoDismiss {
                    DispatchQueue.main.asyncAfter(deadline: .now() + dismissAfter) {
                        withAnimation(.easeInOut) {
                            isVisible = false
                        }
                    }
                }
            }
        }
    }
}
