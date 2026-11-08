//
//  ChoreoBookApp.swift
//  ChoreoBook
//

import SwiftUI
import FirebaseCore

@main
struct ChoreoBookApp: App {
    @StateObject private var authViewModel = AuthViewModel()
    @StateObject private var routineManager = RoutineManager()

    init() {
        FirebaseApp.configure()
    }

    var body: some Scene {
        WindowGroup {
            VStack {
                if authViewModel.isSignedIn {
                    Text("Routines")
                } else {
                    LoginView()
                }
            }
            .environmentObject(authViewModel)
            .environmentObject(routineManager)
        }
    }
}