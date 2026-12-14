//
//  TestRunView.swift
//  KnowUrSelf
//
//  Created by Julia on 11/29/25.
//

import SwiftUI

// The main view for taking a personality quiz, works with any quiz result type
// Displays questions one at a time and tracks scores for each result type
struct TestRunView<ResultType: QuizResultType>: View {
    // The personality test being taken
    let test: PersonalityTest<ResultType>

    // Tracks which question the user is currently on (starts at 0)
    @State private var currentQuestionIndex = 0
    
    // Stores the score for each result type
    @State private var scores: [ResultType: Int] = [:]
    
    // Flag that becomes true when all questions are answered
    @State private var isFinished = false
    
    // Highest score
    @State private var winningResult: ResultType?

    // Returns the current question object
    private var currentQuestion: Question<ResultType> {
        test.questions[currentQuestionIndex]
    }

    var body: some View {
        // Check if quiz is finished
        if isFinished, let winningResult {
            // Show the results screen with the user's result and all scores
            ResultView(testTitle: test.title,
                       winningResult: winningResult,
                       scores: scores)
        } else {
            // Quiz is still in progress - show the current question
            ZStack{
                // Background color for the quiz screen
                Color.cottonRose.opacity(0.7)
                    .ignoresSafeArea()
                
                VStack(spacing: 24) {
                    // Progress indicator showing which question number the user is on
                    Text("Question \(currentQuestionIndex + 1) of \(test.questions.count)")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                        .foregroundColor(.crimsonViolet)
                    
                    // Display the current question text
                    Text(currentQuestion.prompt)
                        .font(.title3)
                        .multilineTextAlignment(.center)
                        .padding(.horizontal)
                        .foregroundColor(.crimsonViolet)
                    
                    // Display all answer choices for the current question
                    VStack(spacing: 16) {
                        // Loop through each answer option and create a button
                        ForEach(currentQuestion.answers) { answer in
                            Button {
                                // When tapped, record the answer and move to next question
                                handleAnswerSelection(answer)
                            } label: {
                                HStack {
                                    // Styling
                                    Text(answer.text)
                                        .multilineTextAlignment(.leading)
                                        .foregroundColor(.crimsonViolet)
                                    Spacer()
                                }
                                .padding()
                                .frame(maxWidth: .infinity)
                                .background(
                                    RoundedRectangle(cornerRadius: 16)
                                        .fill(Color(.systemBackground))
                                        .shadow(radius: 2)
                                )
                            }
                            .buttonStyle(.plain)
                            .padding(.horizontal)
                        }
                    }
                    
                    Spacer()
                }
                .padding(.top)
                .navigationTitle(test.title)
                .navigationBarTitleDisplayMode(.inline)
            }
        }
    }

    // Handles what happens when a user selects an answer
    private func handleAnswerSelection(_ answer: Answer<ResultType>) {
        // Get which result type this answer contributes to
        let result = answer.contributesTo
        
        // Add 1 point to that result type's score
        // If this result type hasn't been scored yet, start it at 0
        scores[result, default: 0] += 1

        // Check if there are more questions remaining
        if currentQuestionIndex < test.questions.count - 1 {
            // Move to the next question
            currentQuestionIndex += 1
        } else {
            // This was the last question - calculate the winner
            // Find the result type with the highest score
            winningResult = scores.max(by: { $0.value < $1.value })?.key
            
            // Mark the quiz as finished
            isFinished = true
        }
    }
}
