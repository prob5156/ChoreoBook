//
//  RoutineManager.swift
//  ChoreoBook
//

import Foundation
import FirebaseAuth
import FirebaseFirestore

class RoutineManager: ObservableObject {
    private var db = Firestore.firestore()
    private var isListening = false

    @Published var routines = [Routine]()

    func addRoutine(routine: Routine) {
        guard let uid = Auth.auth().currentUser?.uid else { return }
        do {
            _ = try db.collection("users").document(uid).collection("routines").addDocument(from: routine)
        } catch {
            print("Error adding routine: \(error)")
        }
    }

    func getRoutines() {
        guard let uid = Auth.auth().currentUser?.uid else { return }
        guard !isListening else { return }
        isListening = true

        db.collection("users").document(uid).collection("routines")
            .order(by: "createdAt", descending: true)
            .addSnapshotListener { snapshot, error in
                if let error = error {
                    print("Error getting routines: \(error)")
                    return
                }
                self.routines = snapshot?.documents.compactMap { document in
                    try? document.data(as: Routine.self)
                } ?? []
            }
    }

    func updateRoutine(routine: Routine) {
        guard let uid = Auth.auth().currentUser?.uid else { return }
        guard let routineID = routine.id else { return }
        do {
            try db.collection("users").document(uid).collection("routines").document(routineID).setData(from: routine)
        } catch {
            print("Error updating routine: \(error)")
        }
    }

    func deleteRoutine(routine: Routine) {
        guard let uid = Auth.auth().currentUser?.uid else { return }
        guard let routineID = routine.id else { return }
        db.collection("users").document(uid).collection("routines").document(routineID).delete { error in
            if let error = error {
                print("Error deleting routine: \(error)")
            }
        }
    }
}