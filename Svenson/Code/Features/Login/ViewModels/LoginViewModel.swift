//
//  LoginViewModel.swift
//  Svenson
//
//  Created by Sven Stadhouders on 26.12.23.
//

import Foundation
import GoogleSignIn
import AuthenticationServices

class LoginViewModel: ObservableObject {

    @Published var name: String = ""
    @Published var email: String = ""
    @Published var password: String = ""
    @Published var termsAccepted: Bool = false
    @Published var errorMessage: String = ""
    @Published var showAlert: Bool = false
    @Published var isLoading: Bool = false
    
    private let loginService: LoginService = LoginService()
    
    private let deviceId: String?
    
    init() {
        self.deviceId = UIDevice.current.identifierForVendor?.uuidString
        print(self.deviceId as Any)
    }

    @MainActor func handleLogin() async {
        self.isLoading = true
        do {
            let loginResponse = try await loginService.login(request: LoginRequest(email: self.email, password: self.password))
            Auth.shared.setCredentials(
                accessToken: loginResponse.data.accessToken,
                refreshToken: loginResponse.data.refreshToken
            )
        } catch {
            self.errorMessage = "Error.Auth.EmailOrPassword".localized
            self.showAlert = true
        }
        self.isLoading = false
    }
    
    @MainActor func handleRegister() async {
        self.isLoading = true
        do {
            _ = try await loginService.register(request: RegisterRequest(name: self.name, email: self.email, password: self.password, termsAndConditions: self.termsAccepted))
            // TODO: display confirm email info
        } catch let err as UnprocessableError {
            self.errorMessage = err.localizedDescription
            self.showAlert = true
        } catch let networkError as NetworkError {
            
            switch networkError {
            case .badRequest:
                self.errorMessage = "Account already in use"
            default:
                self.errorMessage = networkError.localizedDescription
            }
            self.showAlert = true
            
        } catch let err {
            self.errorMessage = err.localizedDescription
            self.showAlert = true
        }
        self.isLoading = false
    }
    
    @MainActor func handleGoogleSignIn(bridgeVc: UIViewController) async {
        do {
            let signInResult = try await GIDSignIn.sharedInstance.signIn(withPresenting: bridgeVc)
            let user = try await signInResult.user.refreshTokensIfNeeded()
            guard let idToken = user.idToken?.tokenString else {
                throw AuthError.invalidToken
            }
            guard let deviceId = self.deviceId else {
                // TODO: Error handling
                return
            }
            self.isLoading = true
            let loginResponse = try await loginService.tokenLogin(request: TokenLoginRequest(provider: "google", deviceId: deviceId, idToken: idToken))
            Auth.shared.setCredentials(
                accessToken: loginResponse.data.accessToken,
                refreshToken: loginResponse.data.refreshToken
            )
        } catch let err {
            print(err)
            // TODO: error handling
            // self.errorMessage = err.localizedDescription
            // self.showAlert = true           
        }
        self.isLoading = false
    }
    
    @MainActor private func appleLogin(appleUser: AppleUser) async {
        do {
            self.isLoading = true
            guard let deviceId = self.deviceId else {
                // TODO: Error handling
                return
            }
            let loginResponse = try await loginService.tokenLogin(request: TokenLoginRequest(provider: "apple", deviceId: deviceId, idToken: appleUser.identityToken, username: "\(appleUser.firstName) \(appleUser.lastName)"))
            Auth.shared.setCredentials(
                accessToken: loginResponse.data.accessToken,
                refreshToken: loginResponse.data.refreshToken
            )
        } catch let err as UnprocessableError {
            self.isLoading = false
            print(err.localizedDescription)
        } catch let err {
            self.isLoading = false
            print(err.localizedDescription)
        }
        self.isLoading = false
    }
    
    func configureAppleSignIn(_ request: ASAuthorizationAppleIDRequest) {
        request.requestedScopes = [.fullName, .email]
    }
    
    func handleAppleSignIn(_ authResult: Result<ASAuthorization, Error>) {
        switch authResult {
        case .success(let auth):
            switch auth.credential {
            case let appleIdCredentials as ASAuthorizationAppleIDCredential:
                guard let appleUser = Self.getAppleUser(appleIdCredentials) else {
                    return
                }
                
                Task {
                    await appleLogin(appleUser: appleUser)
                }

            default:
                print(auth.credential)
            }
        case .failure(let error):
            print("error", error)
        }
    }
        
    private static func getAppleUser(_ appleIdCredentials: ASAuthorizationAppleIDCredential) -> AppleUser? {
        if let appleUser = AppleUser(credentials: appleIdCredentials) {
            
            let appleUserData = try? JSONEncoder().encode(appleUser)
            UserDefaults.standard.setValue(appleUserData, forKey: appleUser.userId) // TODO: SECURITY! store user in keychain!
            print("saved apple user", appleUser)
            return appleUser
            
        } else {
            print("try to get user from user-defaults:")
            guard
                let appleUserData = UserDefaults.standard.data(forKey: appleIdCredentials.user),
                let appleUser = try? JSONDecoder().decode(AppleUser.self, from: appleUserData)
            else {
                print("user empty.")
                return nil
            }
            print("user is:", appleUser)
            return appleUser
        }
    }

    struct AppleUser: Codable {
        let identityToken: String
        let userId: String
        let firstName: String
        let lastName: String
        let email: String
        
        init?(credentials: ASAuthorizationAppleIDCredential) {
            guard
                let identityToken = credentials.identityToken,
                let firstName = credentials.fullName?.givenName,
                let lastName = credentials.fullName?.familyName,
                let email = credentials.email
            else { return nil }
            
            self.identityToken = String(data: identityToken, encoding: .utf8) ?? ""
            self.userId = credentials.user
            self.firstName = firstName
            self.lastName = lastName
            self.email = email
        }
    }
    
    
}
