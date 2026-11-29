//
//  ProfileView.swift
//  ChoreoBook
//

import SwiftUI

struct ProfileView: View {
    @EnvironmentObject var authViewModel: AuthViewModel
    @EnvironmentObject var routineManager: RoutineManager

    var readyCount: Int {
        routineManager.routines.filter { $0.isStageReady }.count
    }

    var body: some View {
        VStack(spacing: 25) {
            Image(systemName: "person.circle.fill")
                .resizable()
                .frame(width: 100, height: 100)
                .foregroundColor(.purple)

            Text(authViewModel.user?.email ?? "No email")
                .font(.headline)

            HStack(spacing: 20) {
                VStack {
                    Text("\(routineManager.routines.count)")
                        .font(.system(size: 40, weight: .bold, design: .rounded))
                    Text("Total Routines")
                        .font(.caption)
                        .foregroundColor(.secondary)
                }
                .frame(maxWidth: .infinity)
                .padding()
                .background(Color.gray.opacity(0.1))
                .cornerRadius(15)

                VStack {
                    Text("\(readyCount)")
                        .font(.system(size: 40, weight: .bold, design: .rounded))
                    Text("Stage Ready")
                        .font(.caption)
                        .foregroundColor(.secondary)
                }
                .frame(maxWidth: .infinity)
                .padding()
                .background(Color.gray.opacity(0.1))
                .cornerRadius(15)
            }

            Spacer()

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