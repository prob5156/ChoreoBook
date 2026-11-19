//
//  SongSearchViewModel.swift
//  ChoreoBook
//
//  SongSearchView er data rakhe. SongService ke call kore,
//  result asle @Published songs update hoy, ar view nije redraw hoy.
//

import Foundation

class SongSearchViewModel: ObservableObject {
    @Published var songs = [Song]()
    @Published var isLoading: Bool = false
    @Published var errorMessage: String = ""

    private let service = SongService()

    func search(term: String) {
        // guard: khali search hole kichu korbo na
        guard !term.isEmpty else { return }

        isLoading = true
        errorMessage = ""

        // Trailing closure (Lab 1): network shesh hole ei block ta chole
        service.searchSongs(term: term) { songs, error in
            self.isLoading = false

            if let error = error {
                self.errorMessage = error
                return
            }

            // nil-coalescing (??) - Lab 1
            self.songs = songs ?? []

            if self.songs.isEmpty {
                self.errorMessage = "No songs found"
            }
        }
    }
}
