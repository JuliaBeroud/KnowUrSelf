//
//  TestCardView.swift
//  KnowUrSelf
//
//  Created by Julia on 11/29/25.
//

import SwiftUI

struct TestCardView<ResultType: QuizResultType>: View {
    let test: PersonalityTest<ResultType>
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8){
            // Display title, description, and number of questions
            Text(test.title)
                .font(.headline)
            Text(test.subtitle)
                .font(.subheadline)
                .lineLimit(2)
            Text("\(test.numberOfQuestions) questions")
                .font(.caption)
                .foregroundStyle(.secondary)
        }
        .padding()
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(
            RoundedRectangle(cornerRadius: 16)
                .fill(Color(.crimsonViolet))
                .shadow(radius: 3)
        )
    }
}
