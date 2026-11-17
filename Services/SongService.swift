//
//  SongService.swift
//  ChoreoBook
//
//  JSON PARSING er main file.
//  1. URL banai  2. URLSession diye data ani  3. JSONDecoder diye Song e convert kori
//

import Foundation

class SongService {

    // Type property (static) - Lab 2
    static let baseURL = "https://itunes.apple.com/search"

    // completion holo ekta CLOSURE (Lab 1).
    // Network call shesh hole ei closure ta call hoy: hoy songs, na hoy error message.
    func searchSongs(term: String, completion: @escaping ([Song]?, String?) -> Void) {

        // URL e space deya jay na, tai space er jaygay "+" boshai
        let searchTerm = term.replacingOccurrences(of: " ", with: "+")
        let urlString = "\(SongService.baseURL)?term=\(searchTerm)&media=music&entity=song&limit=25"

        // guard + optional binding (Lab 1): URL banano na gele ekhanei shesh
        guard let url = URL(string: urlString) else {
            completion(nil, "Invalid URL")
            return
        }

        URLSession.shared.dataTask(with: url) { data, response, error in
            // Ei closure background thread e chole.
            // UI update korte hobe main thread e, tai DispatchQueue.main.async
            if let error = error {
                DispatchQueue.main.async { completion(nil, error.localizedDescription) }
                return
            }

            guard let data = data else {
                DispatchQueue.main.async { completion(nil, "No data received") }
                return
            }

            do {
                // >>> JSON PARSING <<<
                let decoded = try JSONDecoder().decode(SearchResponse.self, from: data)
                DispatchQueue.main.async { completion(decoded.results, nil) }
            } catch {
                DispatchQueue.main.async { completion(nil, "JSON decode failed: \(error.localizedDescription)") }
            }
        }.resume()   // resume() na dile request jay-i na!
    }
}
