//
//  ChoreoBookApp.swift
//  ChoreoBook
//

import SwiftUI
import FirebaseCore

@main
struct ChoreoBookApp: App {
    init() {
        FirebaseApp.configure()
    }

    var body: some Scene {
        WindowGroup {
            Text("ChoreoBook")
        }
    }
}