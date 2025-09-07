//
//  DefaultBackground.swift
//  Svenson
//
//  Created by Sven Stadhouders on 29.12.23.
//

import SwiftUI

struct DefaultBackground: ViewModifier {
    func body(content: Content) -> some View {
        content
            .background(
                LinearGradient(gradient: Gradient(colors: [Color(hex: "17203A"), Color(hex: "17203A").opacity(0.9)]), startPoint: .topLeading, endPoint: .bottomTrailing)
                    .edgesIgnoringSafeArea(/*@START_MENU_TOKEN@*/.all/*@END_MENU_TOKEN@*/)
            )
    }
}
extension View {
    func defaultBackground() -> some View {
        modifier(DefaultBackground())
    }
}

struct LinearGradientColor: View {
    var body: some View {
        LinearGradient(gradient: Gradient(colors: [Color(hex: "17203A"), Color(hex: "17203A").opacity(0.9)]), startPoint: .topLeading, endPoint: .bottomTrailing)
            .edgesIgnoringSafeArea(/*@START_MENU_TOKEN@*/.all/*@END_MENU_TOKEN@*/)
    }
}
