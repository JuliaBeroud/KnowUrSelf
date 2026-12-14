//
//  ResultsHistoryView.swift
//  KnowUrSelf
//
//  Created by Julia on 11/29/25.
//

import SwiftUI
import SwiftData


// Main view that displays a list of all saved quiz results
// Uses SwiftData to fetch and display results in reverse chronological order
struct ResultsHistoryView: View {
    // SwiftData context for performing database operations
    @Environment(\.modelContext) private var modelContext
    
    // Query that fetches all SavedQuizResult objects, sorted by date taken - used LLM to code this portion
    @Query(sort: \SavedQuizResult.dateTaken, order: .reverse) private var results: [SavedQuizResult]
    
    var body: some View {
        ZStack{
            // Background color
            Color.cottonRose.opacity(0.7)
                .ignoresSafeArea()
            
            Group {
                // Show empty state if no results exist
                if results.isEmpty {
                    VStack(spacing: 20) {
                        // Empty state icon
                        Image(systemName: "tray")
                            .font(.system(size: 60))
                            .foregroundStyle(.secondary)
                            .foregroundColor(.cottonCandy)
                        
                        // Empty state title
                        Text("No results yet")
                            .font(.title2)
                            .fontWeight(.medium)
                            .foregroundColor(.crimsonViolet)
                        
                        // Empty state description
                        Text("Take a quiz to see your results here!")
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                            .foregroundColor(.crimsonViolet)
                            .multilineTextAlignment(.center)
                    }
                    .padding()
                } else {
                    // Display list of saved results
                    List {
                        ForEach(results) { result in
                            // Each result is clickable and navigates to detail view
                            NavigationLink {
                                SavedResultDetailView(result: result)
                            } label: {
                                ResultRowView(result: result)
                            }
                        }
                        // Creaye delete functionality
                        .onDelete(perform: deleteResults)
                    }
                }
            }
            .navigationTitle("My Results")
            .toolbar {
                // Only show Edit button when there are results to edit/delete
                if !results.isEmpty {
                    ToolbarItem(placement: .topBarTrailing) {
                        EditButton()
                    }
                }
            }
        }
    }

    // Deletes specified results
    private func deleteResults(at offsets: IndexSet) {
        for index in offsets {
            modelContext.delete(results[index])
        }
    }
}

// A single row in the results list showing summary information
// Displays emoji, result name, test title, and date taken
struct ResultRowView: View {
    let result: SavedQuizResult
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            // Result emoji and display name
            HStack {
                Text(result.resultEmoji)
                    .font(.title2)
                Text(result.resultDisplayName)
                    .font(.headline)
                    .foregroundColor(.crimsonViolet)
            }
            
            // Name of the test that was taken
            Text(result.testTitle)
                .font(.subheadline)
                .foregroundStyle(.secondary)
                .foregroundColor(.crimsonViolet)
            
            // Date the test was completed
            Text(result.dateTaken, style: .date)
                .font(.caption)
                .foregroundStyle(.secondary)
                .foregroundColor(.crimsonViolet)
        }
        .padding(.vertical, 4)
    }
}

// Includes result description, test info, and score breakdown
struct SavedResultDetailView: View {
    let result: SavedQuizResult
    
    var body: some View {
        ScrollView {
            VStack(spacing: 24) {
                VStack(spacing: 8) {
                    // Large emoji representation of result
                    Text(result.resultEmoji)
                        .font(.system(size: 80))
                    
                    // Result name
                    Text(result.resultDisplayName)
                        .font(.largeTitle)
                        .fontWeight(.bold)
                        .foregroundColor(.crimsonViolet)
                }
                
                // Description of what the result means
                Text(result.resultDescription)
                    .font(.body)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal)
                    .foregroundColor(.crimsonViolet)
                
                Divider()
                    .padding(.horizontal)
           
                VStack(alignment: .leading, spacing: 12) {
                    // Test name
                    HStack {
                        Label("Test", systemImage: "list.bullet.clipboard")
                            .foregroundStyle(.secondary)
                        Spacer()
                        Text(result.testTitle)
                            .fontWeight(.medium)
                            .foregroundColor(.crimsonViolet)
                    }
                    
                    // Date taken
                    HStack {
                        Label("Date", systemImage: "calendar")
                            .foregroundStyle(.secondary)
                        Spacer()
                        Text(result.dateTaken, style: .date)
                            .fontWeight(.medium)
                            .foregroundColor(.crimsonViolet)
                    }
                    
                    // Time taken
                    HStack {
                        Label("Time", systemImage: "clock")
                            .foregroundStyle(.secondary)
                        Spacer()
                        Text(result.dateTaken, style: .time)
                            .fontWeight(.medium)
                            .foregroundColor(.crimsonViolet)
                    }
                }
                .padding()
                .background(
                    RoundedRectangle(cornerRadius: 12)
                        .fill(Color(.systemGray6))
                )
                .padding(.horizontal)
                
                // Scores Breakdown 
                VStack(alignment: .leading, spacing: 12) {
                    Text("Score Breakdown")
                        .font(.headline)
                        .padding(.horizontal)
                    
                    // Display all scores for each result type
                    Text(result.getScoresString())
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                        .foregroundColor(.crimsonViolet)
                        .padding()
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .background(
                            RoundedRectangle(cornerRadius: 12)
                                .fill(Color(.systemGray6))
                        )
                        .padding(.horizontal)
                }
                
                Spacer()
            }
            .padding(.vertical)
        }
        .navigationTitle("Result Details")
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    NavigationStack {
        ResultsHistoryView()
            .modelContainer(for: SavedQuizResult.self, inMemory: true)
    }
}
