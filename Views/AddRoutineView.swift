//
//  AddRoutineView.swift
//  ChoreoBook
//
//  Lab 4 er AddNoteView er motoi (Form + Save + Cancel).
//  Notun routine banay.
//

import SwiftUI

struct AddRoutineView: View {
    @Environment(\.presentationMode) var presentationMode

    // Lab 4 er moto: parent theke pass kora manager, tai @ObservedObject
    @ObservedObject var routineManager: RoutineManager

    @State private var title = ""
    @State private var difficulty: Difficulty = .easy
    @State private var dancers = 1
    @State private var notes = ""
    @State private var selectedSong: Song? = nil     // SongSearchView @Binding diye eta set kore
    @State private var errorMessage = ""

    var body: some View {
        NavigationStack {
            Form {
                Section(header: Text("Song")) {
                    // optional binding (Lab 1)
                    if let song = selectedSong {
                        Text(song.trackName).font(.headline)
                        Text(song.artistName).foregroundColor(.secondary)
                    } else {
                        Text("No song selected").foregroundColor(.secondary)
                    }

                    NavigationLink("Search Song") {
                        SongSearchView(selectedSong: $selectedSong)
                    }
                }

                Section(header: Text("Routine Details")) {
                    TextField("Title", text: $title)

                    // Difficulty: enum er shob case er jonno ekta kore button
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
                    saveRoutine()
                }
            }
            .navigationTitle("New Routine")
            .navigationBarItems(trailing: Button("Cancel") {
                presentationMode.wrappedValue.dismiss()
            })
        }
    }

    func saveRoutine() {
        // guard (Lab 1): title ar song chara save hobe na
        guard !title.isEmpty else {
            errorMessage = "Please enter a title"
            return
        }
        guard let song = selectedSong else {
            errorMessage = "Please select a song"
            return
        }

        let newRoutine = Routine(
            title: title,
            songName: song.trackName,
            artistName: song.artistName,
            difficulty: difficulty,
            dancers: dancers,
            notes: notes,
            practicedSections: 0,
            isStageReady: false,
            createdAt: Date()
        )
        routineManager.addRoutine(routine: newRoutine)
        presentationMode.wrappedValue.dismiss()
    }
}
