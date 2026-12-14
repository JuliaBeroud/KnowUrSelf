//
//  ResultView.swift
//  KnowUrSelf
//
//  Created by Julia on 11/29/25.
//

import SwiftUI
import SwiftData

// Displays quiz results and saves them to SwiftData
struct ResultView<ResultType: QuizResultType>: View {
    let testTitle: String
    let winningResult: ResultType
    let scores: [ResultType: Int]
    
    @Environment(\.dismiss) private var dismiss
    @Environment(\.modelContext) private var modelContext
    @State private var isSaved = false

    var body: some View {
        ZStack{
            // Background color
            Color.cottonRose.opacity(0.7)
                .ignoresSafeArea()
            
            VStack(spacing: 24) {
                // Test name
                Text(testTitle)
                    .font(.headline)
                    .foregroundStyle(.secondary)
                    .multilineTextAlignment(.center)
                    .foregroundColor(.crimsonViolet)
                
                // Main result display with emoji
                VStack(spacing: 8) {
                    Text("You are:")
                        .font(.title3)
                        .foregroundStyle(.secondary)
                        .foregroundColor(.crimsonViolet)
                    
                    Text("\(winningResult.displayName) \(emoji(for: winningResult))")
                        .font(.largeTitle)
                        .fontWeight(.bold)
                        .multilineTextAlignment(.center)
                        .foregroundColor(.blushRose)
                }
                .padding(.horizontal)
                
                // Result description explaining what this result means
                Text(winningResult.description)
                    .font(.body)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal)
                    .foregroundColor(.crimsonViolet)
                
                // Score breakdown showing points for each result type
                VStack(alignment: .leading, spacing: 8) {
                    Text("Your Scores:")
                        .font(.caption)
                        .fontWeight(.semibold)
                        .foregroundStyle(.secondary)
                    
                    ForEach(Array(ResultType.allCases), id: \.id) { result in
                        HStack {
                            Text(result.displayName)
                                .foregroundColor(.crimsonViolet)
                            Spacer()
                            Text("\(scores[result, default: 0])")
                                .fontWeight(.medium)
                        }
                        .font(.caption)
                        .foregroundColor(.crimsonViolet)
                    }
                }
                .padding()
                .background(
                    RoundedRectangle(cornerRadius: 12)
                        .fill(Color(.systemGray6))
                )
                .padding(.horizontal)
                
                // Confirmation message shown after result is saved
                if isSaved {
                    HStack {
                        Image(systemName: "checkmark.circle.fill")
                            .foregroundStyle(.green)
                        Text("Result saved!")
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                    }
                }
                
                // Done button dismisses the view and returns to previous screen
                Button("Done") {
                    dismiss()
                }
                .buttonStyle(.borderedProminent)
                .padding(.top)
                .tint(.customBlue)
                
                Spacer()
            }
            .padding()
            .navigationTitle("Your Result")
            .navigationBarTitleDisplayMode(.inline)
            .navigationBarBackButtonHidden(true)
            .onAppear {
                // Save result to database when view appears
                saveResult()
            }
        }
    }

    // Returns the correct emoji for each result type
    private func emoji(for result: ResultType) -> String {
        if let element = result as? ElementType {
            switch element {
            case .fire: return "🔥"
            case .water: return "💧"
            case .earth: return "🌱"
            case .air: return "💨"
            }
        } else if let studyStyle = result as? StudyStyleType {
            switch studyStyle {
            case .visual: return "👁️"
            case .auditory: return "👂"
            case .kinesthetic: return "✋"
            case .readingWriting: return "📝"
            }
        }
        return "✨" // Default fallback for unknown types
    }
    
    // Saves the quiz result to SwiftData
    private func saveResult() {
        // Convert scores to a format that can be encoded to JSON - used LLM to encode
        let scoresDict = Dictionary(uniqueKeysWithValues: scores.map { (key, value) in
            (key.displayName, value)
        })
        
        // Encode scores as JSON data
        guard let scoresData = try? JSONEncoder().encode(scoresDict) else {
            print("Failed to encode scores")
            return
        }
        
        // Create new object with all result data
        let savedResult = SavedQuizResult(
            testTitle: testTitle,
            resultDisplayName: winningResult.displayName,
            resultDescription: winningResult.description,
            resultEmoji: emoji(for: winningResult),
            dateTaken: Date(),
            scoresData: scoresData
        )
        
        // Insert into SwiftData context
        modelContext.insert(savedResult)
        
        // Save to database
        do {
            try modelContext.save()
            isSaved = true // Show success message
        } catch {
            print("Failed to save result: \(error)")
        }
    }
}
