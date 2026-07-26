//
//  NoteStore.swift
//  UIKit+SwiftUI
//
//  Created by Goku on 25/07/26.
//

import Foundation
import Combine //Apple's reactive programming framework. WHen data changes- instead of checking 'anything changed' again n again, UIKit updates automatically.
//NOTE - SwiftUI uses Combine behind the scene.

//Shared data model - mixes SwiftUI, UIKit and Combine.
final class NoteStore: ObservableObject {
    //Singleton - so everyone is on the same page instead of creating multiple instances.
    static let shared = NoteStore()
    @Published private(set) var notes: [Note] = []
    
    private let key = "saved_notes"
    
    private init() { load() }
    
    func add(_ note: Note) {
        notes.insert(note, at: 0)
        save()
    }
    
    func update(_ note: Note) {
        guard let idx = notes.firstIndex(where: { $0.id == note.id }) else { return }
        notes[idx] = note
        save()
    }
    
    func delete(id: UUID) {
        notes.removeAll {$0.id == id}
        save()
    }
    
    private func save() {
        if let data = try? JSONEncoder().encode(notes) { //turns into binary JSON data.
            UserDefaults.standard.set(data, forKey: key)
        }
    }
    
    private func load() {
        guard let data = UserDefaults.standard.data(forKey: key), let decode = try? JSONDecoder().decode([Note].self, from: data) else { return }
        notes = decode
    }
}
