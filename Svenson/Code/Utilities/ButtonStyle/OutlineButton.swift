//
//  ButtonStyle.swift
//  Svenson
//
//  Created by Sven Stadhouders on 27.12.23.
//

import SwiftUI

struct OutlineButton: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration
            .label
            .foregroundColor(.accentColor)
            .padding(.horizontal, 30)
            .padding(.vertical)
            .background(
                RoundedRectangle(
                    cornerRadius: 8,
                    style: .continuous
                ).stroke(Color.accentColor)
            )
    }
}

extension View {
    func outlineButton() -> some View {
        buttonStyle(OutlineButton())
    }
}

#Preview {
    Button("Hello World") {}
    .accentColor(.purple)
    .outlineButton()
}
