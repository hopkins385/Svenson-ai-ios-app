//
//  ContentView.swift
//  Svenson
//
//  Created by Sven Stadhouders on 26.12.23.
//

import SwiftUI

struct ContentView: View { 
    var body: some View {
        ZStack {
            MainTabViewSimple()
                .environmentObject(NetworkMonitor.shared)
                .environmentObject(Auth.shared)
                .environmentObject(ApiManager.shared)
                .environmentObject(GlobalStates.shared)
        }
    }
}

extension UIViewController {
    func setStatusBarStyle(_ style: UIStatusBarStyle) {
        if let statusBar = UIApplication.shared.value(forKey: "statusBar") as? UIView {
            statusBar.backgroundColor = style == .lightContent ? UIColor.black : .white
            statusBar.setValue(style == .lightContent ? UIColor.white : .black, forKey: "foregroundColor")
        }
    }
}

#Preview {
    ContentView()
}
