//
//  AssistantChatMessage.swift
//  Svenson
//
//  Created by Sven Stadhouders on 04.01.24.
//

import SwiftUI
import MarkdownUI

struct AssistantChatMessage: View {
    var content: String    
    
    var body: some View {
        VStack(alignment: .leading) {
            VStack(alignment: .leading) {
                Markdown(content)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .frame(minHeight: 20)
            }
            .padding()
        }
        .background(.white)
        .cornerRadius(10)
    }
}

#Preview {
    AssistantChatMessage(content: "Hello, this is\nSome")
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .padding()
        .background(Color.background)
}
