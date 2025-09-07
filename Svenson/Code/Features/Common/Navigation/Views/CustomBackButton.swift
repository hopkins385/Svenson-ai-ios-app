//
//  CustomBackButton.swift
//  Svenson
//
//  Created by Sven Stadhouders on 31.12.23.
//

import SwiftUI

struct CustomBackButton: View {
    @Environment(\.presentationMode) var presentationMode
    
    var body: some View {
        Button(action: {
            presentationMode.wrappedValue.dismiss()
        }, label: {
            Text("Back")
        })
    }
}

#Preview {
    CustomBackButton()
}
