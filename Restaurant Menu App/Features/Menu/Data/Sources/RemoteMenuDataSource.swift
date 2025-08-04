//
//  RemoteMenuDataSource.swift
//  Restaurant Menu App
//
//  Created by Ahmed Elmemy on 04/08/2025.
//

protocol RemoteMenuDataSource {
    func fetchMenu() async throws -> MenuResponseDTO
}

struct DefaultRemoteMenuDataSource: RemoteMenuDataSource {
    private let dataTransferService: DataTransferService
    
    init(dataTransferService: DataTransferService) {
        self.dataTransferService = dataTransferService
    }
    
    func fetchMenu() async throws -> MenuResponseDTO {
        let endpoint = APIEndpoint<MenuResponseDTO>(
            path: "latest",
            method: .get
        )
        return try await dataTransferService.request(with: endpoint)
    }
}
