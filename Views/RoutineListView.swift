//
//  RoutineListView.swift
//  ChoreoBook
//

import SwiftUI

struct RoutineListView: View {
    @EnvironmentObject var routineManager: RoutineManager
    @State private var showingAddRoutine = false

    var body: some View {
        NavigationStack {
            VStack {
                if routineManager.routines.isEmpty {
                    Spacer()
                    Text("No routine yet. Tap + to add one.")
                        .foregroundColor(.secondary)
                    Spacer()
                } else {
                    List {
                        ForEach(routineManager.routines) { routine in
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