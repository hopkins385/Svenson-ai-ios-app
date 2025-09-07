//
//  UserProfileIcon.swift
//  Svenson
//
//  Created by Sven Stadhouders on 31.12.23.
//

import SwiftUI

struct UserProfileIcon: View {
    var body: some View {
        Image(systemName: "person")
            .foregroundStyle(.black)
            .frame(width: 44, height: 44)
            .background(.white)
            .mask(Circle())
            .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topTrailing)
            .shadow(color: Color("Shadow").opacity(0.2), radius: 5, x: 0, y: 5)
            .padding()
    }
}

#Preview {
    UserProfileIcon()
}
