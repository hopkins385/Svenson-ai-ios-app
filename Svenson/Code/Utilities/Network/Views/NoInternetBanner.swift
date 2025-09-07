//
//  NoInternetBanner.swift
//  Svenson
//
//  Created by Sven Stadhouders on 03.01.24.
//

import SwiftUI

struct NoInternetBanner: View {
    var body: some View {
        VStack {
            ZStack(alignment: .bottom) {
                Rectangle()
                    .fill(.red600)
                Text("No Internet Connection")
                    .customFont(.headline)
                    .foregroundStyle(.white)
                    .padding(.bottom, 15)
            }
            .frame(maxWidth: .infinity, maxHeight: 100, alignment: .top)
            .shadow(radius: 10)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
        .ignoresSafeArea()
        .zIndex(1)
    }
}

#Preview {
    NoInternetBanner()
}
