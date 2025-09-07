//
//  UserViewModel.swift
//  Svenson
//
//  Created by Sven Stadhouders on 31.12.23.
//

import Foundation

@MainActor
class UserViewModel: ObservableObject {
    
    @Published var user: User
    @Published var errorMessage: String = ""
    @Published var isLoading: Bool = false
    @Published var shouldShowError: Bool = false
    
    private let defaultUser: User = User(id: UUID().uuidString, name: "Guest User", firstName: "Guset", lastName: "User", email: "guest@user.de")
    
    private let userService: UserService = UserService()
    
    init() {
        self.user = defaultUser
    }
    
    func initUserData() async {
        if !Auth.shared.isAuthenticated {
            self.user = defaultUser
            return
        }
        self.isLoading = true
        do {
            let user = try await userService.getUser()
            self.user = user
        } catch let error {
            self.shouldShowError = true
            self.errorMessage = error.localizedDescription
        }
        self.isLoading = false
    }
    
    func deleteAccount() async {
        self.isLoading = true
        do {
            _ = try await userService.deleteUser(userId: self.user.id)
            Auth.shared.logout()
            self.user = defaultUser
        } catch let err {
            print(err)
            self.shouldShowError = true
            self.errorMessage = err.localizedDescription
        }
        self.isLoading = false
    }
    
}
