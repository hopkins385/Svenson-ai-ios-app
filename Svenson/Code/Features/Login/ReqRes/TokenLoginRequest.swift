//
//  TokenLoginRequest.swift
//  Svenson
//
//  Created by Sven Stadhouders on 06.01.24.
//

import Foundation

struct TokenLoginRequest: Encodable {
    let provider: String
    let deviceId: String
    let idToken: String
    let username: String?
    
    init(provider: String, deviceId: String, idToken: String, username: String? = nil) {
        self.provider = provider
        self.deviceId = deviceId
        self.idToken = idToken
        self.username = username
    }
}
