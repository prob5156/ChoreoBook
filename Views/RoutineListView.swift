//
//  RoutineListView.swift
//  ChoreoBook
//

import SwiftUI

struct RoutineListView: View {
    @EnvironmentObject var routineManager: RoutineManager

    @State private var showingAddRoutine = false
    @State private var showOnlyReady = false

    var filteredRoutines: [Routine] {
        if showOnlyReady {
            return routineManager.routines.filter { $0.isStageReady }
        }
        return routineManager.routines
    }

    var body: some View {
        NavigationStack {
            VStack {
                Toggle("Show only Stage Ready", isOn: $showOnlyReady)
                    .padding(.horizontal)

                if filteredRoutines.isEmpty {
                    Spacer()
                    Text(showOnlyReady ? "No stage ready routine yet" : "No routine yet. Tap + to add one.")
                        .foregroundColor(.secondary)
                    Spacer()
                } else {
                    List {
                        ForEach(filteredRoutines) { routine in
                            NavigationLink(destination: RoutineDetailView(routine: routine)) {
                                RoutineRowView(routine: routine)
                            }
                            .swipeActions {
                                Button("Delete") {
                                    routineManager.deleteRoutine(routine: routine)
                                }
                                .tint(.red)
                            }
                        }
                    }
                }
            }
            .navigationTitle("My Routines")
            .navigationBarItems(
                leading: NavigationLink(destination: ProfileView()) {
                    Image(systemName: "person.circle")
                },
                trailing: Button(action: {
                    showingAddRoutine = true
                }) {
                    Image(systemName: "plus")
                }
            )
            .onAppear {
                routineManager.getRoutines()
            }
            .sheet(isPresented: $showingAddRoutine) {
                AddRoutineView(routineManager: routineManager)
            }
        }
    }
}