//
//  Routine.swift
//  ChoreoBook
//

import SwiftUI
import FirebaseFirestore

enum Difficulty: String, Codable, CaseIterable {
    case easy = "Easy"
    case medium = "Medium"
    case hard = "Hard"

    var color: Color {
        switch self {
        case .easy:   return .green
        case .medium: return .orange
        case .hard:   return .red
        }
    }
}

struct Routine: Identifiable, Codable {
    @DocumentID var id: String?

    var title: String
    var songName: String
    var artistName: String
    var difficulty: Difficulty
    var dancers: Int
    var notes: String
    var createdAt: Date
}