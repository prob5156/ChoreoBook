//
//  AddRoutineView.swift
//  ChoreoBook
//

import SwiftUI

struct AddRoutineView: View {
    @Environment(\.presentationMode) var presentationMode
    @ObservedObject var routineManager: RoutineManager

    @State private var title = ""
    @State private var songName = ""
    @State private var artistName = ""
    @State private var difficulty: Difficulty = .easy
    @State private var dancers = 1
    @State private var notes = ""
    @State private var errorMessage = ""

    var body: some View {
        NavigationStack {
            Form {
                Section(header: Text("Song")) {
                    TextField("Song name", text: $songName)
                    TextField("Artist name", text: $artistName)
                }

                Section(header: Text("Routine Details")) {
                    TextField("Title", text: $title)

                    HStack {
                        ForEach(Difficulty.allCases, id: \.self) { level in
                            Button(level.rawValue) {
                                difficulty = level
                            }
                            .buttonStyle(.borderedProminent)
                            .tint(difficulty == level ? level.color : .gray)
                        }
                    }

                    HStack {
                        Text("Dancers: \(dancers)")
                        Spacer()
                        Button("-") {
                            if dancers > 1 { dancers -= 1 }
                        }
                        .buttonStyle(.borderedProminent)
                        Button("+") {
                            dancers += 1
                        }
                        .buttonStyle(.borderedProminent)
                    }

                    TextField("Choreography notes", text: $notes)
                }

                if !errorMessage.isEmpty {
                    Text(errorMessage).foregroundColor(.red)
                }

                Button("Save") {
                    guard !title.isEmpty else {
                        errorMessage = "Please enter a title"
                        return
                    }
                    let newRoutine = Routine(
                        title: title,
                        songName: songName,
                        artistName: artistName,
                        difficulty: difficulty,
                        dancers: dancers,
                        notes: notes,
                        createdAt: Date()
                    )
                    routineManager.addRoutine(routine: newRoutine)
                    presentationMode.wrappedValue.dismiss()
                }
            }
            .navigationTitle("New Routine")
            .navigationBarItems(trailing: Button("Cancel") {
                presentationMode.wrappedValue.dismiss()
            })
        }
    }
}