//
//  AppDIContainer.swift.swift
//  Restaurant Menu App
//
//  Created by Ahmed Elmemy on 04/08/2025.
//

import Foundation

final class AppDIContainer {
    lazy var appConfiguration = AppConfiguration()
    
    // MARK: - Network
    lazy var apiDataTransferService: DataTransferService = {
        let config = ApiDataNetworkConfig(
            baseURL: URL(string: appConfiguration.apiBaseURL)!,
            headers: [
                "X-Master-Key": appConfiguration.apiKey
            ]
        )
        
        let apiDataNetwork = DefaultNetworkService(config: config)
        return DefaultDataTransferService(with: apiDataNetwork)
    }()
    
    // MARK: - Storage
    lazy var localStorage: LocalFileStorage = {
        DefaultLocalFileStorage()
    }()
    
    // MARK: - DIContainers of scenes
    func makeMenuDIContainer() -> MenuDIContainer {
        let dependencies = MenuDIContainer.Dependencies(
            apiDataTransferService: apiDataTransferService,
            localStorage: localStorage
        )
        return MenuDIContainer(dependencies: dependencies)
    }
}

struct AppConfiguration {
    let apiBaseURL = "https://api.jsonbin.io/v3/b/6882874df7e7a370d1ed6cc1/"
    let apiKey = "$2a$10$gKGk.WhhPDqDbokEJkqkUucnE66bIZSSTGM31bo6SUkYjYbRD2Hf6"
}
