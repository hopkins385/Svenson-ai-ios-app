//
//  StringExtensions.swift
//  Svenson
//
//  Created by Sven Stadhouders on 26.12.23.
//

import Foundation

extension String {
    var localized: String {
        return NSLocalizedString(self, comment: "")
    }
    func localized(arguments: CVarArg...) -> String {
        return String(format: self.localized, arguments: arguments)
    }
}
