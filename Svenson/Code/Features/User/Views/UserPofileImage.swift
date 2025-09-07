//
//  UserPofileImage.swift
//  Svenson
//
//  Created by Sven Stadhouders on 31.12.23.
//

import SwiftUI

struct UserPofileImage: View {
    let username: String
    let email: String
    
    var body: some View {
        HStack(alignment: .top, spacing: 20) {
            ZStack(alignment: .topTrailing) {
                /*Image(.purpleWave)
                    .resizable()*/
                Rectangle()
                    .fill(.purpleCustom)
                    .frame(width: 90, height: 90)
                    .cornerRadius(20)
                
                /*VStack {
                    Image(systemName: "slider.horizontal.3")
                        .foregroundStyle(.white.opacity(0.8))
                        .padding(5)
                }
                .background(Material.ultraThin)
                .cornerRadius(5)
                .frame(width: 25, height: 25)
                .padding(12)*/
                
            }
            VStack(alignment: .leading) {
                Text(username)
                    .customFont(.title3)
                    .lineLimit(1)
                    .truncationMode(.tail)
                Text(email)
                    .customFont(.subheadline)
                    .opacity(/*@START_MENU_TOKEN@*/0.8/*@END_MENU_TOKEN@*/)
                    .lineLimit(1)
                    .truncationMode(.tail)
            }
            .padding(.top, 5)
            Spacer()
        }
        .frame(maxWidth: .infinity)
        .foregroundStyle(.black)
    }
}

#Preview {
    UserPofileImage(username: "Sven Stadhouders", email: "Sven.Stadhouders@email.com")
        .padding(25)
}
