//
//  SideNavigationButton.swift
//  Svenson
//
//  Created by Sven Stadhouders on 28.12.23.
//

import SwiftUI

struct SideNavigationButton: View {
    
    var sideNavBarIsOpen: Bool
    
    var body: some View {
        RoundedButton(icon: sideNavBarIsOpen ? "xmark" : "line.horizontal.3")
            .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
            .padding()
            .onChange(of: sideNavBarIsOpen ) { newValue in
                if newValue {
                    UIApplication.shared.setStatusBarStyle(.lightContent, animated: true)
                } else {
                    UIApplication.shared.setStatusBarStyle(.darkContent, animated: true)
                }
            }
    }
}

/*#Preview {
    NavigationButton(sideNavBarIsOpen: false)
        .background(Color("Background"))
}*/
