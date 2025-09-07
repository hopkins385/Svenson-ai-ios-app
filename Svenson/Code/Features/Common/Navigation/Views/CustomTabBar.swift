//
//  CustomTabBar.swift
//  Svenson
//
//  Created by Sven Stadhouders on 28.12.23.
//

import SwiftUI

struct CustomTabBar: View {
    @Binding var selectedTab: Int
    
    var body: some View {
        HStack(alignment: .center, spacing: 10) {
            content
        }
        .frame(maxWidth: .infinity)
        .padding(12)
        .background(Color("Background 2").opacity(0.8))
        .background(.ultraThinMaterial)
        .mask(RoundedRectangle(cornerRadius: 26, style: .continuous))
        .shadow(color: Color("Background 2").opacity(0.3), radius: 20, x: 0, y: 20)
        .overlay(
            RoundedRectangle(cornerRadius: 26, style: .continuous)
                .stroke(.linearGradient(colors: [.white.opacity(0.5), .white.opacity(0)], startPoint: .topLeading, endPoint: .bottomTrailing))
        )
        .padding(.horizontal, 24)
        .background(
            LinearGradient(colors: [Color("Background").opacity(0), Color("Background")], startPoint: .top, endPoint: .bottom)
                .frame(height: 150)
                .frame(maxHeight: .infinity, alignment: .bottom)
                .allowsHitTesting(false)
        )
    }
    
    var content: some View {
        ForEach(TabBarItems.allCases.prefix(4), id: \.self) { item in
            Button(action: {
                selectedTab = item.rawValue
            }, label: {
                VStack(alignment: .center, spacing: 4) {
                    Image(systemName: item.iconName)
                        .foregroundColor(.slate300)
                        .font(Font.system(size: 20, weight: .light))
                        .frame(width: 30, height: 25)
                    Text(item.title)
                        .foregroundColor(.slate300)
                        .customFont(.footnote)
                }.frame(maxWidth: /*@START_MENU_TOKEN@*/.infinity/*@END_MENU_TOKEN@*/)
            })

        }
    }
}

#Preview {
    CustomTabBar(selectedTab: .constant(0))
}

enum TabBarItems: Int, CaseIterable {
    case home = 0
    case create
    case chat
    case user
    
    var title: String {
        switch self {
        case .home:
            return "Home"
        case .create:
            return "Assistant".localized
        case .chat:
            return "Chats"
        case .user:
            return "Profile".localized
        }
        
    }
    
    var iconName: String {
        switch self {
        case .home:
            return "house"
        case .create:
            return "plus.square.on.square"
        case .chat:
            return "bubble.left.and.bubble.right"
        case .user:
            return "person"
        }
    }
}
