//
//  RoutineDetailView.swift
//  ChoreoBook
//

import SwiftUI

struct RoutineDetailView: View {
    @EnvironmentObject var routineManager: RoutineManager

    @State var routine: Routine
    @State private var showingEdit = false

    var body: some View {
        VStack(spacing: 20) {
            Image(systemName: "music.note")
                .resizable()
                .aspectRatio(contentMode: .fit)
                .frame(width: 80, height: 80)
                .foregroundColor(routine.difficulty.color)

            Text(routine.title)
                .font(.title)
                .fontWeight(.bold)

            Text("\(routine.songName) - \(routine.artistName)")
                .foregroundColor(.secondary)

            HStack(spacing: 20) {
                Text(routine.difficulty.rawValue)
                    .padding(8)
                    .foregroundColor(.white)
                    .background(routine.difficulty.color)
                    .cornerRadius(8)

                Text("\(routine.dancers) dancer(s)")
            }

            VStack(alignment: .leading) {
                Text("Choreography Notes")
                    .font(.headline)
                Text(routine.notes.isEmpty ? "No notes" : routine.notes)
                    .foregroundColor(.secondary)
            }
            .frame(maxWidth: .infinity, alignment: .leading)

            Text("Practiced sections: \(routine.practicedSections)")

            StageReadyToggle(isReady: $routine.isStageReady)

            NavigationLink(destination: PracticeView(routine: $routine)) {
                Text("Start 8-Count Practice")
                    .font(.headline)
                    .frame(maxWidth: .infinity)
            }
            .buttonStyle(.borderedProminent)

            Spacer()
        }
        .padding()
        .navigationTitle("Routine")
        .navigationBarTitleDisplayMode(.inline)
        .navigationBarItems(trailing: Button("Edit") {
            showingEdit = true
        })
        .sheet(isPresented: $showingEdit) {
            EditRoutineView(routineManager: routineManager, routine: $routine)
        }
        .onDisappear {
            routineManager.updateRoutine(routine: routine)
        }
    }
}

struct StageReadyToggle: View {
    @Binding var isReady: Bool

    var body: some View {
        Toggle(isOn: $isReady) {
            Text(isReady ? "Ready for Stage" : "Not Ready Yet")
                .font(.headline)
        }
        .padding()
        .background(Color.orange.opacity(0.2))
        .cornerRadius(15)
    }
}