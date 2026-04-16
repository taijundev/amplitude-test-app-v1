//
//  WebViewTestView.swift
//  amplitude-test-app
//

import SwiftUI
import WebKit
import Experiment

struct WebViewTestView: View {
    let experiment: ExperimentClient
    let userId: String?
    @State private var loadedURL: URL? = nil
    @State private var isLoading = false

    private static let baseURL = "https://taijundev.github.io/taijundev/amplitude-test.html"

    var body: some View {
        Group {
            if let url = loadedURL {
                WebView(url: url, isLoading: $isLoading, experiment: experiment)
                    .overlay {
                        if isLoading {
                            ProgressView()
                                .scaleEffect(1.5)
                                .frame(maxWidth: .infinity, maxHeight: .infinity)
                                .background(Color.black.opacity(0.05))
                        }
                    }
            } else {
                ProgressView()
            }
        }
        .navigationTitle("WebView Test")
        .navigationBarTitleDisplayMode(.inline)
        .onAppear { loadAmplitudeTestPage() }
    }

    private func loadAmplitudeTestPage() {
        guard var components = URLComponents(string: Self.baseURL) else { return }
        if let userId, !userId.isEmpty {
            components.queryItems = [URLQueryItem(name: "userId", value: userId)]
        }
        loadedURL = components.url
    }
}

struct WebView: UIViewRepresentable {
    let url: URL
    @Binding var isLoading: Bool
    let experiment: ExperimentClient

    func makeCoordinator() -> Coordinator { Coordinator(self) }

    func makeUIView(context: Context) -> WKWebView {
        let config = WKWebViewConfiguration()
        config.userContentController.add(context.coordinator, name: "amplitudeExperiment")
        let webView = WKWebView(frame: .zero, configuration: config)
        webView.navigationDelegate = context.coordinator
        return webView
    }

    func updateUIView(_ webView: WKWebView, context: Context) {
        let request = URLRequest(url: url)
        if webView.url != url {
            webView.load(request)
        }
    }

    class Coordinator: NSObject, WKNavigationDelegate, WKScriptMessageHandler {
        var parent: WebView

        init(_ parent: WebView) { self.parent = parent }

        func userContentController(_ userContentController: WKUserContentController, didReceive message: WKScriptMessage) {
            guard message.name == "amplitudeExperiment",
                  let body = message.body as? [String: String],
                  let flagKey = body["flagKey"],
                  let variantValue = body["variant"]
            else { return }

            print("[Experiment] Web → Native 수신: \(flagKey) = \(variantValue)")
            parent.experiment.exposure(key: flagKey)
        }

        func webView(_ webView: WKWebView, didStartProvisionalNavigation navigation: WKNavigation!) {
            parent.isLoading = true
        }

        func webView(_ webView: WKWebView, didFinish navigation: WKNavigation!) {
            parent.isLoading = false
        }

        func webView(_ webView: WKWebView, didFail navigation: WKNavigation!, withError error: Error) {
            parent.isLoading = false
        }

        func webView(_ webView: WKWebView, didFailProvisionalNavigation navigation: WKNavigation!, withError error: Error) {
            parent.isLoading = false
        }
    }
}

#Preview {
    NavigationStack {
        WebViewTestView(
            experiment: Experiment.initializeWithAmplitudeAnalytics(
                apiKey: "client-ZAXnrvfOzA866W08BjyYYp49RK8klVNm",
                config: ExperimentConfigBuilder().build()
            ),
            userId: nil
        )
    }
}
