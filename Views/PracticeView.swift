//
//  PracticeView.swift
//  ChoreoBook
//
//  8-Count Practice: dance e beat gona hoy 1 theke 8.
//  Protita tap e count barbe. 8 e pouchale ekta section complete,
//  tokhon routine.practicedSections 1 bare.
//

import SwiftUI

struct PracticeView: View {
    // @Binding: RoutineDetailView er routine. Ekhane bodlale okhaneo bodlay.
    @Binding var routine: Routine

    @State private var count = 0                 // 0 mane ekhono shuru hoy ni
    @State private var sectionsThisSession = 0

    // Computed property + switch with interval (Lab 1)
    var countHint: String {
        switch count {
        case 0:
            return "Tap to start"
        case 1...4:
            return "First half"
        case 5...7:
            return "Second half"
        default:
            return "Section complete!"
        }
    }

    var body: some View {
        VStack(spacing: 30) {
            Text(routine.title)
                .font(.title2)
                .fontWeight(.bold)

            Text(count == 0 ? "-" : "\(count)")
                .font(.system(size: 100, weight: .bold, design: .rounded))
                .foregroundColor(count == 8 ? .green : .blue)   // ternary (Lab 1)

            Text(countHint)
                .foregroundColor(.secondary)

            Button {
                tapBeat()
            } label: {
                Text("Tap Beat")
                    .font(.title2)
                    .frame(maxWidth: .infinity)
                    .padding()
            }
            .buttonStyle(.borderedProminent)

            Text("Sections this session: \(sectionsThisSession)")
            Text("Total practiced sections: \(routine.practicedSections)")
                .foregroundColor(.secondary)

            Button("Reset Count") {
                count = 0
            }
            .buttonStyle(.borderedProminent)
            .tint(.gray)

            Spacer()
        }
        .padding()
        .navigationTitle("8-Count Practice")
        .navigationBarTitleDisplayMode(.inline)
    }

    func tapBeat() {
        if count == 8 {
            count = 1          // 8 er por abar 1 theke
        } else {
            count += 1
        }

        if count == 8 {
            sectionsThisSession += 1
            routine.practicedSections += 1
        }
    }
}
