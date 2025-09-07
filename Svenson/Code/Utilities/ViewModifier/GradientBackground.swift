//
//  Background.swift
//  SwiftUIBlueprint
//
//  Created by Sven Stadhouders on 27.12.23.
//

import SwiftUI

struct GradientBackground: ViewModifier {
    var from: Color
    var to: Color
    
    func body(content: Content) -> some View {
        content
            .background(
                LinearGradient(gradient: Gradient(colors: [from, to]), startPoint: .topLeading, endPoint: .bottomTrailing)
                    .edgesIgnoringSafeArea(/*@START_MENU_TOKEN@*/.all/*@END_MENU_TOKEN@*/)
            )
    }
}
extension View {
    func gradientBackground(from: Color, to: Color) -> some View {
        modifier(GradientBackground(from: from, to: to))
    }
}
