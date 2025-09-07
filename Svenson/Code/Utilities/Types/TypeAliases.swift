//
//  TypeAliases.swift
//  Svenson
//
//  Created by Sven Stadhouders on 29.12.23.
//

import Foundation

typealias DoneHandler = (Bool) -> Void
typealias StringCompletionHandler = (String) -> Void
typealias CompletionHandler = (Data) -> Void
typealias ErrorHandler = (NetworkError) -> Void
