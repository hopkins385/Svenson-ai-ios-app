//
//  ChatService.swift
//  Svenson
//
//  Created by Sven Stadhouders on 01.01.24.
//

import Foundation

class ChatService {
    
    struct NewChatRequest: Encodable {
        let title: String
    }
    
    func getAllUserChats() async throws -> [Chat] {
        let chatsResponse = try await ApiManager.shared.fetchGuarded("/chat", method: "GET") as ChatsResponse
        return chatsResponse.data
    }
    
    func createChat() async throws -> Chat {
        let json = NewChatRequest(title: "Hello World 2")
        let body = try? JSONEncoder().encode(json)
        let chat = try await ApiManager.shared.fetchGuarded("/chat", method: "POST", body: body) as ChatResponse
        return chat.data
    }
    
    func findOneChat(chatId: String) async throws -> Chat {
        let chatResponse = try await ApiManager.shared.fetchGuarded("/chat/\(chatId)", method: "GET") as ChatResponse
        return chatResponse.data
    }
    
    func updateChat(chatId: String) async throws -> Chat {
        return try await ApiManager.shared.fetchGuarded("/chat/\(chatId)", method: "PATCH")
    }
    
    func deleteChat(chatId: String) async throws -> ChatDeleteResponse {
        return try await ApiManager.shared.fetchGuarded("/chat/\(chatId)", method: "DELETE")
    }
    
}
