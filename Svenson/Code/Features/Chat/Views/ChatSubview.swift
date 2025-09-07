//
//  ChatSubview.swift
//  Svenson
//
//  Created by Sven Stadhouders on 27.12.23.
//

import SwiftUI
import MarkdownUI

struct ChatSubview: View {
    
    let chatId: String
    
    enum Field: Hashable {
        case input
    }
    
    @EnvironmentObject var globalStates: GlobalStates
    
    @StateObject var vm: ChatSubviewModel = ChatSubviewModel()
    
    @State private var autoScrollLocked: Bool = false
    
    @FocusState private var focusedField: Field?
       
    var body: some View {
        VStack {
            ScrollViewReader { proxy in
                ScrollView {
                    if vm.initIsLoading {
                        Text("Loading...")
                    } else {
                        VStack(alignment: .leading) {
                            ForEach(vm.chatMessages, id: \.id) { message in
                                UserChatMessage(content: message.content)
                                    .padding(.bottom, 5)
                                    .id(message.id)
                            }
                            
                            /// Stream Chunks
                            if vm.showStreamChunkContainer {
                                AssistantChatMessage(content: vm.message)
                                    // .opacity(vm.showStreamChunkContainer ? 1 : 0)
                                    .padding(.bottom, 5)
                                    .id("streamChunkContainer")
                            }
                            
                            /// LastItem Placeholder
                            Color.clear
                                .frame(height: 5)
                                .id("lastItem")
                            
                            if vm.errorMessage != "" {
                                VStack {
                                    Text(vm.errorMessage)
                                        .foregroundStyle(.red500)
                                }
                            }
                        }
                        .onAppear {
                            scrollToLast(proxy: proxy)
                        }
                        .markdownTheme(.gitHub)
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                        .padding()
                    }
                }
                // .modifier(KeyboardOffset())
                .gesture(DragGesture().onChanged { value in
                    autoScrollLocked = value.translation.height > 0
                })
                .onChange(of: vm.chatMessages, perform: { _ in
                    scrollToLast(proxy: proxy)
                })
                .onChange(of: vm.message, perform: { _ in
                    scrollToLast(proxy: proxy)
                })
                .onTapGesture {
                    focusedField = nil
                }
                .scrollDismissesKeyboard(.immediately)
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                
                /// Input Button
                ChatInput(sendAction: sendAction)
                    .focused($focusedField, equals: .input)
                
            } /// END ScrollViewReader
        }
        .task {
            withAnimation(.spring(response: 0.5)) {
                globalStates.showTabBar = false
            }
            await vm.initChatMessages(chatId: chatId)
        }
        .safeAreaInset(edge: .top, content: {
            Color.clear
                .frame(height: 100)
                .background(Material.bar)
        })
        .ignoresSafeArea(edges: .top)
        .background(Color("Background"))
        .navigationBarTitleDisplayMode(.inline)
    }
        
    private func sendAction(_ input: String) {
        focusedField = nil
        vm.sendAction(chatId: chatId, userInput: input)
    }
       
    private func scrollToLast(proxy: ScrollViewProxy) {
        if autoScrollLocked == true { return }
        proxy.scrollTo("lastItem", anchor: .bottom)
    }

}

#Preview {
    ChatSubview(chatId: "1234567789")
        .environmentObject(GlobalStates.shared)
}
