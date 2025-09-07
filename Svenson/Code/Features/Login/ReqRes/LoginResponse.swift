//
//  LoginResponse.swift
//  Svenson
//
//  Created by Sven Stadhouders on 26.12.23.
//

import Foundation

struct LoginResponse: Decodable {
    let data: LoginResponseData
}

struct LoginResponseData: Decodable {
    let accessToken: String
    let refreshToken: String
}
