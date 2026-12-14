//
//  QuizResultModel.swift
//  KnowUrSelf
//
//  Created by Julia on 11/29/25.
//

import Foundation
import SwiftData

@Model
final class SavedQuizResult {
    // User data
    var id: UUID
    var testTitle: String
    var resultDisplayName: String
    var resultDescription: String
    var resultEmoji: String
    var dateTaken: Date
    var scoresData: Data
    
    init(testTitle: String, resultDisplayName: String, resultDescription: String, resultEmoji: String, dateTaken: Date, scoresData: Data) {
        self.id = UUID()
        self.testTitle = testTitle
        self.resultDisplayName = resultDisplayName
        self.resultDescription = resultDescription
        self.resultEmoji = resultEmoji
        self.dateTaken = dateTaken
        self.scoresData = scoresData
    }
    
    // Helper to decode scores for display
    func getScoresString() -> String {
        guard let scoresDict = try? JSONDecoder().decode([String: Int].self, from: scoresData) else {
            return ""
        }
        return scoresDict.map { "\($0.key): \($0.value)" }.joined(separator: ", ")
    }
}
