//
//  ProfileView.swift
//  ChoreoBook
//
//  User er email, mot routine, stage ready routine, ar Sign Out.
//

import SwiftUI

struct ProfileView: View {
    @EnvironmentObject var authViewModel: AuthViewModel
    @EnvironmentObject var routineManager: RoutineManager

    // Computed property
    var readyCount: Int {
        routineManager.routines.filter { $0.isStageReady }.count
    }

    var body: some View {
        VStack(spacing: 25) {
            Image(systemName: "person.circle.fill")
                .resizable()
                .frame(width: 100, height: 100)
                .foregroundColor(.purple)

            // optional chaining + nil-coalescing (Lab 1)
            Text(authViewModel.user?.email ?? "No email")
                .font(.headline)

            HStack(spacing: 20) {
                StatBox(title: "Total Routines", value: routineManager.routines.count)
                StatBox(title: "Stage Ready", value: readyCount)
            }

            Spacer()

            // Lab 4 er Sign Out button er motoi
            Button(action: {
                routineManager.clear()
                authViewModel.signOut()
            }) {
                Text("Sign Out")
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.red)
                    .cornerRadius(10)
            }
        }
        .padding()
        .navigationTitle("Profile")
    }
}

// Choto ekta reusable box
struct StatBox: View {
    let title: String
    let value: Int

    var body: some View {
        VStack {
            Text("\(value)")
                .font(.system(size: 40, weight: .bold, design: .rounded))
            Text(title)
                .font(.caption)
                .foregroundColor(.secondary)
        }
        .frame(maxWidth: .infinity)
        .padding()
        .background(Color.gray.opacity(0.1))
        .cornerRadius(15)
    }
}
