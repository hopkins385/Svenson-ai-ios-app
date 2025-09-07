//
//  SecondaryButton.swift
//  Svenson
//
//  Created by Sven Stadhouders on 27.12.23.
//

import SwiftUI

struct SecondaryButton: View {
    var title: String
    var action: () -> Void
    
    var body: some View {
        Button(action: action) {
            Text(title.localized)
        }
        // .accentColor(.darkPurple)
        .buttonStyle(OutlineButton())
    }
}

#Preview {
    SecondaryButton(
        title: "Hello World",
        action: {}
    )
}
