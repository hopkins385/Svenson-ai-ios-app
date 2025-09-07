//
//  ChatListView.swift
//  Svenson
//
//  Created by Sven Stadhouders on 30.12.23.
//

import SwiftUI

struct ChatListView: View {
    @EnvironmentObject var globalStates: GlobalStates
    @StateObject var vm: ChatListViewModel = ChatListViewModel()    
    @State private var path = NavigationPath()
    
    func newChat() {
        Task {
            guard let newChat = await vm.newChat() else {
                return
            }
            self.path.append(newChat)
        }
    }
    
    var body: some View {
        NavigationStack(path: $path) {
            VStack {
                List {
                    ForEach(vm.chats) { chat in
                        NavigationLink(chat.title, value: chat)
                    }
                    .onDelete(perform: { indexSet in
                        Task {
                            await vm.deleteChat(at: indexSet)
                        }
                    })
                    .customFont(.body)
                }
                .scrollContentBackground(.hidden)
                .navigationDestination(for: Chat.self) { chat in
                    ChatSubview(chatId: chat.id)
                }
                .overlay(Group {
                    if vm.isLoading {
                        Text("Loading...")
                    } else if vm.chats.isEmpty {
                        VStack {
                            Image(.addFiles)
                                .resizable()
                                .aspectRatio(contentMode: /*@START_MENU_TOKEN@*/.fill/*@END_MENU_TOKEN@*/)
                                .frame(width: 150, height: 120)
                            
                            Text("Start a New Chat")
                                .customFont(.subheadline2)
                                .padding(.top, 20)
                        }
                        .padding(.top, -40)
                        .onTapGesture(perform: newChat)
                    }
                })
            }
            .onAppear { // behavior: onBeforeAppear
                if globalStates.showTabBar == false {
                    withAnimation(.spring(response: 0.5)) {
                        globalStates.showTabBar = true
                    }
                }
            }
            .task {
                await vm.initChatList()
            }
            .refreshable {
                Task {
                    await vm.initChatList()
                }
            }
            .alert(vm.errorMessage, isPresented: $vm.hasError) {
                Button("OK", role: .cancel) {
                    
                }
                
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .navigationTitle("Chats")
            .background(Color("Background"))
            // .customSafeAreaInset()
            .safeAreaInset(edge: .bottom, content: {
                Color.clear
                    .frame(height: 60)
            })
            .toolbar {
                ToolbarItem {
                    RoundedButton(icon: "plus", iconColor: Color.white, bgColor: Color.purpleCustom)
                        .frame(maxWidth: .infinity, alignment: .topTrailing)
                        .onTapGesture(perform: newChat)
                }
            }
        }
    }
}

#Preview {
    ChatListView()
        .environmentObject(GlobalStates.shared)
        .environmentObject(NetworkMonitor.shared)
        .environmentObject(ApiManager.shared)
}
