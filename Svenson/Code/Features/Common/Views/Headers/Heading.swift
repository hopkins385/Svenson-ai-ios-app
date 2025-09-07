//
//  Heading.swift
//  Svenson
//
//  Created by Sven Stadhouders on 06.01.24.
//

import SwiftUI

struct Heading: View {
    let title: String
    let subtitle: String?
    
    var body: some View {
        VStack(alignment: .leading, spacing: 5) {
            Text(title)
                .customFont(.largeTitle)
            
            Text(subtitle ?? "")
                .customFont(.subheadline)
                .foregroundStyle(.black.opacity(0.8))
        }
    }
}

#Preview {
    Heading(title: "Title goes here", subtitle: "here")
}
