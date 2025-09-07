//
//  Chat.swift
//  Svenson
//
//  Created by Sven Stadhouders on 01.01.24.
//

import Foundation

struct ChatsResponse: Decodable, Hashable {
    let data: [Chat]
}

struct ChatResponse: Decodable, Hashable {
    let data: Chat
}

struct ChatMessageChunk: Decodable {
    let content: String?
}

/// {"index":0,"delta":{"content":" training"},"logprobs":null,"finish_reason":null}
struct ChatChunkResponse: Decodable {
    let delta: ChatMessageChunk
    let finishReason: String?
}

struct Chat: Identifiable, Decodable, Hashable {
    let id: String
    let title: String
    let chatMessages: [ChatMessage]?
}

struct ChatDeleteResponse: Decodable {
    let message: String
}
