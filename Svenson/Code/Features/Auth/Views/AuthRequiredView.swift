//
//  AuthRequiredView.swift
//  Svenson
//
//  Created by Sven Stadhouders on 07.01.24.
//

import SwiftUI

struct AuthRequiredView: View {
    let title: String
    let subtitle: String
    @State var showSheet_1: Bool = false
    @State var showSheet_2: Bool = false
    
    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            Heading(title: title, subtitle: subtitle)
                .padding(.bottom, 30)
                .padding(.top, 160)
            
            AuthButton(action: {
                showSheet_1 = true
            }, label: "Register".localized, iconName: nil)
            
            HorizontalOrLine()
            
            AuthButton(action: {
                showSheet_2 = true
            }, label: "Sign in".localized, iconName: nil)
            
            Spacer()
            
        }
        .sheet(isPresented: $showSheet_1, content: {
            RegisterView()
        })
        .sheet(isPresented: $showSheet_2, content: {
            LoginView()
        })
        .padding(.horizontal, 30)
        .background(Color.background)
        
    }
}

#Preview {
    AuthRequiredView(title: "Title goes here", subtitle: "Subtitle goes here")
}
