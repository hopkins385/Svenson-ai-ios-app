//
//  AppleButton.swift
//  Svenson
//
//  Created by Sven Stadhouders on 07.01.24.
//

import SwiftUI

struct AppleButton: View {
    var label: String
    var action: () -> Void
    
    var body: some View {
        Button(action: action, label: {
            HStack {
                Image("GoogleIcon")
                    .foregroundStyle(.gray)
                
                Text(label)
                    .customFont(.subheadline)
                    .padding(.trailing, 20)
            }
            .foregroundStyle(.black)
            .frame(maxWidth: .infinity, maxHeight: 20)
            .padding()
            .background {
                RoundedRectangle(cornerRadius: 8)
                    .fill(Color.white)
                    .shadow(color: .gray.opacity(0.5), radius: 2, x: 0, y: 2)
            }
        })
        .overlay {
            RoundedRectangle(cornerRadius: 8)
                .stroke(.slate300, lineWidth: 1)
        }
    }
}

#Preview {
    AppleButton(label: "Label goeas here", action: {})
        .padding()
}
