//
//  UserModel.swift
//  Svenson
//
//  Created by Sven Stadhouders on 31.12.23.
//

import Foundation

struct User: Identifiable, Decodable {
    let id: String
    let name: String
    let firstName: String
    let lastName: String
    let email: String
}
