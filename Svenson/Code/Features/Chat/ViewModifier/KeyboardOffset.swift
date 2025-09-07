//
//  KeyboardOffset.swift
//  Svenson
//
//  Created by Sven Stadhouders on 22.01.24.
//

import SwiftUI
import Foundation

struct KeyboardOffset: ViewModifier {
    @State var offset: CGFloat = 0
    
    func body(content: Content) -> some View {
        content.padding(.bottom, offset)
            .onAppear {
                NotificationCenter.default.addObserver(forName: UIResponder.keyboardWillShowNotification, object: nil, queue: .main) { notification in
                    guard let value = notification.userInfo?[UIResponder.keyboardFrameEndUserInfoKey] as? CGRect else {
                        return
                    }
                    let height = value.height
                    
                    self.offset = height
                }
                
                NotificationCenter.default.addObserver(forName: UIResponder.keyboardWillHideNotification, object: nil, queue: .main) { notification in
                    self.offset = 0
                }
            }
    }
}
