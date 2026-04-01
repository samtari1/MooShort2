//
//  Untitled.swift
//  SiriExample
//
//  Created by Quanpeng Yang on 3/31/26.
//

import SwiftUI
import AppIntents

struct ShowMovie: AppIntent {
    static let title: LocalizedStringResource = "Show Movie"
    static let description = IntentDescription("Shows your favorite movie.")
    
    // .background allows the intent to run without opening the app's UI
    static let supportedModes: IntentModes = .background
    
    @MainActor
    func perform() async throws -> some IntentResult & ProvidesDialog {
        let message = "Your favorite movie is Spider-Man!"
        
        // This returns the result and allows Siri to speak the message
        return .result(
            dialog: IntentDialog(stringLiteral: message)
        )
    }
}
