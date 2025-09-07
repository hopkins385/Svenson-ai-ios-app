//
//  FetchStream.swift
//  Svenson
//
//  Created by Sven Stadhouders on 29.12.23.
//

import Foundation

final class FetchStreamManager {
    
    static var shared: FetchStreamManager = FetchStreamManager()
    
    func getChatCompletionStream (
        chatMessages: [ChatMessage],
        chatId: Chat.ID,
        allowRetry: Bool = true
    ) async throws -> URLSession.AsyncBytes {
        
        /// /v1/chat/01hjvap7rdq0adx0h737t7agcb
        var components = URLComponents()
        components.scheme = "https"
        components.host = "api.yourdomainhere.ai"
        // components.port = 80
        components.path = "/v1/chat/" + chatId
        
        guard NetworkMonitor.shared.isReachable == true,
              let url = components.url,
              let accessToken = Auth.shared.getAccessToken(),
              let request = try? makeRequest(url: url, chatMessages: chatMessages, accessToken: accessToken)
        else {
            throw NetworkError.noInternet
        }

        guard let (stream, response) = try? await URLSession.shared.bytes(for: request) else {
            throw NetworkError.noInternet
        }
        
        guard let httpResponse = response as? HTTPURLResponse else {
            throw NetworkError.invalidResponse

        }
        
        if httpResponse.status == .unauthorized {
            if allowRetry {
                _ = try await AuthManager.shared.refreshToken()
                return try await getChatCompletionStream(chatMessages: chatMessages, chatId: chatId, allowRetry: false)
            }

            throw AuthError.invalidToken
        }
        
        switch httpResponse.statusCode {
        case 200...299:
            break
        case 400...499:
            if httpResponse.status == .unprocessableEntity {
                throw NetworkError.unprocessable
            }
            throw NetworkError.badRequest
        case 500...599:
            throw NetworkError.serverError
        default:
            throw NetworkError.unknown
        }
            
       return stream
    }
        
    /// Make a URL request for the endpoint
    func makeRequest(url: URL, chatMessages: [ChatMessage], accessToken: String) throws -> URLRequest {
        
        let body = UpdateChatRequest(messages: chatMessages)
        
        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.httpBody = try JSONEncoder().encode(body)
        request.allHTTPHeaderFields = [
            "Content-Type": "application/json",
            "Authorization": "Bearer \(accessToken)"
        ]
        
        return request
    }

    /// Body
    struct UpdateChatRequest: Encodable {
      let messages: [ChatMessage]
    }
}
