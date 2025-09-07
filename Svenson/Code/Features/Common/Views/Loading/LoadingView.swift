//
//  LoadingView.swift
//  Svenson
//
//  Created by Sven Stadhouders on 02.01.24.
//

import SwiftUI

struct LoadingView: View {
    var body: some View {
        ZStack {
            Color.black.opacity(0.1).ignoresSafeArea()
            VStack {
                Text("Loading").customFont(.subheadline).opacity(0.8)
                ProgressView().progressViewStyle(CircularProgressViewStyle())
            }
            .frame(width: 125, height: 125)
            .background(Material.bar)
            .cornerRadius(10.0)
        }
        .frame(maxWidth: /*@START_MENU_TOKEN@*/.infinity/*@END_MENU_TOKEN@*/, maxHeight: .infinity)
        .zIndex(/*@START_MENU_TOKEN@*/1.0/*@END_MENU_TOKEN@*/)
    }
}

#Preview {
    LoadingView()
}
