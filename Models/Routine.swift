//
//  Routine.swift
//  ChoreoBook
//
//  Firestore e je dance routine save hoy tar model.
//  Lab 4 er "Note" struct er motoi, shudhu field beshi.
//

import SwiftUI
import FirebaseFirestore

// enum + switch (Lab 1). String raw value thakay Firestore e "Easy"/"Medium"/"Hard" hishebe save hoy.
// CaseIterable: Difficulty.allCases diye shob case er list pawa jay (form e button banate).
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
    @DocumentID var id: String?     // Firestore nijei document ID boshay

    var title: String
    var songName: String
    var artistName: String
    var difficulty: Difficulty
    var dancers: Int
    var notes: String
    var practicedSections: Int      // 8-count practice e koyta section kora hoyeche
    var isStageReady: Bool
    var createdAt: Date
}
