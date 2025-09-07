//
//  RegisterRequest.swift
//  Svenson
//
//  Created by Sven Stadhouders on 06.01.24.
//

import Foundation

struct RegisterRequest: Encodable {
    let name: String
    let email: String
    let password: String
    let termsAndConditions: Bool
}
