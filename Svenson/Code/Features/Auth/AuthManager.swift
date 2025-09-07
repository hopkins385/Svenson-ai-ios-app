//
//  AuthManager.swift
//  Svenson
//
//  Created by Sven Stadhouders on 01.01.24.
//

import Foundation
import SimpleKeychain

actor AuthManager {
    
    static let shared: AuthManager = AuthManager()
    private let auth: Auth = Auth.shared
    
    private var refreshTask: Task<String, Error>?

    func validToken() async throws -> String? {
        if let handle = refreshTask {
            return try await handle.value
        }

        guard let token = auth.getAccessToken() else {
            throw AuthError.missingToken
        }

        if self.tokenNotExpired(token) {
            return token
        }

        return try await refreshToken()
    }

    func refreshToken() async throws -> String {
        if let refreshTask = refreshTask {
            return try await refreshTask.value
        }

        let task = Task { () throws -> String in
            defer { self.refreshTask = nil }
            
            guard let refreshToken = auth.getRefreshToken() else {
                throw AuthError.missingToken
            }
            
            guard let tokens = try? await ApiManager.shared.getRefreshedTokens(refreshToken) else {
                throw AuthError.missingToken
            }
            
            auth.setCredentials(accessToken: tokens.accessToken, refreshToken: tokens.refreshToken)
            
            print("successful refreshed tokens.")

            return tokens.accessToken
        }

        self.refreshTask = task

        return try await task.value
    }
    
    func tokenNotExpired(_ token: String) -> Bool {
        guard let token = self.decodeToken(token) else {
            return false
        }
        return token.isValid
    }
    
    func decodeToken(_ jwt: String) -> JWTokenDetails? {
        var payload64 = jwt.components(separatedBy: ".")[1]
        
        while payload64.count % 4 != 0 {
            payload64 += "="
        }
        
        let payloadData = Data(base64Encoded: payload64, options: .ignoreUnknownCharacters)!
        
        do {
            return try JSONDecoder().decode(JWTokenDetails.self, from: payloadData)
        } catch {
            return nil
        }
        
    }
}

enum AuthError: LocalizedError {
    case missingToken
    case invalidToken
    case unauthorized
    
    var errorDescription: String? {
        switch self {
        case .missingToken:
            return "Error.Auth.MissingToken".localized
        case .invalidToken:
            return "Error.Auth.InvalidToken".localized
        case .unauthorized:
            return "Error.Auth.Unauthorized".localized
        }
    }
}

struct RefreshTokensResponse: Decodable {
    let data: JWTokens
}

struct JWTokens: Decodable {
    let accessToken: String
    let refreshToken: String
}

struct JWTokenDetails: Decodable {
    let sub: String
    let username: String
    let iat: TimeInterval
    let exp: TimeInterval
    
    var isValid: Bool {
        let expDate = Date(timeIntervalSince1970: TimeInterval(exp))
        return expDate.compare(Date()) == .orderedDescending
    }
    
}
