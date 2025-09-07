//
//  PrimaryButton.swift
//  Svenson
//
//  Created by Sven Stadhouders on 27.12.23.
//

import SwiftUI

struct PrimaryButton: View {
    var title: String
    var iconName: String?
    var action: () -> Void
    
    var body: some View {
        Button(action: action) {
            HStack {
                Text(title.localized)
                if iconName != nil {
                    Image(systemName: iconName!)
                }
            }
        }
        .accentColor(Color(hex: "17203A"))
        .foregroundStyle(.white)
        .font(.custom("Inter SemiBold", size: 18, relativeTo: .title))
        .filledButton()
    }
}

#Preview {
    PrimaryButton(
        title: "Login",
        iconName: "arrow.right",
        action: {}
    )
}
