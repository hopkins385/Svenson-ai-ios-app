//
//  HideCustomTabBar.swift
//  Svenson
//
//  Created by Sven Stadhouders on 30.12.23.
//

import SwiftUI

struct HideCustomTabBar: ViewModifier {
    @Binding var showTabBar: Bool
    
    func body(content: Content) -> some View {
        content
            .onAppear {
                withAnimation(.spring(response: 0.5)) {
                    showTabBar = false
                }
            }
    }
}

/*extension View {
    func ShowCustomTabBar(showTabBar: Binding<Bool>) -> some View {
        modifier(ShowCustomTabBar(showTabBar: $showTabBar))
    }
}*/
