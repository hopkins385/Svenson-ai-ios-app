//
//  ChatSubviewModel.swift
//  Svenson
//
//  Created by Sven Stadhouders on 27.12.23.
//

import Foundation
import SwiftUI

@MainActor
class ChatSubviewModel: ObservableObject {
        
    @Published var chatMessages: [ChatMessage] = []
    @Published var message: String = ""
    @Published var errorMessage: String = ""
    @Published var initIsLoading: Bool = false
    @Published var showStreamChunkContainer: Bool = false
    
    @Published var transcript: String?
    
    private let chatService: ChatService = ChatService()
    
    private var iterCount: Int = 0
    
    func hasError() -> Bool {
        return self.errorMessage != ""
    }
    
    func initChatMessages(chatId: String) async {
        self.initIsLoading = true

        let chat = try? await chatService.findOneChat(chatId: chatId)
        guard let chatMessages = chat?.chatMessages, chatMessages != [] else {
            self.initIsLoading = false
            return
        }
        self.chatMessages = chatMessages
        self.initIsLoading = false
    }
    
    func sendAction(chatId: Chat.ID, userInput: String) {
        self.iterCount = 0
        self.message = "..."
        self.showStreamChunkContainer = true
        
        self.createNewUserMessage(content: userInput)

        Task {
            await runChatCompletionStream(chatId: chatId)
        }
    }
    
    func createNewUserMessage(content: String) {
        let newMessage = ChatMessage(id: UUID().uuidString, role: "user", content: content)
        self.chatMessages.append(newMessage)
    }
    
    func runChatCompletionStream(chatId: Chat.ID) async {
        guard let stream = try? await FetchStreamManager.shared.getChatCompletionStream(chatMessages: self.chatMessages, chatId: chatId) else {
            self.errorMessage = "Error.default".localized
            self.showStreamChunkContainer = false
            return
        }
        
        do {
            /// iterate over stream.lines
            for try await line in stream.lines {
                guard let message = parse(line) else { continue }
                if self.iterCount == 0 {
                    self.message = ""
                }
                self.message += message
                self.iterCount += 1
            }
            /// if iteration is completed, append message and clear self.message
            self.appendChatMessage()
        } catch {
            self.errorMessage = "Error, cannot stream lines"
        }
    }
    
    private func parse(_ line: String) -> String? {
        let components = line.split(separator: ":", maxSplits: 1, omittingEmptySubsequences: true)
        guard components.count == 2, components[0] == "data" else { return nil }
        
        let message = components[1].trimmingCharacters(in: .whitespacesAndNewlines)
        
        let chunk = try? JSONDecoder().decode(ChatChunkResponse.self, from: message.data(using: .utf8)!)
        return chunk?.delta.content
    }
    
    private func appendChatMessage() {
        self.showStreamChunkContainer = false
        self.chatMessages.append(ChatMessage(id: UUID().uuidString, role: "assistant", content: self.message))
        self.message = ""
    }
}
