//
//  NetworkManager.swift
//  Svenson
//
//  Created by Sven Stadhouders on 01.01.24.
//

import Foundation

class ApiManager: ObservableObject {
    
    static let shared: ApiManager = ApiManager()
    
    func fetchGuarded<T: Decodable>(_ endpoint: String, method: String, body: Data? = nil, allowRetry: Bool = true) async throws -> T {
                              
        let request = try await self.authorizedRequest(endpoint: endpoint, method: method, body: body)
        let (data, urlResponse) = try await URLSession.shared.data(for: request)

        guard let httpResponse = urlResponse as? HTTPURLResponse else {
            throw NetworkError.invalidResponse
        }
                    
        if httpResponse.status == .unauthorized {
            if allowRetry {
                _ = try await AuthManager.shared.refreshToken()
                return try await fetchGuarded(endpoint, method: method, body: body, allowRetry: false)
            }

            throw AuthError.invalidToken
        }
        
        try checkHttpResponse(httpResponse, data: data)
        
        let decoder = JSONDecoder()
        let response = try decoder.decode(T.self, from: data)

        return response
    }
    
    func fetchNotGuarded<T: Decodable>(_ endpoint: String, method: String, body: Data? = nil) async throws -> T {
                              
        let request = try await self.notAuthorizedRequest(endpoint: endpoint, method: method, body: body)
        let (data, urlResponse) = try await URLSession.shared.data(for: request)

        guard let httpResponse = urlResponse as? HTTPURLResponse else {
            throw NetworkError.invalidResponse
        }
        
        if httpResponse.status == .unprocessableEntity {
            let message = self.getUnprocessableError(data: data)
            throw UnprocessableError(message)
        }
        
        try checkHttpResponse(httpResponse, data: data)
        
        let decoder = JSONDecoder()
        let response = try decoder.decode(T.self, from: data)

        return response
    }
    
    private func getUrlFor(endpoint: String) throws -> URL {
        var components = URLComponents()
        components.scheme = "https"
        components.host = "api.yourdomainhere.ai"
        // components.port = 80
        components.path = "/v1" + endpoint
        
        guard let url = components.url else {
            throw NetworkError.invalidURL
        }
        
        return url
    }
    
    private func authorizedRequest(endpoint: String, method: String, body: Data?) async throws -> URLRequest {
        
        if NetworkMonitor.shared.isReachable != true {
            throw NetworkError.noInternet
        }
        
        let url = try getUrlFor(endpoint: endpoint)
        
        guard let accessToken = try await AuthManager.shared.validToken() else {
            throw AuthError.unauthorized
        }
        
        var request = URLRequest(url: url)
        request.httpMethod = method
        request.httpBody = body
        request.allHTTPHeaderFields = [
            "Content-Type": "application/json",
            "Authorization": "Bearer \(accessToken)"
        ]
        
        return request
    }
    
    private func notAuthorizedRequest(endpoint: String, method: String, body: Data?) async throws -> URLRequest {
        
        if NetworkMonitor.shared.isReachable != true {
            throw NetworkError.noInternet
        }
        
        let url = try getUrlFor(endpoint: endpoint)
        
        var request = URLRequest(url: url)
        request.httpMethod = method
        request.httpBody = body
        request.allHTTPHeaderFields = [
            "Content-Type": "application/json"
        ]
        
        return request
    }
    
    private func checkHttpResponse(_ httpResponse: HTTPURLResponse, data: Data? = nil) throws {
        switch httpResponse.statusCode {
        case 200...299:
            break
        case 400...499:
            throw NetworkError.badRequest
        case 500...599:
            throw NetworkError.serverError
        default:
            throw NetworkError.unknown
        }
    }
        
    func getRefreshedTokens(_ refreshToken: String) async throws -> JWTokens {
        var components = URLComponents()
        components.scheme = "https"
        components.host = "api.yourdomainhere.ai"
        // components.port = 80
        components.path = "/v1/auth/refresh"
        
        guard let url = components.url else {
            throw NetworkError.invalidURL
        }
        
        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.allHTTPHeaderFields = [
            "Content-Type": "application/json",
            "Authorization": "Bearer \(refreshToken)"
        ]
        
        let (data, res) = try await URLSession.shared.data(for: request)
        
        guard let response = res as? HTTPURLResponse, response.status == .created else {
            throw NetworkError.invalidResponse
        }
        
        do {
            let decoder = JSONDecoder()
            let jsonResponse = try decoder.decode(RefreshTokensResponse.self, from: data)
            return jsonResponse.data
        } catch {
            throw NetworkError.jsonDecodingIssue
        }
    }
    
    private func getUnprocessableError(data: Data?) -> String? {
        guard let data = data else { return nil }
        let errorResponse = try? JSONDecoder().decode(UnprocessableResponse.self, from: data)
        let error = errorResponse?.message.first?.description
        return error
    }

}

struct UnprocessableError: LocalizedError {
    let description: String?
    
    init(_ description: String?) {
        self.description = description
    }
    
    var errorDescription: String? {
        description
    }
}

struct UnprocessableResponse: Decodable {
    let message: [String]
    let error: String
    let statusCode: Int
}

enum NetworkError: LocalizedError {
    case invalidURL
    case invalidResponse
    case jsonDecodingIssue
    case noInternet
    case badRequest
    case unprocessable
    case serverError
    case unknown
    
    var errorDescription: String? {
        switch self {
        case .invalidURL:
            return "Error.Network.Url".localized
        case .invalidResponse:
            return "Error.Network.Response".localized
        case .jsonDecodingIssue:
            return "Error.Network.JsonDecoding".localized
        case .noInternet:
            return "Error.Network.Connection".localized
        case .badRequest:
            return "Error.Network.BadRequest".localized
        case .unprocessable:
            return "Error.Network.Unprocessable".localized
        case .serverError:
            return "Error.Network.ServerError".localized
        case .unknown:
            return "Error.Network.Unknown".localized
        }
    }
}
