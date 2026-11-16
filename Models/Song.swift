//
//  Song.swift
//  ChoreoBook
//
//  iTunes Search API er JSON response er model.
//  JSON er key er naam ar property er naam HUBUHU same rakhte hobe,
//  tahole Codable automatically decode kore dey.
//
//  Example JSON (shortened):
//  {
//    "resultCount": 2,
//    "results": [
//      { "trackId": 123, "trackName": "Shape of You", "artistName": "Ed Sheeran",
//        "trackTimeMillis": 233712 }
//    ]
//  }
//  JSON e aro onek key thake, kintu je gula struct e nai segula decoder baad dey.
//

import Foundation

// Top-level JSON object: { "resultCount": ..., "results": [...] }
struct SearchResponse: Codable {
    let resultCount: Int
    let results: [Song]
}

// "results" array er protita item
struct Song: Codable, Identifiable {
    let trackId: Int
    let trackName: String
    let artistName: String
    let trackTimeMillis: Int?      // Optional: duration na-o thakte pare

    // Identifiable protocol er requirement: ekta "id" lagbe
    var id: Int { trackId }

    // Computed property (Lab 2): milliseconds -> "3:53"
    var durationText: String {
        guard let millis = trackTimeMillis else { return "--:--" }
        let totalSeconds = millis / 1000
        let minutes = totalSeconds / 60
        let seconds = totalSeconds % 60
        // ternary (Lab 1): second 10 er kom hole samne 0 boshai, jemon 3:05
        return "\(minutes):\(seconds < 10 ? "0" : "")\(seconds)"
    }
}
