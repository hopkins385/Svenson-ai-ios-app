//
//  InputField.swift
//  Svenson
//
//  Created by Sven Stadhouders on 06.01.24.
//

import SwiftUI

struct InputField: View {
    var label: String = ""
    var placeholder: String = "".localized
    @Binding var value: String
    
    var body: some View {
        VStack(alignment: .leading) {
            Text(label)
                .customFont(.subheadline)
            
            TextField(
                placeholder,
                text: $value
            )
            .autocapitalization(.none)
            .disableAutocorrection(true)
            .padding()
            .background(.white)
            .overlay(
                RoundedRectangle(cornerRadius: 8)
                    .stroke(.slate400, lineWidth: 1)
            )
        }
    }
}

#Preview {
    InputField(label: "Label:", placeholder: "placeholder", value: .constant(""))
        .padding()
        // .background(Color.background)
}
