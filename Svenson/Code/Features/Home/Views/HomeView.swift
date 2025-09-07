//
//  HomeView.swift
//  Svenson
//
//  Created by Sven Stadhouders on 30.12.23.
//

import SwiftUI

struct HomeView: View {
    @State private var path = NavigationPath()
    
    var body: some View {
        NavigationStack(path: $path) {
            ScrollView {
                VStack(spacing: 20) {
                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack(spacing: 20) {
                            AssistantCard(action: buttonAction, title: "Geschichten für Kinder", subtitle: "Tauche in der Welt der unendlichen Gechichten ein.", buttonLabel: "Start Chat")
                            AssistantCard(action: buttonAction, title: "Verhaltens-therapeut", subtitle: "Tauche in der Welt der unendlichen Gechichten ein.", buttonLabel: "Start Chat")
                            AssistantCard(action: buttonAction, title: "Meine Beste Freundin", subtitle: "Tauche in der Welt der unendlichen Gechichten ein.", buttonLabel: "Start Chat")
                            AssistantCard(action: buttonAction, title: "Personal Trainer", subtitle: "Tauche in der Welt der unendlichen Gechichten ein.", buttonLabel: "Start Chat")
                        }
                        .padding(.horizontal, 20)
                        .padding(.top, 10)
                    }
                    
                    VStack(spacing: 20) {
                        Text("Recent")
                            .customFont(.title3)
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .padding(.leading, 20)
                        
                        RoundedRectangle(cornerRadius: /*@START_MENU_TOKEN@*/25.0/*@END_MENU_TOKEN@*/).fill(.purpleCustom).frame(width: 350, height: 110)
                        RoundedRectangle(cornerRadius: /*@START_MENU_TOKEN@*/25.0/*@END_MENU_TOKEN@*/).fill(.blueCustom).frame(width: 350, height: 110)                        
                    }
                    // .padding(.leading, 20)
                }
            }
            .navigationTitle("Top Picks")
            .background(Color("Background"))
            // .customSafeAreaInset()
        }
    }
    
    func buttonAction() {
        
    }
}

#Preview {
    HomeView()
}
