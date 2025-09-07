//
//  GlobalStates.swift
//  Svenson
//
//  Created by Sven Stadhouders on 30.12.23.
//

import SwiftUI

class GlobalStates: ObservableObject {
    @Published var showTabBar: Bool = true
    
    static let shared: GlobalStates = GlobalStates()
}
