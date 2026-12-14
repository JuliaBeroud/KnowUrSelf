//
//  QuizModels.swift
//  KnowUrSelf
//
//  Created by Julia on 11/29/25.
//

import Foundation
import SwiftUI

// Protocol that all result types must conform to
protocol QuizResultType: Hashable, CaseIterable, Identifiable where ID == String {
    var displayName: String { get }
    var description: String { get }
}

// Element results for element quiz
enum ElementType: String, QuizResultType {
    case fire
    case water
    case earth
    case air

    var id: String { rawValue }

    var displayName: String {
        rawValue.capitalized
    }

    var description: String {
        switch self {
        case .fire:
            return "Passionate, energetic, and driven."
        case .water:
            return "Calm, intuitive, and adaptable."
        case .earth:
            return "Grounded, reliable, and practical."
        case .air:
            return "Curious, thoughtful, and imaginative."
        }
    }
}

// Study style results for study quiz
enum StudyStyleType: String, QuizResultType {
    case visual
    case auditory
    case kinesthetic
    case readingWriting

    var id: String { rawValue }

    var displayName: String {
        switch self {
        case .visual: return "Visual"
        case .auditory: return "Auditory"
        case .kinesthetic: return "Kinesthetic"
        case .readingWriting: return "Reading/Writing"
        }
    }

    var description: String {
        switch self {
        case .visual:
            return "You learn best through images, diagrams, and visual aids."
        case .auditory:
            return "You learn best through listening and discussion."
        case .kinesthetic:
            return "You learn best through hands-on practice and movement."
        case .readingWriting:
            return "You learn best through reading and taking detailed notes."
        }
    }
}

// Generic Answer
struct Answer<ResultType: QuizResultType>: Identifiable {
    let id = UUID()
    let text: String
    let contributesTo: ResultType
}

// Generic Question
struct Question<ResultType: QuizResultType>: Identifiable {
    let id = UUID()
    let prompt: String
    let answers: [Answer<ResultType>]
}

// Generic Test
struct PersonalityTest<ResultType: QuizResultType>: Identifiable {
    let id = UUID()
    let title: String
    let subtitle: String
    let numberOfQuestions: Int
    let questions: [Question<ResultType>]
}

// Type-erased wrapper for displaying tests in a list
struct AnyTest: Identifiable {
    let id = UUID()
    let title: String
    let subtitle: String
    let numberOfQuestions: Int
    let makeView: () -> AnyView // Used LLM to know how to use AnyView - allows different types of views to be used in a single view location
}

// Personality tests
let elementTest = PersonalityTest<ElementType>(
    title: "What Element are You?",
    subtitle: "Are you Fire, Water, Earth, or Air?",
    numberOfQuestions: 5,
    questions: [
        Question(
            prompt: "It's a free afternoon. What are you most likely doing?",
            answers: [
                Answer(text: "Working out", contributesTo: .fire),
                Answer(text: "Arts and Crafts or Video games", contributesTo: .water),
                Answer(text: "Cleaning or Running errands", contributesTo: .earth),
                Answer(text: "Going somewhere new", contributesTo: .air)
            ]
        ),
        Question(
            prompt: "Which environment sounds most appealing?",
            answers: [
                Answer(text: "A campfire with friends under the stars", contributesTo: .fire),
                Answer(text: "A quiet lakeside with gentle waves", contributesTo: .water),
                Answer(text: "A cozy cabin in the woods", contributesTo: .earth),
                Answer(text: "A breezy hilltop with a great view", contributesTo: .air)
            ]
        ),
        Question(
            prompt: "What is your go to drink?",
            answers: [
                Answer(text: "Water", contributesTo: .water),
                Answer(text: "Tea", contributesTo: .air),
                Answer(text: "Smoothie", contributesTo: .earth),
                Answer(text: "Coffee", contributesTo: .fire)
            ]
        ),
        Question(
            prompt: "Which animal do you most identify with?",
            answers: [
                Answer(text: "Koi fish", contributesTo: .water),
                Answer(text: "Lizard", contributesTo: .fire),
                Answer(text: "Mole", contributesTo: .earth),
                Answer(text: "Bison", contributesTo: .air)
            ]
        ),
        Question(
            prompt: "Which superpower would you want the most?",
            answers: [
                Answer(text: "Shapeshifting", contributesTo: .fire),
                Answer(text: "Invisibility", contributesTo: .water),
                Answer(text: "Super strength", contributesTo: .earth),
                Answer(text: "Flight", contributesTo: .air)
            ]
        )
    ]
)

let studyStyleTest = PersonalityTest<StudyStyleType>(
    title: "Study Style Quiz",
    subtitle: "Find out how you learn best.",
    numberOfQuestions: 5,
    questions: [
        Question(
            prompt: "What kind of study session feels best to you?",
            answers: [
                Answer(text: "Colorful notes, highlighters, mind maps", contributesTo: .visual),
                Answer(text: "Talking through the material with someone", contributesTo: .auditory),
                Answer(text: "Practice problems, labs, or activities", contributesTo: .kinesthetic),
                Answer(text: "Quiet reading and detailed note-taking", contributesTo: .readingWriting)
            ]
        ),
        Question(
            prompt: "How do you prefer to study for a test?",
            answers: [
                Answer(text: "Watch videos or review diagrams", contributesTo: .visual),
                Answer(text: "Discuss with a study group", contributesTo: .auditory),
                Answer(text: "Do practice exercises", contributesTo: .kinesthetic),
                Answer(text: "Make study guides and outlines", contributesTo: .readingWriting)
            ]
        ),
        Question(
            prompt: "When learning something new, you:",
            answers: [
                Answer(text: "Need to see it demonstrated", contributesTo: .visual),
                Answer(text: "Want someone to explain it", contributesTo: .auditory),
                Answer(text: "Want to try it yourself", contributesTo: .kinesthetic),
                Answer(text: "Read the instructions carefully", contributesTo: .readingWriting)
            ]
        ),
        Question(
            prompt: "In class, you learn best when:",
            answers: [
                Answer(text: "The teacher uses slides and diagrams", contributesTo: .visual),
                Answer(text: "The teacher lectures and explains", contributesTo: .auditory),
                Answer(text: "There are hands-on activities", contributesTo: .kinesthetic),
                Answer(text: "You can take detailed notes", contributesTo: .readingWriting)
            ]
        ),
        Question(
            prompt: "You remember information best when you:",
            answers: [
                Answer(text: "Create charts or draw pictures", contributesTo: .visual),
                Answer(text: "Say it out loud or discuss it", contributesTo: .auditory),
                Answer(text: "Act it out or use it", contributesTo: .kinesthetic),
                Answer(text: "Write it down multiple times", contributesTo: .readingWriting)
            ]
        )
    ]
)

// Wrapper list for navigation
let sampleTests: [AnyTest] = [
    AnyTest(
        title: elementTest.title,
        subtitle: elementTest.subtitle,
        numberOfQuestions: elementTest.numberOfQuestions,
        makeView: { AnyView(TestRunView(test: elementTest)) }
    ),
    AnyTest(
        title: studyStyleTest.title,
        subtitle: studyStyleTest.subtitle,
        numberOfQuestions: studyStyleTest.numberOfQuestions,
        makeView: { AnyView(TestRunView(test: studyStyleTest)) }
    )
]
