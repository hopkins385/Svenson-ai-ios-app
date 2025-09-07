//
//  RegisterResponse.swift
//  Svenson
//
//  Created by Sven Stadhouders on 06.01.24.
//

import Foundation

struct RegisterResponse: Decodable {
    let success: Bool
}

/*struct RegisterResponse: Decodable {
    let data: RegisterResponseData
}

struct RegisterResponseData: Decodable {
    let id: String
    let name: String
    let email: String
    let firstName: String
    let lastName: String
    let isActive: Bool
    let emailConfirmedAt: TimeInterval
} */
