//
//  FillButton.swift
//  Svenson
//
//  Created by Sven Stadhouders on 27.12.23.
//

import SwiftUI

struct FilledButton: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration
            .label
            .foregroundColor(.white)
            .padding(.horizontal, 30)
            .padding(.vertical)
            .background(configuration.isPressed ? Color.accentColor.opacity(0.8) : Color.accentColor)
            .cornerRadius(8)
    }
}

extension View {
    func filledButton() -> some View {
        buttonStyle(FilledButton())
    }
}

#Preview {
    Button("Hello World") {}
    .accentColor(.purple)
    .filledButton()
}
