import SwiftUI
import WebKit

struct WebView: UIViewRepresentable {
    func makeUIView(context: Context) -> WKWebView {
        let config = WKWebViewConfiguration()

        // Cho phép gọi API ra ngoài từ file local
        config.setValue(true,
            forKey: "allowUniversalAccessFromFileURLs")

        // Cho phép mic và audio
        config.allowsInlineMediaPlayback = true
        config.mediaTypesRequiringUserActionForPlayback = []

        let webView = WKWebView(
            frame: .zero, configuration: config)
        webView.scrollView.bounces = false
        webView.scrollView.showsVerticalScrollIndicator = false
        webView.customUserAgent = "Mozilla/5.0 (iPhone; CPU iPhone OS 17_0 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/17.0 Mobile/15E148 Safari/604.1"

        if let url = Bundle.main.url(
            forResource: "money-tracker_4",
            withExtension: "html"
        ) {
            webView.loadFileURL(url,
                allowingReadAccessTo:
                    url.deletingLastPathComponent())
        }
        return webView
    }
    func updateUIView(_ uiView: WKWebView,
        context: Context) {}
}

struct ContentView: View {
    var body: some View {
        WebView()
            .ignoresSafeArea()
    }
}
