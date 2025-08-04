//
//  Restaurant_Menu_AppApp.swift
//  Restaurant Menu App
//
//  Created by Ahmed Elmemy on 04/08/2025.
//

import SwiftUI

@main
struct Restaurant_Menu_AppApp: App {
    private let diContainer = AppDIContainer()

    var body: some Scene {
        WindowGroup {
            diContainer
                .makeMenuDIContainer()
                .makeMenuView()
                .preferredColorScheme(.light)
        }
    }
}
