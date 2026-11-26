//
//  EditRoutineView.swift
//  ChoreoBook
//
//  RoutineDetailView theke sheet e khule.
//  @Binding diye detail er routine shoja edit hoy, Save e Firestore e update.
//

import SwiftUI

struct EditRoutineView: View {
    @Environment(\.presentationMode) var presentationMode
    @ObservedObject var routineManager: RoutineManager

    // @Binding: routine ta RoutineDetailView er. Ekhane bodlale okhaneo bodlay.
    @Binding var routine: Routine

    @State private var selectedSong: Song? = nil

    var body: some View {
        NavigationStack {
            Form {
                Section(header: Text("Song")) {
                    // notun song select korle seta, na hole puronota
                    if let song = selectedSong {
                        Text(song.trackName).font(.headline)
                        Text(song.artistName).foregroundColor(.secondary)
                    } else {
                        Text(routine.songName).font(.headline)
                        Text(routine.artistName).foregroundColor(.secondary)
                    }

                    NavigationLink("Change Song") {
                        SongSearchView(selectedSong: $selectedSong)
                    }
                }

                Section(header: Text("Routine Details")) {
                    TextField("Title", text: $routine.title)

                    HStack {
                        ForEach(Difficulty.allCases, id: \.self) { level in
                            Button(level.rawValue) {
                                routine.difficulty = level
                            }
                            .buttonStyle(.borderedProminent)
                            .tint(routine.difficulty == level ? level.color : .gray)
                        }
                    }

                    HStack {
                        Text("Dancers: \(routine.dancers)")
                        Spacer()
                        Button("-") {
                            if routine.dancers > 1 { routine.dancers -= 1 }
                        }
                        .buttonStyle(.borderedProminent)
                        Button("+") {
                            routine.dancers += 1
                        }
                        .buttonStyle(.borderedProminent)
                    }

                    TextField("Choreography notes", text: $routine.notes)
                }

                Button("Save") {
                    if let song = selectedSong {
                        routine.songName = song.trackName
                        routine.artistName = song.artistName
                    }
                    routineManager.updateRoutine(routine: routine)
                    presentationMode.wrappedValue.dismiss()
                }
                .disabled(routine.title.isEmpty)
            }
            .navigationTitle("Edit Routine")
        }
    }
}
