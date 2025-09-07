//
//  SpeechButton.swift
//  Svenson
//
//  Created by Sven Stadhouders on 09.01.24.
//

import SwiftUI

struct SpeechButton: View {
    var longPressedAction: () -> Void
    var releasedAction: () -> Void
    
    var body: some View {
        Button(action: releasedAction, label: {
            Image(systemName: "mic")
            // .resizable()
            // .font(.title)
                .frame(width: 20, height: 20)
                .padding(8)
                .overlay {
                    RoundedRectangle(cornerRadius: .infinity)
                        .stroke(Color.black.opacity(0.3), lineWidth: 1)
                }
        })
        .simultaneousGesture(
            LongPressGesture(minimumDuration: 0.1)
                .onEnded { _ in
                    longPressedAction()
                }
        )

    }
}

#Preview {
    SpeechButton(longPressedAction: { print("longpressed action") }, releasedAction: { print("released action") })
}
