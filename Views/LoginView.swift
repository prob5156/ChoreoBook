//
//  LoginView.swift
//  ChoreoBook
//
//  Lab 4 er firebasetestApp er login UI ta alada view e ana hoyeche.
//  Email + password diye Sign In ba Sign Up.
//

import SwiftUI

struct LoginView: View {
    // App theke environmentObject diye asha AuthViewModel
    @EnvironmentObject var authViewModel: AuthViewModel

    @State private var email = ""
    @State private var password = ""

    var body: some View {
        VStack(spacing: 20) {
            Image(systemName: "music.note.list")
                .resizable()
                .aspectRatio(contentMode: .fit)
                .frame(width: 80, height: 80)
                .foregroundColor(.purple)

            Text("ChoreoBook")
                .font(.largeTitle)
                .fontWeight(.bold)

            Text("Dance Routine Planner")
                .foregroundColor(.secondary)

            TextField("Email", text: $email)
                .textFieldStyle(RoundedBorderTextFieldStyle())

            SecureField("Password (min 6 characters)", text: $password)
                .textFieldStyle(RoundedBorderTextFieldStyle())

            // Firebase theke error ashle (jemon wrong password) ekhane dekhabe
            if !authViewModel.errorMessage.isEmpty {
                Text(authViewModel.errorMessage)
                    .font(.caption)
                    .foregroundColor(.red)
            }

            HStack(spacing: 20) {
                Button("Sign In") {
                    authViewModel.signIn(email: email, password: password)
                }
                .buttonStyle(.borderedProminent)

                Button("Sign Up") {
                    authViewModel.signUp(email: email, password: password)
                }
                .buttonStyle(.borderedProminent)
                .tint(.purple)
            }
            // Lab 5 er moto: field khali thakle button kaj korbe na
            .disabled(email.isEmpty || password.isEmpty)
        }
        .padding()
    }
}

struct LoginView_Previews: PreviewProvider {
    static var previews: some View {
        LoginView()
            .environmentObject(AuthViewModel())
    }
}
