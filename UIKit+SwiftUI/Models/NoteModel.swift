//
//  NoteModel.swift
//  UIKit+SwiftUI
//
//  Created by Goku on 25/07/26.
//
import Foundation

struct Note: Identifiable, Codable, Equatable {
    var id: UUID = UUID() //Identifiable
    var title: String?
    var body: String?
    var linkURL: String?
    var imageData: Data?
    var createdAt: Date = Date()
}
