//
//  SvensonApp.swift
//  Svenson
//
//  Created by Sven Stadhouders on 26.12.23.
//

import SwiftUI
import GoogleSignIn

@main
struct SvensonApp: App {
    
    init() {        
        let appearance = UINavigationBarAppearance()
        appearance.configureWithTransparentBackground()
        appearance.largeTitleTextAttributes = [.font: UIFont(name: "Poppins Bold", size: 34)!]
        appearance.titleTextAttributes = [.font: UIFont(name: "Poppins Bold", size: 20)!]
        UINavigationBar.appearance().standardAppearance = appearance
        UINavigationBar.appearance().compactAppearance = appearance
        // UINavigationBar.appearance().scrollEdgeAppearance = appearance
    }
    
    var body: some Scene {
        WindowGroup {
            ContentView()
                .onOpenURL { url in
                  GIDSignIn.sharedInstance.handle(url)
                }
                /*.onAppear {
                  GIDSignIn.sharedInstance.restorePreviousSignIn { user, error in
                    // Check if `user` exists; otherwise, do something with `error`
                  }
                }*/
        }
    }
}
