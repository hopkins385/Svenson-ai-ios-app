//
//  RootScreen.swift
//  Svenson
//
//  Created by Sven Stadhouders on 26.12.23.
//

import SwiftUI

struct RootView: View {
    @EnvironmentObject var auth: Auth
    
    var body: some View {
        Text("This view is temporarily disabled. Got To Home View")
        /*if auth.isAuthenticated {
            HomeView()
        } else {
            LoginView()
        }*/
    }

}

#Preview {
    RootView()
        // .environmentObject(Auth.shared)
    
}
