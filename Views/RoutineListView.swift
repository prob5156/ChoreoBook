//
//  RoutineListView.swift
//  ChoreoBook
//

import SwiftUI

struct RoutineListView: View {
    @EnvironmentObject var routineManager: RoutineManager

    var body: some View {
        NavigationStack {
            VStack {
                if routineManager.routines.isEmpty {
                    Spacer()
                    Text("No routine yet.")
                        .foregroundColor(.secondary)
                    Spacer()
                } else {
                    List {
                        ForEach(routineManager.routines) { routine in
                            RoutineRowView(routine: routine)
                        }
                    }
                }
            }
            .navigationTitle("My Routines")
            .onAppear {
                routineManager.getRoutines()
            }
        }
    }
}