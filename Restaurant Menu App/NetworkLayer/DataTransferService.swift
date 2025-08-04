//
//  DataTransferService.swift
//  Restaurant Menu App
//
//  Created by Ahmed Elmemy on 04/08/2025.
//

import Foundation

// MARK: - DataTransferService Protocol

protocol DataTransferService {
    func request<T: Decodable>(
        with endpoint: APIEndpoint<T>
    ) async throws -> T
}

// MARK: - DefaultDataTransferService

final class DefaultDataTransferService: DataTransferService {
    private let networkService: NetworkService
    
    init(with networkService: NetworkService) {
        self.networkService = networkService
    }
    
    func request<T: Decodable>(
        with endpoint: APIEndpoint<T>
    ) async throws -> T {
        let data = try await networkService.request(endpoint: endpoint)
        return try JSONDecoder().decode(T.self, from: data)
    }
}

// MARK: - NetworkService Protocol

protocol NetworkService {
    func request(endpoint: Requestable) async throws -> Data
}

// MARK: - API Config

protocol NetworkConfigurable {
    var baseURL: URL { get }
    var headers: [String: String]? { get }
    var queryParameters: [String: String]? { get }
}

struct ApiDataNetworkConfig: NetworkConfigurable {
    var baseURL: URL
    var headers: [String: String]?
    var queryParameters: [String: String]?

    init(baseURL: URL, headers: [String: String]? = nil, queryParameters: [String: String]? = nil) {
        self.baseURL = baseURL
        self.headers = headers
        self.queryParameters = queryParameters
    }
}

// MARK: - DefaultNetworkService

final class DefaultNetworkService: NetworkService {
    private let config: ApiDataNetworkConfig
    
    init(config: ApiDataNetworkConfig) {
        self.config = config
    }
    
    func request(endpoint: Requestable) async throws -> Data {
        let urlRequest = try endpoint.urlRequest(with: config)
        let (data, response) = try await URLSession.shared.data(for: urlRequest)
        
        guard let httpResponse = response as? HTTPURLResponse else {
            throw NetworkError.invalidResponse
        }
        
        guard (200...299).contains(httpResponse.statusCode) else {
            throw NetworkError.httpError(statusCode: httpResponse.statusCode)
        }
        
        return data
    }
}

// MARK: - Network Errors

enum NetworkError: Error {
    case invalidResponse
    case httpError(statusCode: Int)
    case invalidURL
}

// MARK: - Requestable Protocol

protocol Requestable {
    var path: String { get }
    var method: HTTPMethod { get }
    var headers: [String: String] { get }
    var queryParameters: [String: String] { get }
    
    func urlRequest(with config: ApiDataNetworkConfig) throws -> URLRequest
}

// MARK: - HTTP Method

enum HTTPMethod: String {
    case get = "GET"
    case post = "POST"
    case put = "PUT"
    case patch = "PATCH"
    case delete = "DELETE"
}

// MARK: - APIEndpoint

struct APIEndpoint<T: Decodable>: Requestable {
    let path: String
    let method: HTTPMethod
    let headers: [String: String]
    let queryParameters: [String: String]
    
    init(
        path: String,
        method: HTTPMethod = .get,
        headers: [String: String] = [:],
        queryParameters: [String: String] = [:]
    ) {
        self.path = path
        self.method = method
        self.headers = headers
        self.queryParameters = queryParameters
    }
    
    func urlRequest(with config: ApiDataNetworkConfig) throws -> URLRequest {
        var urlComponents = URLComponents(url: config.baseURL, resolvingAgainstBaseURL: true)
        urlComponents?.path += path
        
        // Combine query parameters
        var allQueryParameters = config.queryParameters ?? [:]
        queryParameters.forEach { allQueryParameters[$0.key] = $0.value }
        
        if !allQueryParameters.isEmpty {
            urlComponents?.queryItems = allQueryParameters.map {
                URLQueryItem(name: $0.key, value: $0.value)
            }
        }
        
        guard let url = urlComponents?.url else {
            throw NetworkError.invalidURL
        }
        
        var request = URLRequest(url: url)
        request.httpMethod = method.rawValue
        
        // Combine headers
        config.headers?.forEach {
            request.setValue($0.value, forHTTPHeaderField: $0.key)
        }
        headers.forEach {
            request.setValue($0.value, forHTTPHeaderField: $0.key)
        }
        
        return request
    }
}
