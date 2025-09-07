//
//  ChatInput.swift
//  Svenson
//
//  Created by Sven Stadhouders on 27.12.23.
//

import SwiftUI

struct ChatInput: View {
    enum FocusedField {
        case inputField
    }
    
    let sendAction: (String) -> Void
    
    @State private var messageText = ""
    @FocusState private var focusedField: FocusedField?
    
    var body: some View {
        VStack(spacing: 0) {
            Rectangle()
                .frame(height: 1)
                .foregroundColor(.gray100)
                .shadow(color: .black, radius: 6, x: 0, y: -2)
                .ignoresSafeArea()
            
            HStack {
                TextField("Type something", text: $messageText)
                    .padding(8)
                    .background(.white)
                    .cornerRadius(40)
                    .overlay(
                        RoundedRectangle(cornerRadius: 40)
                            .stroke(.gray200, lineWidth: 2)
                    )
                    .onSubmit {
                        onSubmit()
                    }
                    .focused($focusedField, equals: .inputField)
                    .onLongPressGesture(minimumDuration: 0.0) {
                        focusedField = .inputField
                     }
                
                Button(action: onSubmit) {
                    Image(systemName: "paperplane.fill")
                        .resizable()
                        .frame(width: 25, height: 25)
                        .padding(.leading, 10)
                }
            }
            .frame(height: 66)
            .padding([.leading, .trailing], 20)
            .padding(.top, -6)
            .background(.gray100)
            
        }
        .frame(height: 60)
        /* .onAppear {
            focusedField = .inputField
        }*/
    }
    
    private func onSubmit() {
      sendAction(messageText)
      messageText = ""
    }
}

#Preview {
    VStack {
        Spacer()
        ChatInput(sendAction: { _ in })
    }
}
