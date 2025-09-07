//
//  UserProfileView.swift
//  Svenson
//
//  Created by Sven Stadhouders on 31.12.23.
//

import SwiftUI

struct UserProfileView: View {
    @EnvironmentObject var auth: Auth
    
    @StateObject var vm: UserViewModel = UserViewModel()
    
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading) {
                    
                    if vm.isLoading {
                        UserProfileImageLoading()
                    } else {
                        UserPofileImage(username: vm.user.name, email: vm.user.email)
                    }

                    list
                        .frame(height: 600)

                }
                .padding()
                .frame(maxWidth: /*@START_MENU_TOKEN@*/.infinity/*@END_MENU_TOKEN@*/, maxHeight: .infinity)
            }
            .task {
                await vm.initUserData()
            }
            .background(Color.background)
            .navigationTitle("Profile")
            // .customSafeAreaInset()
        }
    }
    
    var list: some View {
        List {
            Section {
                Text("Subscription")
                NavigationLink {
                    //
                } label: {
                    Text("Data Controls")
                }
                if auth.isAuthenticated {
                    NavigationLink {
                        UserProfileSettings(user: vm.user, deleteAction: {
                            Task {
                                print("del acc")
                                await vm.deleteAccount()
                            }
                        })
                    } label: {
                        Text("Account Settings")
                    }
                }
            } header: {
                Text("Account")
            }
            
            Section {
                Text("Help")
                Text("Terms of Use")
                Text("Privacy Policy")
                HStack {
                    Text("Svenson.ai for iOS")
                    Spacer()
                    Text("1.2024.0 beta (1337)").foregroundStyle(.black).opacity(0.5)
                }
            } header: {
                Text("About")
            }
            
            if auth.isAuthenticated {
                Section {
                    Button("Logout") {
                        auth.logout()
                        Task {
                            await vm.initUserData()
                        }
                    }
                } header: {
                    Text("Session")
                }
            }
        }
        .scrollDisabled(true)
        .scrollContentBackground(.hidden)
        .padding(-20)
        .padding(.top, 20)
    }
}

#Preview {
    UserProfileView()
        .environmentObject(Auth.shared)
}
