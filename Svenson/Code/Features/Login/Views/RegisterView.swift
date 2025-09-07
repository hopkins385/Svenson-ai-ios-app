//
//  RegisterView.swift
//  Svenson
//
//  Created by Sven Stadhouders on 06.01.24.
//

import SwiftUI

struct RegisterView: View {
    @StateObject var vm: LoginViewModel = LoginViewModel()
    
    var body: some View {
        VStack(alignment: .leading) {                       
            Heading(title: "Create Account", subtitle: "Just a view clicks")
                .padding(.bottom, 30)
            
            /*
             GoogleButton(label: "Register with Google", action: {})
            HorizontalOrLine()
             */
            
            InputField(placeholder: "Name", value: $vm.name)
            
            InputField(placeholder: "Email", value: $vm.email)
            
            PasswordField(placeholder: "Password", value: $vm.password)
            
            CheckboxField(label: "I accept the Terms and Conditions", value: $vm.termsAccepted)
                .padding(.top)
            
            PrimaryButton(title: "Register") {
                Task {
                    await vm.handleRegister()
                }
            }
            .padding(.top, 30)
            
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
    RegisterView()
}
