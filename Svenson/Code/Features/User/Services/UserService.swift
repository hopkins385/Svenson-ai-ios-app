//
//  UserService.swift
//  Svenson
//
//  Created by Sven Stadhouders on 31.12.23.
//

import Foundation

class UserService {    
    
    func getUser() async throws -> User {
        return try await ApiManager.shared.fetchGuarded("/user/me", method: "GET")
    }
    
    func updateUser() {
        //
    }
    
    func deleteUser(userId: String) async throws -> DeleteUserResponse {
        return try await ApiManager.shared.fetchGuarded("/user/\(userId)", method: "DELETE")
    }
}
