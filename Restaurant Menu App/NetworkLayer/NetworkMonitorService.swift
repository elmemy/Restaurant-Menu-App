//
//  NetworkMonitorService.swift
//  Restaurant Menu App
//
//  Created by Ahmed Elmemy on 04/08/2025.
//

import Combine
import Network

protocol NetworkMonitorService {
    var networkStatus: AnyPublisher<Bool, Never> { get }
    var isConnected: Bool { get }
}

final class DefaultNetworkMonitorService: NetworkMonitorService {
    private let monitor: NWPathMonitor
    private let queue = DispatchQueue(label: "NetworkMonitor")
    private let subject: CurrentValueSubject<Bool, Never>
    
    var networkStatus: AnyPublisher<Bool, Never> {
        subject.eraseToAnyPublisher()
    }
    
    var isConnected: Bool {
        subject.value
    }
    
    init() {
        self.monitor = NWPathMonitor()
        self.subject = CurrentValueSubject<Bool, Never>(false)
        
        monitor.pathUpdateHandler = { [weak self] path in
            DispatchQueue.main.async {
                self?.subject.send(path.status == .satisfied)
            }
        }
        
        monitor.start(queue: queue)
    }
    
    deinit {
        monitor.cancel()
    }
}
