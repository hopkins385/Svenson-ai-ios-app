//
//  ChatView.swift
//  Svenson
//
//  Created by Sven Stadhouders on 22.01.24.
//

import Combine
import SwiftUI
import MarkdownUI

struct ChatView: View {
    
    enum Field: Hashable {
        case input
    }
    
    @EnvironmentObject var networkMonitor: NetworkMonitor
    @EnvironmentObject var globalStates: GlobalStates
    
    @StateObject var vm: ChatSubviewModel = ChatSubviewModel()
    
    @State private var isScrolledToBottom: Bool = true
    @State var messages = DataSource.messages
    @State var newMessage: String = ""
    
    @FocusState private var focusedField: Field?

        var body: some View {
        VStack {
            if !networkMonitor.isReachable {
                Text("Network connection issue")
            }
            
            ZStack(alignment: .bottomTrailing) {
                
                list

                if !isScrolledToBottom {
                    Button {
                        // NotificationCenter.default.post(name: .onScrollToBottom, object: nil)
                    } label: {
                        //
                    }
                    .padding(8)
                }
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .padding()
        }
        .onAppear {
           globalStates.showTabBar = false
        }
    }
    
    var list: some View {
        VStack {
            ScrollViewReader { proxy in
                ScrollView {
                    LazyVStack {
                        ForEach(messages, id: \.self) { message in
                            MessageView(currentMessage: message)
                                .id(message)
                                .markdownTheme(.gitHub)
                        }
                    }
                    .onReceive(Just(messages)) { _ in
                        withAnimation {
                            proxy.scrollTo(messages.last, anchor: .bottom)
                        }
                        
                    }
                    .onAppear {
                        withAnimation {
                            proxy.scrollTo(messages.last, anchor: .bottom)
                        }
                    }
                }
                .onTapGesture {
                   focusedField = nil
                }
                .scrollDismissesKeyboard(.immediately)
                
                // send new message
                HStack {
                    TextField("Send a message", text: $newMessage)
                        .textFieldStyle(.roundedBorder)
                        .focused($focusedField, equals: .input)
                    Button(action: sendMessage) {
                        Image(systemName: "paperplane")
                    }
                }
                .padding()
            }
        }
        
    }
    
    func sendMessage() {
        if !newMessage.isEmpty {
            messages.append(Message(content: newMessage, isCurrentUser: true))
            messages.append(Message(content: "Reply of " + newMessage, isCurrentUser: false))
            newMessage = ""
        }
    }
}

#Preview {
    ChatView()
        .environmentObject(NetworkMonitor.shared)
        .environmentObject(GlobalStates.shared)
}
