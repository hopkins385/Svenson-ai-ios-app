//
//  LoginView.swift
//  Svenson
//
//  Created by Sven Stadhouders on 06.01.24.
//

import SwiftUI
import GoogleSignIn
import AuthenticationServices

struct LoginView: View {
    @StateObject var vm: LoginViewModel = LoginViewModel()
    
    private let bridge: BridgeVCView = BridgeVCView()
    
    var body: some View {
            VStack(alignment: .leading) {
                
                Heading(title: "Login.Heading.Title".localized, subtitle: "Login.Heading.Subtitle".localized)
                    .padding(.bottom, 30)
                
                GoogleButton(label: "Login.GoogleButton.Label".localized) {
                    Task {
                        await vm.handleGoogleSignIn(bridgeVc: bridge.vc)
                    }
                }
                .addBridgeVC(bridge)
                
                SignInWithAppleButton(onRequest: vm.configureAppleSignIn, onCompletion: vm.handleAppleSignIn)
                    .signInWithAppleButtonStyle(.white)
                    .frame(maxWidth: .infinity, maxHeight: 50)
                    .shadow(color: .gray.opacity(0.5), radius: 2, x: 0, y: 2)
                    .overlay {
                        RoundedRectangle(cornerRadius: 8)
                            .stroke(.slate300, lineWidth: 1)
                        
                    }
                    .padding(.top, 10)
                
                HorizontalOrLine()
                
                InputField(placeholder: "Email", value: $vm.email)
                
                PasswordField(placeholder: "Password".localized, value: $vm.password)
                
                PrimaryButton(title: "Login".localized) {
                    Task {
                        await vm.handleLogin()
                    }
                }
                .padding(.top, 30)
                
                VStack(alignment: .center) {
                    Text("Don't have an Account? Sign Up")
                }
                .frame(maxWidth: .infinity)
                .padding(.top, 40)
                
            }
            .alert(isPresented: $vm.showAlert) {
                Alert(
                title: Text(vm.errorMessage)
                )
            }
            .padding(30)
    }
    
}

#Preview {
    LoginView()
        // .background(Color.background)
}
