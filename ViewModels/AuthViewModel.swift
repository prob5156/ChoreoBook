//
//  AuthViewModel.swift
//  ChoreoBook
//
//  Lab 4 er AuthViewModel er motoi.
//  Shudhu ekta errorMessage beshi, jate vul hole screen e dekhano jay.
//

import Foundation
import SwiftUI
import FirebaseAuth

class AuthViewModel: ObservableObject {
    // @Published: ei value bodlale je view gula observe kore, segula redraw hoy
    @Published var user: User? = nil
    @Published var isSignedIn: Bool = false
    @Published var errorMessage: String = ""

    init() {
        // App khulle age theke login kora thakle shoja bhitore dhuke jabe
        self.user = Auth.auth().currentUser
        self.isSignedIn = user != nil
    }

    func signUp(email: String, password: String) {
        Auth.auth().createUser(withEmail: email, password: password) { result, error in
            if let error = error {
                print("Sign Up Error: \(error.localizedDescription)")
                self.errorMessage = error.localizedDescription
                return
            }
            self.user = result?.user
            self.errorMessage = ""
            self.isSignedIn = true
        }
    }

    func signIn(email: String, password: String) {
        Auth.auth().signIn(withEmail: email, password: password) { result, error in
            if let error = error {
                print("Sign In Error: \(error.localizedDescription)")
                self.errorMessage = error.localizedDescription
                return
            }
            self.user = result?.user
            self.errorMessage = ""
            self.isSignedIn = true
        }
    }

    func signOut() {
        do {
            try Auth.auth().signOut()
            self.user = nil
            self.isSignedIn = false
        } catch {
            print("Sign Out Error: \(error.localizedDescription)")
        }
    }
}
