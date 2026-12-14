//
//  PresentationCardView.swift
//  KnowUrSelf
//
//  Created by Julia on 11/29/25.
//

import SwiftUI

struct PresentationCardView: View {
    var body: some View {
        ZStack{
            // Background color
            Color.cottonRose.opacity(0.7)
                .ignoresSafeArea()
            // My name!
            Text("Made by: Julia Beroud")
                .foregroundColor(.crimsonViolet)
                .font(.largeTitle)
                .padding()
        }
    }
}

#Preview {
    PresentationCardView()
}
