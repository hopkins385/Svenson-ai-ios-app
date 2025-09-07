//
//  LoginService.swift
//  Svenson
//
//  Created by Sven Stadhouders on 06.01.24.
//

import Foundation

class LoginService {
    
    func login(request: LoginRequest) async throws -> LoginResponse {
        let data = try? JSONEncoder().encode(request)
        return try await ApiManager.shared.fetchNotGuarded("/auth/login", method: "POST", body: data) as LoginResponse
    }
    
    func register(request: RegisterRequest) async throws -> RegisterResponse {
        let data = try? JSONEncoder().encode(request)
        return try await ApiManager.shared.fetchNotGuarded("/auth/register", method: "POST", body: data) as RegisterResponse
    }
    
    func tokenLogin(request: TokenLoginRequest) async throws -> LoginResponse {
        let data = try? JSONEncoder().encode(request)
        return try await ApiManager.shared.fetchNotGuarded("/auth/tokenlogin", method: "POST", body: data) as LoginResponse
    }

}
