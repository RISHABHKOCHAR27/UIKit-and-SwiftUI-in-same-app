//
//  SettingsView.swift
//  UIKit+SwiftUI
//
//  Created by Goku on 25/07/26.
//

import SwiftUI

struct SettingsView: View {
    
    @ObservedObject private var store = NoteStore.shared
    @AppStorage("useLargeText") private var useLargeText = false
    @AppStorage("hasCompletedOnboarding") private var hasCompletedOnboarding = true
    var body: some View {
        // This screen is hosted directly (not inside a UINavigationController), so it brings its own NavigationStack for the title bar.
        NavigationStack {
            Form {
                Section("Appearance") {
                    Toggle("Use Large Text", isOn: $useLargeText)
                }
                Section("Data") {
                    LabeledContent("Saved Notes", value: "\(store.notes.count)")
                }
                Section {
                    Button("Replay Onboarding") {
                        hasCompletedOnboarding = false
                    }
                    Text("Relaunch the app to see onboarding again.")
                        .font(.footnote)
                        .foregroundStyle(.secondary)
                }
            }
            .navigationTitle("Settings")
        }
    }
}

#Preview {
    SettingsView()
}
