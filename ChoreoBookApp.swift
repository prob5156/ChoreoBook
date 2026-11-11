//
//  ChoreoBookApp.swift
//  ChoreoBook
//
//  App er entry point. Firebase ekhane configure hoy,
//  ar user login kora thakle RoutineListView, na thakle LoginView dekhay.
//

import SwiftUI
import FirebaseCore

@main
struct ChoreoBookApp: App {

    // @StateObject: App nijei ei object gular malik (owner).
    // Ekbar e create hoy, view redraw holeo notun kore bane na.
    @StateObject private var authViewModel = AuthViewModel()
    @StateObject private var routineManager = RoutineManager()

    init() {
        FirebaseApp.configure()
        print("Firebase configured!")
    }

    var body: some Scene {
        WindowGroup {
            VStack {
                if authViewModel.isSignedIn {
                    RoutineListView()
                } else {
                    LoginView()
                }
            }
            // @EnvironmentObject: niche-r SHOB view ei object gula pabe,
            // alada kore pass korte hobe na.
            .environmentObject(authViewModel)
            .environmentObject(routineManager)
        }
    }
}
