//
//  GoogleButton.swift
//  Svenson
//
//  Created by Sven Stadhouders on 06.01.24.
//

import SwiftUI

struct GoogleButton: View {
    var label: String
    var action: () -> Void
    
    var body: some View {
        Button(action: action, label: {
            HStack {
                Image("GoogleIcon")
                    .foregroundStyle(.gray)
                
                Text(label)
                    .customFont(.headline)
                    .padding(.trailing, 20)
                    .padding(.leading, -10)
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
    GoogleButton(label: "Label goes here", action: {})
        .padding()
}
