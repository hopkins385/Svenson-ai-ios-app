//
//  ChatListViewModel.swift
//  Svenson
//
//  Created by Sven Stadhouders on 01.01.24.
//

import Foundation

@MainActor
class ChatListViewModel: ObservableObject {
    
    @Published var chats: [Chat] = []
    @Published var isLoading: Bool = false
    @Published var hasError: Bool = false
    @Published var errorMessage: String = ""
    
    private let chatService: ChatService = ChatService()
    
    func initChatList() async {
        self.isLoading = true
        do {
            self.chats = try await chatService.getAllUserChats()
        } catch let err {
            self.hasError = true
            self.errorMessage = err.localizedDescription
            self.chats = []
        }
        self.isLoading = false
    }
    
    func newChat() async -> Chat? {
        do {
            return try await chatService.createChat()
        } catch let err {
            self.hasError = true
            self.errorMessage = err.localizedDescription
            return nil
        }
    }
    
    func deleteChat(at offsets: IndexSet) async {
        for i in offsets.makeIterator() {
            let chatId = self.chats[i].id
            do {
                _ = try await chatService.deleteChat(chatId: chatId)
                self.chats.remove(at: i)
            } catch let err {
                self.hasError = true
                self.errorMessage = err.localizedDescription
                return
            }
        }
    }
    
}
