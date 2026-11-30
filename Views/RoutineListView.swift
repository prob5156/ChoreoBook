//
//  RoutineListView.swift
//  ChoreoBook
//
//  Login er por main screen. Lab 4 er ContentView (notes list) er motoi:
//  List + ForEach + swipeActions + sheet + onAppear.
//  Extra: "Stage Ready" filter (Toggle) ar Profile e jawar button.
//  Edit kora hoy RoutineDetailView theke.
//

import SwiftUI

struct RoutineListView: View {
    @EnvironmentObject var routineManager: RoutineManager

    @State private var showingAddRoutine = false
    @State private var showOnlyReady = false              // filter

    // Computed property: filter on thakle shudhu stage-ready gula
    var filteredRoutines: [Routine] {
        if showOnlyReady {
            return routineManager.routines.filter { $0.isStageReady }   // $0 = protita routine (Lab 1 closure)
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
                // Firestore theke real-time data shuru
                routineManager.getRoutines()
            }
            .sheet(isPresented: $showingAddRoutine) {
                AddRoutineView(routineManager: routineManager)
            }
        }
    }
}
