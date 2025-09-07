//
//  NavigationSideBar.swift
//  Svenson
//
//  Created by Sven Stadhouders on 28.12.23.
//

import SwiftUI

struct SideMenu: View {
    @State var isDarkMode: Bool = false
    @AppStorage("selectedMenu") var selectedMenu: SelectedMenu = .home
    
    struct MenuItem: Identifiable {
        var id = UUID()
        var text: String
        var icon: String
        var menu: SelectedMenu
    }
    
    enum SelectedMenu: String {
        case home
        case search
        case chats
        case help
        case history
        case notifications
        case darkmode
    }

    var menuItems = [
        MenuItem(text: "Home", icon: "house", menu: .home),
        MenuItem(text: "Create AI", icon: "plus.square.on.square", menu: .search),
        MenuItem(text: "Chats", icon: "bubble.left.and.bubble.right", menu: .chats),
        MenuItem(text: "Help", icon: "questionmark.circle", menu: .help)
    ]

    var menuItems2 = [
        MenuItem(text: "Settings", icon: "gearshape", menu: .history),
        MenuItem(text: "Privacy", icon: "shield", menu: .notifications)
    ]

    var menuItems3 = [
        MenuItem(text: "Dark Mode", icon: "sun.max.fill", menu: .darkmode)
    ]
    
    var body: some View {
        VStack(spacing: 0) {
            HStack {
                Image(systemName: "person")
                    .padding(12)
                    .background(.white.opacity(0.2))
                    .mask(Circle())
                VStack(alignment: .leading, spacing: 2) {
                    Text("Svenson.ai")
                    Text("Free Account")
                        .font(.subheadline)
                        .opacity(0.7)
                }
                Spacer()
            }
            .padding()
            .padding(.top, 12)
            
            Text("BROWSE")
                .font(.subheadline).bold()
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(.horizontal, 24)
                .padding(.top, 40)
                .opacity(0.7)
            
            browse
            
            Text("SETTINGS")
                .font(.subheadline).bold()
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(.horizontal, 24)
                .padding(.top, 40)
                .opacity(0.7)
            
            settings
            
            Spacer()
            
            // darkMode
        }
        .foregroundColor(.white)
    }
       
    var browse: some View {
        VStack(alignment: .leading, spacing: 0) {
            ForEach(menuItems) { item in
                Rectangle()
                    .frame(height: 1)
                    .opacity(0.1)
                    .padding(.horizontal, 16)
                
                HStack(spacing: 14) {
                    Image(systemName: item.icon)
                        .frame(width: 32, height: 32)
                        .opacity(0.6)
                    Text(item.text)
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(12)
                .background(
                    RoundedRectangle(cornerRadius: 10, style: .continuous)
                        .fill(.white)
                        .frame(maxWidth: selectedMenu == item.menu ? .infinity : 0)
                        .frame(maxWidth: .infinity, alignment: .leading)
                )
                .contentShape(Rectangle())
                .foregroundColor(selectedMenu == item.menu ? .black : .white)
                .background(.clear)
                // .background(Color("Background 2"))
                .background(.clear)
                .onTapGesture {
                    withAnimation(.timingCurve(0.2, 0.8, 0.2, 1)) {
                        selectedMenu = item.menu
                    }
                }
            }
        }
        .font(.headline)
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(8)
    }
    
    var settings: some View {
        VStack(alignment: .leading, spacing: 0) {
            ForEach(menuItems2) { item in
                Rectangle()
                    .frame(height: 1)
                    .opacity(0.1)
                    .padding(.horizontal, 16)
                
                HStack(spacing: 14) {
                    Image(systemName: item.icon)
                        .frame(width: 32, height: 32)
                        .opacity(0.6)
                    Text(item.text)
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(12)
                .background(
                    RoundedRectangle(cornerRadius: 10, style: .continuous)
                        .fill(.white)
                        .frame(maxWidth: selectedMenu == item.menu ? .infinity : 0)
                        .frame(maxWidth: .infinity, alignment: .leading)
                )
                .contentShape(Rectangle())
                .foregroundColor(selectedMenu == item.menu ? .black : .white)
                .background(.clear)
                // .background(Color("Background 2"))
                .onTapGesture {
                    withAnimation(.timingCurve(0.2, 0.8, 0.2, 1)) {
                        selectedMenu = item.menu
                    }
                }
            }
        }
        .font(.headline)
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(8)
    }
    
    var darkMode: some View {
        VStack(alignment: .leading, spacing: 0) {
            HStack(spacing: 14) {
                Image(systemName: isDarkMode ? "moon.fill" : menuItems3[0].icon)
                    .frame(width: 32, height: 32)
                    .opacity(0.6)
                Text(menuItems3[0].text)
                
                Toggle("", isOn: $isDarkMode)
            }
            .font(.headline)
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(12)
            .mask(RoundedRectangle(cornerRadius: 20, style: .continuous))
            .padding(8)
        }
    }
}

#Preview {
    SideMenu()
        .gradientBackground(from: Color(hex: "17203A"), to: Color(hex: "17203A").opacity(0.9))
}
