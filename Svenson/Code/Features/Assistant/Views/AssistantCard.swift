//
//  AssistantCard.swift
//  Svenson
//
//  Created by Sven Stadhouders on 14.01.24.
//

import SwiftUI

struct AssistantCard: View {
    let action: () -> Void
    let title: String
    let subtitle: String
    let buttonLabel: String
    
    var body: some View {
        VStack(alignment: .leading) {
            HStack(alignment: .top) {
                Text(title)
                    .foregroundStyle(.white)
                    .customFont(.title2)
                    .padding(.top, 5)
                
                Spacer()
                
                /*VStack {
                    Image(systemName: "book")
                        .foregroundStyle(.purple700)
                        .bold()
                }
                .frame(width: 50, height: 50)
                .background(.purple300)
                .clipShape(Circle())
                .padding(.trailing, -10)
                .padding(.top, -10)*/
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(.bottom, 10)
            
            Text(subtitle)
                .foregroundStyle(Color.white.opacity(0.8))
                .customFont(.subheadline)
            
            Spacer()
            
            Button(action: action, label: {
                Text(buttonLabel)
                    .customFont(.subheadline2)
            })
            .padding(.horizontal, 20)
            .padding(.vertical, 10)
            .foregroundStyle(Color.black)
            .background(.purple100)
            .clipShape(RoundedRectangle(cornerRadius: 25))
            // .shadow(color: .black.opacity(0.2), radius: 2)
            // .frame(maxWidth: .infinity)
            
        }
        .padding(30)
        .frame(width: 260, height: 309)
        .background(.purpleCustom)
        .clipShape(RoundedRectangle(cornerRadius: 25))
    }
}

#Preview {
    AssistantCard(action: {}, title: "Geschichten für Kinder", subtitle: "Tauche in der Welten der unendlichen Gechichten ein. Der Anfang ist gemacht, das Ende ungewiss", buttonLabel: "Start")
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color.background)

}
