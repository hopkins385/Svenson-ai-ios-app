//
//  UserProfileImageLoading.swift
//  Svenson
//
//  Created by Sven Stadhouders on 02.01.24.
//

import SwiftUI

struct UserProfileImageLoading: View {
    
    @State private var visible: Bool = false
    
    var body: some View {
        HStack(alignment: .top, spacing: 20) {
            ZStack(alignment: .topTrailing) {
                Rectangle()
                    .fill(.purpleCustom)
                    .frame(width: 90, height: 90)
                    .cornerRadius(20)
            }
            VStack(alignment: .leading) {
                Rectangle()
                    .fill(.gray300)
                    .frame(width: 190, height: 20)
                    .cornerRadius(20)
                
                Rectangle()
                    .fill(.gray300)
                    .frame(width: 120, height: 20)
                    .cornerRadius(20)
                    .padding(.top, 10)
            }
            .padding(.top, 5)
            .opacity(visible ? 1 : 0.4)
            .animation(
                Animation.easeInOut(duration: 1)
                    .repeatForever(autoreverses: true).speed(1), value: visible)
            .onAppear {
                visible.toggle()
            }
            
            Spacer()
        }
        .frame(maxWidth: .infinity)
        .foregroundStyle(.black)
    }
}

#Preview {
    UserProfileImageLoading()
        .padding(25)
        .background(Color.background)
}
