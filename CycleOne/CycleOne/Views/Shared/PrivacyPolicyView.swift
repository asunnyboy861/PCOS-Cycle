//
//  PrivacyPolicyView.swift
//  CycleOne
//
//  Created by Antigravity on 3/23/26.
//

import SwiftUI
import WebKit

struct PrivacyPolicyView: View {
    private let policyURL: URL?

    init(
        policyURL: URL? = PrivacyPolicyView.defaultPolicyURL()
    ) {
        self.policyURL = policyURL
    }

    var body: some View {
        Group {
            if let url = policyURL {
                WebView(url: url)
            } else {
                Text("Privacy Policy not found.")
                    .foregroundColor(.secondary)
            }
        }
        .navigationTitle("settings.privacy_policy")
        .navigationBarTitleDisplayMode(.inline)
    }

    static func defaultPolicyURL() -> URL? {
        URL(string: "https://asunnyboy861.github.io/PCOS-Cycle-pravicy/")
    }
}

struct WebView: UIViewRepresentable {
    let url: URL

    static func makeBaseWebView() -> WKWebView {
        WKWebView()
    }

    static func makeRequest(for url: URL) -> URLRequest {
        URLRequest(url: url)
    }

    func makeUIView(context: Context) -> WKWebView {
        Self.makeBaseWebView()
    }

    func updateUIView(_ uiView: WKWebView, context: Context) {
        let request = Self.makeRequest(for: url)
        uiView.load(request)
    }
}
