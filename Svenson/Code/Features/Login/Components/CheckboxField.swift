//
//  CheckboxField.swift
//  Svenson
//
//  Created by Sven Stadhouders on 06.01.24.
//

import SwiftUI

struct CheckboxField: View {
    var label: String
    @Binding var value: Bool
    
    var body: some View {
        Toggle(isOn: $value) {
            Text(label)
        }
        .toggleStyle(IOSCheckboxToggleStyle())
    }
    
    struct IOSCheckboxToggleStyle: ToggleStyle {
        func makeBody(configuration: Configuration) -> some View {
            Button(action: {
                configuration.isOn.toggle()
            }, label: {
                HStack {
                    Image(systemName: configuration.isOn ? "checkmark.square" : "square")
                        .resizable()
                        .frame(width: 18, height: 18)
                    configuration.label
                }
            })
            .customFont(.subheadline)
            .foregroundStyle(.black)
        }
    }
}

#Preview {
    CheckboxField(label: "Label goes here", value: .constant(true))
}
