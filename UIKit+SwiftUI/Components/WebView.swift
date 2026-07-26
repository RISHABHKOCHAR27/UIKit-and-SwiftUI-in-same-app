//
//  WebView.swift
//  UIKit+SwiftUI
//
//  Created by Goku on 26/07/26.
//

import SwiftUI
import WebKit
// A reusable UIKit component (WKWebView) wrapped for SwiftUI.
// UIViewRepresentable - make a plain UIKit UIView usable in SwiftUI.

struct WebView: UIViewRepresentable {
    let url: URL
    
    func makeUIView(context: Context) -> WKWebView {
        WKWebView()
    }
    
    func updateUIView(_ webView: WKWebView, context: Context) {
        webView.load(URLRequest(url: url))
    }
}
