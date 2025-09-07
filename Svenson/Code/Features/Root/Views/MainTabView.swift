//
//  MainTabView.swift
//  Svenson
//
//  Created by Sven Stadhouders on 30.12.23.
//

import SwiftUI

struct MainTabView: View {
    @Environment(\.presentationMode) var presentationMode
    @EnvironmentObject var globalStates: GlobalStates
    
    @State private var tabSelected: Int = TabBarItems.home.rawValue
    @State private var showSideNavBar: Bool = false
    
    init() {
        // TODO: tabbar is not always hidden
        UITabBar.appearance().isHidden = true
    }
    
    var body: some View {
        ZStack(alignment: .bottom) {
            /*
             LinearGradientColor()
             SideMenu()
                .opacity(showSideNavBar ? 1 : 0)
                .frame(maxWidth: 288, maxHeight: .infinity)
                .mask(RoundedRectangle(cornerRadius: 30, style: .continuous))
                .shadow(color: Color(hex: "17203A").opacity(0.3), radius: 40, x: 0, y: 20)
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(.top, 50)
                .rotation3DEffect(.degrees(showSideNavBar ? 0 : 30), axis: (x: 0, y: 1, z: 0))
                .offset(x: showSideNavBar ? 0 : -300)
                .ignoresSafeArea(.all, edges: .top)*/
            
            VStack {
                TabView(selection: $tabSelected) {
                    HomeView()
                        .tag(TabBarItems.home.rawValue)
                    
                    ChatListView() // TODO: Change this!
                        .tag(TabBarItems.create.rawValue)
                    
                    ChatListView()
                        .tag(TabBarItems.chat.rawValue)
                    
                    UserProfileView()
                        .tag(TabBarItems.user.rawValue)
                }
            }
            /*.safeAreaInset(edge: .bottom, content: {
                Color.clear
                    .frame(height: 80)
            })
            .safeAreaInset(edge: .top) {
                Color("Background")
                    // .frame(height: 104)
                    .frame(height: 60)
            }
            .mask(RoundedRectangle(cornerRadius: 30, style: .continuous))
            .rotation3DEffect(.degrees(showSideNavBar ? 30 : 0), axis: (x: 0, y: -1, z: 0), perspective: 1)
            .offset(x: showSideNavBar ? 265 : 0)
            .scaleEffect(showSideNavBar ? 0.90 : 1)
             */
            // .ignoresSafeArea()
            
            /// TabBar
            CustomTabBar(selectedTab: $tabSelected)
                .offset(y: globalStates.showTabBar ? 0 : 300)
            
            /*
            /// SideNavigationButton
            VStack {
                SideNavigationButton(sideNavBarIsOpen: showSideNavBar)
            }
            .opacity(globalStates.showTabBar || showSideNavBar ? 1 : 0 )
            .offset(y: showSideNavBar ? 0 : -25)
            .offset(x: showSideNavBar ? 216 : 0)
            .onTapGesture {
                withAnimation(.spring(response: 0.5)) {
                    showSideNavBar.toggle()
                    globalStates.showTabBar.toggle()
                }
            }
                        
            /// User Profile
             UserProfileIcon()
                // .opacity(globalStates.showTabBar ? 1 : 0 )
                .offset(y: -25)
                .offset(x: showSideNavBar ? 100 : 0)
                .onTapGesture {
                    tabSelected = TabBarItems.user.rawValue
                }
             */
        }
        
    }
}

#Preview {
    MainTabView()
        .environmentObject(GlobalStates.shared)
}
