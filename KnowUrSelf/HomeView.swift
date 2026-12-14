//
//  HomeView.swift
//  KnowUrSelf
//
//  Created by Julia on 11/29/25.
//

import SwiftUI

struct HomeView: View {
    var body: some View {
        ZStack{
            // Background Color
            Color.cottonRose.opacity(0.7)
                .ignoresSafeArea()
            
            VStack(spacing: 20){
                // Title
                VStack(spacing: 20){
                    Text("KnowUrSelf")
                        .font(.largeTitle)
                        .bold()
                        .foregroundColor(.blushRose)
                    // Tagline
                    Text("Discover more about you!")
                        .font(.subheadline)
                        .foregroundColor(.cottonCandy)
                }
                .padding(.horizontal)
                
                // Buttons
                VStack(spacing: 15){
                    NavigationLink("Browse Tests"){
                        TestListView()
                    }
                    // Styling
                    .foregroundColor(.crimsonViolet)
                    .buttonStyle(.bordered)
                    .tint(.white)
    
                    
                    NavigationLink("My Results"){
                        ResultsHistoryView()
                    }
                    .foregroundColor(.crimsonViolet)
                    .buttonStyle(.bordered)
                    .tint(.white)
                    
                    NavigationLink("About the Author"){
                        PresentationCardView()
                    }
                    .foregroundColor(.crimsonViolet)
                    .buttonStyle(.bordered)
                    .tint(.white)
                }
                .padding(.horizontal)
            }
            // Navigation Title
            .navigationTitle("Home")
            // Puts nav title at top/middle
            .navigationBarTitleDisplayMode(.inline)
        }
    }
}

#Preview {
    NavigationStack{
        HomeView()
    }
}
