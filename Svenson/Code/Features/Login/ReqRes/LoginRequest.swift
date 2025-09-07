//
//  LoginRequest.swift
//  Svenson
//
//  Created by Sven Stadhouders on 26.12.23.
//

import Foundation

struct LoginRequest: Encodable {
    let email: String
    let password: String
}
