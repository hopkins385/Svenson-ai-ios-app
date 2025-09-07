//
//  UserProfileSettings.swift
//  Svenson
//
//  Created by Sven Stadhouders on 07.01.24.
//

import SwiftUI

struct UserProfileSettings: View {
    var user: User
    var deleteAction: () -> Void
    
    @Environment(\.presentationMode) var presentationMode: Binding<PresentationMode>
    @State var showConfirmationAlert: Bool = false
    
    var body: some View {
        VStack {
            List {
                Section {
                    Button("Delete Account") {
                        showConfirmationAlert = true
                    }
                    .foregroundStyle(.red500)
                } header: {
                    Text("Account Settings")
                }
            }
            .scrollDisabled(true)
            .scrollContentBackground(.hidden)
        }
        .alert("Do you really want to delete your account?", isPresented: $showConfirmationAlert, actions: {
            Button("OK") {
                presentationMode.wrappedValue.dismiss()
                deleteAction()
            }
        })
        .background(Color.background)
        .navigationTitle("Settings")
        
    }
}

#Preview {
    NavigationStack {
        UserProfileSettings(
            user: User(id: UUID().uuidString, name: "Test", firstName: "fn", lastName: "ln", email: "mail"),
            deleteAction: {}
        )
    }
}
