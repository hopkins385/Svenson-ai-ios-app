//
//  Auth.swift
//  Svenson
//
//  Created by Sven Stadhouders on 26.12.23.
//

import Foundation
import SimpleKeychain
import GoogleSignIn

final class Auth: ObservableObject {
    
    @Published var isAuthenticated: Bool = false
    
    static let shared: Auth = Auth()
    
    private let keychain: SimpleKeychain = SimpleKeychain()
    
    private init() {
        DispatchQueue.main.async {
            self.isAuthenticated = self.hasAccessToken()
        }
    }
    
    func setCredentials(accessToken: String, refreshToken: String) {
        do {
            try keychain.set(accessToken, forKey: KeychainKey.accessToken.rawValue)
            try keychain.set(refreshToken, forKey: KeychainKey.refreshToken.rawValue)
            DispatchQueue.main.async {
                self.isAuthenticated = true
            }
        } catch {
            DispatchQueue.main.async {
                self.isAuthenticated = false
            }
            return
        }
    }
    
    func getCredentials() -> Credentials {
        return Credentials(
            accessToken: try? keychain.string(forKey: KeychainKey.accessToken.rawValue),
            refreshToken: try? keychain.string(forKey: KeychainKey.refreshToken.rawValue)
        )
    }
    
    func hasAccessToken() -> Bool {
        return getCredentials().accessToken != nil
    }
    
    func getAccessToken() -> String? {
        return getCredentials().accessToken
    }
    
    func getRefreshToken() -> String? {
        return getCredentials().refreshToken
    }
    
    func logout() {
        try? keychain.deleteItem(forKey: KeychainKey.accessToken.rawValue)
        try? keychain.deleteItem(forKey: KeychainKey.refreshToken.rawValue)
        GIDSignIn.sharedInstance.signOut()
        DispatchQueue.main.async {
            self.isAuthenticated = false
        }
    }
}
