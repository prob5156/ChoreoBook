//
//  ChoreoBookApp.swift
//  ChoreoBook
//

import SwiftUI
import FirebaseCore

@main
struct ChoreoBookApp: App {
    @StateObject private var authViewModel = AuthViewModel()

    init() {
        FirebaseApp.configure()
    }

    var body: some Scene {
        WindowGroup {
            VStack {
                if authViewModel.isSignedIn {
                    Text("Signed in")
                } else {
                    LoginView()
                }
            }
            .environmentObject(authViewModel)
        }
    }
}