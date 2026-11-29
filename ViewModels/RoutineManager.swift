//
//  RoutineManager.swift
//  ChoreoBook
//
//  Lab 4 er FirestoreManager er motoi (add / get / update / delete).
//  Parthokko: "notes" collection er jaygay protita user er nijer collection:
//      users/{uid}/routines/{routineId}
//  Tai ek user arek user er routine dekhte pay na.
//

import Foundation
import FirebaseAuth
import FirebaseFirestore

class RoutineManager: ObservableObject {
    private var db = Firestore.firestore()
    private var isListening = false      // listener ekbar-i shuru hobe

    @Published var routines = [Routine]()

    // Create Routine
    func addRoutine(routine: Routine) {
        guard let uid = Auth.auth().currentUser?.uid else { return }
        do {
            _ = try db.collection("users").document(uid).collection("routines").addDocument(from: routine)
        } catch {
            print("Error adding routine: \(error)")
        }
    }

    // Read Routines (real-time update)
    func getRoutines() {
        guard let uid = Auth.auth().currentUser?.uid else { return }

        // List screen e prottek bar ferot ashle onAppear abar chole.
        // Listener ekbar shuru hoye gele abar shuru korbo na.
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

    // Update Routine
    func updateRoutine(routine: Routine) {
        guard let uid = Auth.auth().currentUser?.uid else { return }
        guard let routineID = routine.id else { return }
        do {
            try db.collection("users").document(uid).collection("routines").document(routineID).setData(from: routine)
        } catch {
            print("Error updating routine: \(error)")
        }
    }

    // Delete Routine
    func deleteRoutine(routine: Routine) {
        guard let uid = Auth.auth().currentUser?.uid else { return }
        guard let routineID = routine.id else { return }
        db.collection("users").document(uid).collection("routines").document(routineID).delete { error in
            if let error = error {
                print("Error deleting routine: \(error)")
            }
        }
    }

    // Sign out er shomoy call hoy: list khali, porer login e abar listener shuru hobe
    func clear() {
        routines = []
        isListening = false
    }
}
