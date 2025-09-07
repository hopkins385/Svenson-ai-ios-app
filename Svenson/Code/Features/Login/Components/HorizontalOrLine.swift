//
//  HorizontalOrLine.swift
//  Svenson
//
//  Created by Sven Stadhouders on 06.01.24.
//

import SwiftUI

struct HorizontalOrLine: View {
    var body: some View {
        HStack {
            Rectangle()
                .frame(height: 1)
            
            Text("OR".localized)
                .customFont(.subheadline)
            
            Rectangle()
                .frame(height: 1)
        }
        .foregroundStyle(.black.opacity(0.6))
        .padding()
    }
}

#Preview {
    HorizontalOrLine()
}
