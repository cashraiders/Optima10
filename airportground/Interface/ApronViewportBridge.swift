import SwiftUI
import UIKit
@preconcurrency import WebKit

@MainActor
struct ApronViewportBridge: UIViewRepresentable {
    let url: String
    var onReady: () -> Void = {}
    private let userAgent = apronMakeViewportUserAgent()

    func makeUIView(context: Context) -> WKWebView {
        let surface = WKWebView(frame: .zero, configuration: apronMakeConfiguration())
        apronApplyChrome(surface, coordinator: context.coordinator)
        apronLoadIfValid(surface)

        let refreshControl = UIRefreshControl()
        refreshControl.addTarget(
            context.coordinator,
            action: #selector(ApronViewportPilot.apronPerformPullToRefresh(_:)),
            for: .valueChanged
        )
        refreshControl.tintColor = .black
        surface.scrollView.refreshControl = refreshControl

        return surface
    }

    func updateUIView(_ surface: WKWebView, context: Context) {
        context.coordinator.pane = self
    }

    func makeCoordinator() -> ApronViewportPilot {
        ApronViewportPilot(self)
    }

    func apronReloadPage(_ surface: WKWebView) {
        surface.reload()
    }

    private func apronMakeConfiguration() -> WKWebViewConfiguration {
        let configuration = WKWebViewConfiguration()
        let prefs = WKWebpagePreferences()
        prefs.allowsContentJavaScript = true
        configuration.defaultWebpagePreferences = prefs
        configuration.allowsInlineMediaPlayback = true
        configuration.mediaTypesRequiringUserActionForPlayback = []
        configuration.allowsAirPlayForMediaPlayback = true
        configuration.allowsPictureInPictureMediaPlayback = true
        return configuration
    }

    private func apronApplyChrome(_ surface: WKWebView, coordinator: ApronViewportPilot) {
        surface.navigationDelegate = coordinator
        surface.customUserAgent = userAgent
        surface.allowsBackForwardNavigationGestures = true
        surface.scrollView.showsHorizontalScrollIndicator = false
    }

    private func apronLoadIfValid(_ surface: WKWebView) {
        guard let url = URL(string: url) else { return }
        surface.load(URLRequest(url: url))
    }
}

@MainActor
final class ApronViewportPilot: NSObject, WKNavigationDelegate {
    var pane: ApronViewportBridge

    init(_ pane: ApronViewportBridge) {
        self.pane = pane
    }

    @objc func apronPerformPullToRefresh(_ sender: UIRefreshControl) {
        if let surface = sender.apronFirstSuperviewMatching(WKWebView.self) {
            pane.apronReloadPage(surface)
        }
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) {
            sender.endRefreshing()
        }
    }

    func webView(
        _ webView: WKWebView,
        decidePolicyFor navigationAction: WKNavigationAction,
        decisionHandler: @escaping @MainActor (WKNavigationActionPolicy) -> Void
    ) {
        if navigationAction.request.url != nil {
            ApronPrefsRegistry.lastDestinationURL = pane.url
        }
        decisionHandler(apronNavigationPolicy(for: navigationAction))
    }

    func webView(_ webView: WKWebView, didFinish navigation: WKNavigation!) {
        pane.onReady()
    }

    func webView(_ webView: WKWebView, didFail navigation: WKNavigation!, withError error: Error) {
        pane.onReady()
    }

    func webView(_ webView: WKWebView, didFailProvisionalNavigation navigation: WKNavigation!, withError error: Error) {
        pane.onReady()
    }

    private func apronNavigationPolicy(for navigationAction: WKNavigationAction) -> WKNavigationActionPolicy {
        guard let url = navigationAction.request.url, let scheme = url.scheme else {
            return .allow
        }
        if ApronPathForge.externalSchemes().contains(scheme) {
            UIApplication.shared.open(url)
            return .cancel
        }
        return .allow
    }
}

@MainActor
private func apronMakeViewportUserAgent() -> String {
    let device = UIDevice.current
    let osVersion = device.systemVersion.replacingOccurrences(of: ".", with: "_")
    return """
    Mozilla/5.0 (\(device.model); CPU \(device.model) OS \(osVersion) like Mac OS X) \
    AppleWebKit/605.1.15 (KHTML, like Gecko) Version/\(device.systemVersion) Mobile/15E148 Safari/604.1
    """
}

extension UIView {
    func apronFirstSuperviewMatching<T: UIView>(_ type: T.Type) -> T? {
        if let view = self as? T {
            return view
        }
        return superview?.apronFirstSuperviewMatching(type)
    }
}
