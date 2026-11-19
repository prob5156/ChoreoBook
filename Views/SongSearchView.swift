//
//  SongSearchView.swift
//  ChoreoBook
//
//  iTunes theke song search. Kono song e tap korle seta @Binding diye
//  ager screen e ferot jay, ar ei screen bondho hoye jay.
//

import SwiftUI

struct SongSearchView: View {
    @Environment(\.presentationMode) var presentationMode

    // @Binding: data ta parent er. Ekhane shudhu set kori.
    @Binding var selectedSong: Song?

    // @StateObject: ei view nijei ViewModel create kore, tai StateObject (Lab 5 rule)
    @StateObject private var viewModel = SongSearchViewModel()
    @State private var searchText = ""

    var body: some View {
        VStack {
            HStack {
                TextField("Song or artist name", text: $searchText)
                    .textFieldStyle(RoundedBorderTextFieldStyle())
                Button("Search") {
                    viewModel.search(term: searchText)
                }
                .buttonStyle(.borderedProminent)
                .disabled(searchText.isEmpty)
            }
            .padding()

            if viewModel.isLoading {
                Text("Searching...")
                    .foregroundColor(.secondary)
            } else if !viewModel.errorMessage.isEmpty {
                Text(viewModel.errorMessage)
                    .foregroundColor(.red)
            }

            List(viewModel.songs) { song in
                Button {
                    selectedSong = song
                    presentationMode.wrappedValue.dismiss()   // ager screen e ferot
                } label: {
                    HStack {
                        Image(systemName: "music.note")
                            .foregroundColor(.purple)

                        VStack(alignment: .leading) {
                            Text(song.trackName)
                                .font(.headline)
                            Text(song.artistName)
                                .font(.subheadline)
                                .foregroundColor(.secondary)
                        }

                        Spacer()

                        Text(song.durationText)     // computed property
                            .font(.caption)
                    }
                }
                .foregroundColor(.primary)
            }
        }
        .navigationTitle("Search Song")
        .navigationBarTitleDisplayMode(.inline)
    }
}
