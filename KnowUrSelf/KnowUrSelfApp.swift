//
//  KnowUrSelfApp.swift
//  KnowUrSelf
//
//  Created by Julia on 11/29/25.
//

import SwiftUI
import SwiftData

@main
struct KnowUrSelfApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        .modelContainer(for: SavedQuizResult.self)
    }
}
