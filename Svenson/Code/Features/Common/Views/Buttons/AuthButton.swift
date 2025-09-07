//
//  AuthButton.swift
//  Svenson
//
//  Created by Sven Stadhouders on 07.01.24.
//

import SwiftUI

struct AuthButton: View {
    let action: () -> Void
    let label: String
    let iconName: String?
    
    var body: some View {
        Button(action: action, label: {
            HStack {
                if let sysName = iconName {
                    Image(systemName: sysName)
                        .foregroundStyle(.gray)
                }
                
                Text(label)
                    .customFont(.headline)
                    .padding(.trailing, iconName != nil ? 20 : 0)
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
            
        }    }
}

#Preview {
    AuthButton(action: {}, label: "Label goes here", iconName: "key")
        .padding()
}
