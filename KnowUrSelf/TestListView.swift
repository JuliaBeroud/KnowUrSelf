//
//  TestListView.swift
//  KnowUrSelf
//
//  Created by Julia on 11/29/25.
//

import SwiftUI

struct TestListView: View {
    private let tests = sampleTests

    var body: some View {
        ScrollView {
            LazyVStack(spacing: 16) { // LazyVStack allows for smoother scrolling
                ForEach(tests) { test in
                    NavigationLink {
                        test.makeView()
                    } label: {
                        TestCardViewWrapper(test: test)
                            .padding(.horizontal)
                    }
                    .buttonStyle(.plain)
                }
            }
            .padding(.vertical)
        }
        // Background color
        .background(Color.cottonRose.opacity(0.5))
        .navigationTitle("Browse Tests")
    }
}

// Wapper for AnyTest display
struct TestCardViewWrapper: View {
    let test: AnyTest
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8){
            Text(test.title)
                .font(.headline)
                .foregroundColor(.crimsonViolet)
            Text(test.subtitle)
                .font(.subheadline)
                .lineLimit(2)
                .foregroundColor(.crimsonViolet)
            Text("\(test.numberOfQuestions) questions")
                .font(.caption)
                .foregroundStyle(.secondary)
                .foregroundColor(.crimsonViolet)
        }
        .padding()
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(
            RoundedRectangle(cornerRadius: 16)
                .fill(Color.cottonCandy)
                .shadow(radius: 3)
        )
    }
}

#Preview {
    TestListView()
}
