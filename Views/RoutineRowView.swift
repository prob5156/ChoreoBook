//
//  RoutineRowView.swift
//  ChoreoBook
//

import SwiftUI

struct RoutineRowView: View {
    let routine: Routine

    var body: some View {
        HStack {
            Image(systemName: "music.note")
                .resizable()
                .aspectRatio(contentMode: .fit)
                .frame(width: 30, height: 30)
                .foregroundColor(routine.difficulty.color)

            VStack(alignment: .leading) {
                Text(routine.title)
                    .font(.headline)
                Text("\(routine.songName) - \(routine.artistName)")
                    .font(.subheadline)
                    .foregroundColor(.secondary)
                Text(routine.difficulty.rawValue)
                    .font(.caption)
                    .foregroundColor(routine.difficulty.color)
            }

            Spacer()
        }
    }
}