//
//  ChatMessage.swift
//  Svenson
//
//  Created by Sven Stadhouders on 27.12.23.
//

import Foundation

struct ChatMessage: Identifiable, Codable, Hashable {
    let id: String
    let role: String
    let content: String
}
