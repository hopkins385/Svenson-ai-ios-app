//
//  LoginViewOld.swift
//  Svenson
//
//  Created by Sven Stadhouders on 27.12.23.
//

import SwiftUI

struct LoginViewOld: View {
    
    @State var email: String = ""
       
    @StateObject var vm: LoginViewModel = LoginViewModel()
    
    var body: some View {
            VStack {
                Grid {
                    GridRow {
                        Text("Login.Hero.Title".localized)
                            .font(.custom("Poppins Bold", size: 50, relativeTo: .largeTitle))
                            .foregroundStyle(.white)
                            .frame(maxWidth: 260, alignment: .leading)
                            .padding(EdgeInsets(top: 50, leading: 30, bottom: 50, trailing: 10))
                    }
                    .frame(maxWidth: .infinity, maxHeight: 250, alignment: .bottomLeading)
                    
                    GridRow(alignment: .top) {
                        VStack {
                            Text("Login.LoginButton.Title".localized)
                                .customFont(.title)
                                .foregroundStyle(.black.opacity(0.8))
                                .frame(maxWidth: .infinity, alignment: .leading)
                                .padding(10)

                            Text(vm.errorMessage).padding()
                            
                            TextField(
                                "Login.EmailField.Title".localized,
                                text: $vm.email
                            )
                            .customFont(.body)
                            .keyboardType(.emailAddress)
                            .autocapitalization(.none)
                            .autocorrectionDisabled()
                            .padding(20)
                            .overlay(BottomBorder().stroke(.purple.opacity(0.3), lineWidth: 2))
                            
                            SecureField(
                                "Login.PasswordField.Title".localized,
                                text: $vm.password
                            )
                            .customFont(.body)
                            .autocapitalization(.none)
                            .autocorrectionDisabled()
                            .padding(20)
                            .overlay(BottomBorder().stroke(.purple.opacity(0.3), lineWidth: 2))
                            
                            Spacer()
                            
                            PrimaryButton(
                                title: "Login.LoginButton.Title",
                                iconName: "arrow.right",
                                action: {
                                    Task { await vm.handleLogin() }
                                }
                            )
                            .frame(maxWidth: .infinity, alignment: .trailing)
                            
                            Spacer()
                            
                        }
                        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
                        .padding()
                    }
                    .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
                    .padding()
                    .background(.white)
                    .cornerRadius(20)
                    .edgesIgnoringSafeArea(.bottom)
                }
            }
            .defaultBackground()
            .overlay(content: {
                VStack {
                    ProgressView()
                }
                .padding(30)
                // .background(Color.white)
                // .clipShape(RoundedCorner(radius: 10.0))
                // .shadow(color: Color.gray.opacity(0.5), radius: 1)
                .opacity(vm.isLoading ? 1 : 0)
            })

    }
}

#Preview {
    LoginViewOld()
}
