//
//  MenuDIContainer.swift
//  Restaurant Menu App
//
//  Created by Ahmed Elmemy on 04/08/2025.
//

final class MenuDIContainer {
    struct Dependencies {
        let apiDataTransferService: DataTransferService
        let localStorage: LocalFileStorage
    }
    
    private let dependencies: Dependencies
    
    init(dependencies: Dependencies) {
        self.dependencies = dependencies
    }
    
    // MARK: - Use Cases
    func makeFetchMenuUseCase() -> FetchMenuUseCase {
        DefaultFetchMenuUseCase(menuRepository: makeMenuRepository())
    }
    
    // MARK: - Repositories
    func makeMenuRepository() -> MenuRepository {
        FileMenuRepository(
            remoteDataSource: makeRemoteMenuDataSource(),
            localStorage: dependencies.localStorage,
            networkMonitor: makeNetworkMonitorService()
        )
    }
    
    // MARK: - Data Sources
    func makeRemoteMenuDataSource() -> RemoteMenuDataSource {
        DefaultRemoteMenuDataSource(dataTransferService: dependencies.apiDataTransferService)
    }
    
    // MARK: - Services
    func makeNetworkMonitorService() -> NetworkMonitorService {
        DefaultNetworkMonitorService()
    }
    
    // MARK: - View Models
    func makeMenuViewModel() -> MenuViewModel {
        MenuViewModel(
            fetchMenuUseCase: makeFetchMenuUseCase(),
            networkMonitor: makeNetworkMonitorService()
        )
    }
    
    // MARK: - Views
    func makeMenuView() -> MenuView {
        MenuView(viewModel: self.makeMenuViewModel())
    }
}
