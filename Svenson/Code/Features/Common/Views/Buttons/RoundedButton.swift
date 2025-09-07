//
//  RoundedButton.swift
//  Svenson
//
//  Created by Sven Stadhouders on 02.01.24.
//

import SwiftUI

struct RoundedButton: View {
    
    var icon: String
    var iconColor: Color?
    var bgColor: Color?
    
    var body: some View {
        Image(systemName: icon)
            .foregroundStyle(iconColor ?? Color.black)
            .frame(width: 44, height: 44)
            .background(bgColor ?? Color.white)
            .mask(Circle())
            .shadow(color: Color("Shadow").opacity(0.2), radius: 5, x: 0, y: 5)
    }
}
/*
 #Preview {
 RoundedButton(icon: "xmark")
 }
 */
