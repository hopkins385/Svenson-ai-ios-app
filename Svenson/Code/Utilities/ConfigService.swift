//
//  Settings.swift
//  Svenson
//
//  Created by Sven Stadhouders on 26.12.23.
//

import Foundation

class ConfigService {
    static let shared = ConfigService()
    
    let scheme: String = "http"
    let host: String = "localhost"
    let port: Int = 3001
}
