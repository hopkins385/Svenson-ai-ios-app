//
//  MainTabView.swift
//  Svenson
//
//  Created by Sven Stadhouders on 30.12.23.
//

import SwiftUI

struct MainTabViewSimple: View {
    @EnvironmentObject var globalStates: GlobalStates
    @EnvironmentObject var network: NetworkMonitor
    @EnvironmentObject var auth: Auth
    
    @State private var tabSelected: Int = TabBarItems.home.rawValue
    @State private var showSideNavBar: Bool = false
    
    init() {
        UITabBar.appearance().isHidden = true
    }
    
    var body: some View {
        ZStack(alignment: .bottom) {
            VStack {
                TabView(selection: $tabSelected) {
                    HomeView()
                        .tag(TabBarItems.home.rawValue)
                    
                    /* ChatView()
                        .tag(TabBarItems.create.rawValue)
                     */
                    
                    /* if auth.isAuthenticated {
                        ChatListView()
                            .tag(TabBarItems.create.rawValue)
                    } else {
                        AuthRequiredView(title: "Create Your\nAI Assistants", subtitle: "Create your own AI Assistants")
                            .tag(TabBarItems.create.rawValue)
                    } */
                    
                    if auth.isAuthenticated {
                        ChatListView()
                            .tag(TabBarItems.chat.rawValue)
                    } else {
                        AuthRequiredView(title: "Chat with Your AI Assistants", subtitle: "Chat with a variety of AI Assistants")
                            .tag(TabBarItems.chat.rawValue)
                    }
                    
                    UserProfileView()
                        .tag(TabBarItems.user.rawValue)
                }
            }
            
            /// No Internet Banner
            if !network.isReachable {
                NoInternetBanner()
            }
            
            /// TabBar
            CustomTabBar(selectedTab: $tabSelected)
                .offset(y: globalStates.showTabBar ? 0 : 300)
            
        }
    }
}

#Preview {
    MainTabViewSimple()
        .environmentObject(GlobalStates.shared)
        .environmentObject(Auth.shared)
        .environmentObject(NetworkMonitor.shared)
}
