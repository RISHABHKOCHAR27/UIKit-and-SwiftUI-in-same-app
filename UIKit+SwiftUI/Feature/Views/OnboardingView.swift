//
//  OnboardingView.swift
//  UIKit+SwiftUI
//
//  Created by Goku on 25/07/26.
//

//3 page SwiftUI onboarding carousel - knows nothing about UIKit.
import SwiftUI

struct OnboardingView: View { /*SwiftUI uses struct unlike classes in UIKit coz:
                               Views are lightWeight.
                               SwiftUI constantly recreates them.
                               Instead of changing the object repeatedly, SwiftUI creates new view values whenever the state changes.
                               */
    let onFinish: () -> Void
    @State private var page = 0
    
    private let pages: [(title: String, subtitle: String, symbol: String)] = [
        ("Welcome to Notes", "Capture your ideas in seconds.", "note.text"),
        ("Scan & Attach", "Add a photo or scan to any note.", "camera"),
        ("Save Links", "Preview web links right inside a note.", "link")
    ]

    var body: some View {
        VStack {
            TabView(selection: $page) {
                ForEach(pages.indices, id: \.self) { i in
                    VStack(spacing: 24) {
                        Image(systemName: pages[i].symbol)
                            .font(.system(size: 80))
                            .foregroundStyle(.tint)
                        Text(pages[i].title)
                            .font(.largeTitle.bold())
                            .multilineTextAlignment(.center)
                        Text(pages[i].subtitle)
                            .font(.title3)
                            .foregroundStyle(.secondary)
                            .multilineTextAlignment(.center)
                    }
                    .padding()
                    .tag(i)//one of the most important parts of a TabView(selection:).
                    //Think of it as giving each page a unique ID so TabView knows which page is currently selected.
                }
            }
            .tabViewStyle(.page)
            .indexViewStyle(.page(backgroundDisplayMode: .always))
            
            Button(action: advance) {
                Text(page == pages.count - 1 ? "Get Started" : "Next")
                    .font(.headline)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(.tint, in: RoundedRectangle(cornerRadius: 14))
                    .foregroundStyle(.white)
            }
            .padding()
        }
    }
    
    private func advance() {
        if page < pages.count - 1 {
            withAnimation { page+=1 }
        } else {
            onFinish()
        }
    }
    
}

#Preview {
    OnboardingView(onFinish: {})
}
