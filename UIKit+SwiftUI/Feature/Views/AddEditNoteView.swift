//
//  AddEditNoteView.swift
//  UIKit+SwiftUI
//
//  Created by Goku on 25/07/26.
//
import SwiftUI
//Written in SwiftUI, presents UIKit camera view .sheet and previews a link w a WKWebView.
//Writes results straight to NoteStore.
struct AddEditNoteView: View {
    private let store = NoteStore.shared
    private let existingNote: Note?
    private let onDone: () -> Void
    
    @State private var title: String
    @State private var bodyText: String
    @State private var linkURL: String
    @State private var imageData: Data?
    @State private var showingLinkPreview = false
    @State private var showingCamera = false
    
    init(note: Note?, onDone: @escaping () -> Void) {
        self.existingNote = note
        self.onDone = onDone
        _title = State(initialValue: note?.title ?? "")
        _bodyText = State(initialValue: note?.body ?? "")
        _linkURL = State(initialValue: note?.linkURL ?? "")
        _imageData = State(initialValue: note?.imageData)
    }
    
    var body: some View {
        Form {
            Section("Details") {
                TextField("Title", text: $title)
                TextField("Body", text: $bodyText, axis: .vertical)
                    .lineLimit(3...6)
            }
            
            Section("Attachment") {
                if let data = imageData, let uiImage = UIImage(data: data) {
                    Image(uiImage: uiImage)
                        .resizable()
                        .scaledToFit()
                        .frame(maxHeight: 200)
                    Button("Remove Photo", role: .destructive) { imageData = nil }
                }
                Button {
                    showingCamera = true
                } label: {
                    Label(imageData == nil ? "Scan / Add Photo" : "Replace Photo",
                          systemImage: "camera")
                }
            }
            Section("Link") {
                TextField("https://example.com", text: $linkURL)
                    .keyboardType(.URL)
                    .autocorrectionDisabled()
                    .textInputAutocapitalization(.never)
                
                if let url = validURL {
                    Button {
                        showingLinkPreview = true
                    } label: {
                        Label("Preview Link", systemImage: "safari")
                    }
                }
            }
        }
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .confirmationAction) {
                Button("Save", action: save)
                    .disabled(title.isEmpty && bodyText.isEmpty)
            }
        }
    }
    // Only allow http/https links to be previewed.
    private var validURL: URL? {
        guard !linkURL.isEmpty,
              let url = URL(string: linkURL),
              url.scheme == "http" || url.scheme == "https" else { return nil }
        return url
    }

    private func save() {
        if var note = existingNote {
            note.title = title
            note.body = bodyText
            note.linkURL = linkURL.isEmpty ? nil : linkURL
            note.imageData = imageData
            store.update(note)
        } else {
            let note = Note(title: title, body: bodyText, linkURL: linkURL.isEmpty ? nil : linkURL, imageData: imageData)
            store.add(note)
        }
        onDone()
    }
}

#Preview("New Note") {
    NavigationStack {
        AddEditNoteView(
            note: nil,
            onDone: {}
        )
    }
}

#Preview("Edit Note") {
    NavigationStack {
        AddEditNoteView(
            note: Note(
                title: "Shopping List",
                body: "Buy Milk\nBuy Bread\nBuy Fruits",
                linkURL: "https://apple.com",
                imageData: nil
            ),
            onDone: {}
        )
    }
}
