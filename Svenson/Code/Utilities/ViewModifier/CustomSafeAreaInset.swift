//
//  CustomSafeAreaInset.swift
//  Svenson
//
//  Created by Sven Stadhouders on 03.01.24.
//

import SwiftUI

struct CustomSafeAreaInset: ViewModifier {
    var height: CGFloat?
    
    func body(content: Content) -> some View {
        content
            .safeAreaInset(edge: .top, alignment: .center, spacing: 0) {
                Color.clear
                    .frame(height: height ?? 0)
                    .background(Material.bar)
            }
    }
}

extension View {
    func customSafeAreaInset(height: CGFloat? = nil) -> some View {
        modifier(CustomSafeAreaInset(height: height))
    }
}
