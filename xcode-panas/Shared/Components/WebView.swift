import SwiftUI
import Combine
import WebKit

public final class WebBrowserController: ObservableObject {
	public let webView: WKWebView
	private let initialHost: String?
	private let allowsBackForward: Bool

	public init(initialURL: URL, allowsBackForward: Bool = true) {
		let config = WKWebViewConfiguration()
		self.webView = WKWebView(frame: .zero, configuration: config)
		self.initialHost = initialURL.host
		self.allowsBackForward = allowsBackForward
		self.webView.allowsBackForwardNavigationGestures = allowsBackForward
		self.load(initialURL)
	}

	@discardableResult
	public func load(_ url: URL) -> WKNavigation? {
		let request = URLRequest(url: url)
		return webView.load(request)
	}

	public func goBack() { if webView.canGoBack { webView.goBack() } }
	public func goForward() { if webView.canGoForward { webView.goForward() } }

	fileprivate func shouldOpenExternally(_ url: URL) -> Bool {
		guard let scheme = url.scheme?.lowercased() else { return false }
		guard scheme == "http" || scheme == "https" else { return true }
		let host = url.host?.lowercased()
		return host != initialHost?.lowercased()
	}
}

public struct WebView: View {
	private let controller: WebBrowserController

	public init(url: URL, allowsBackForward: Bool = true) {
		self.controller = WebBrowserController(initialURL: url, allowsBackForward: allowsBackForward)
	}

	@discardableResult
	public func load(url: URL) -> WebView {
		controller.load(url)
		return self
	}

	public var body: some View {
		Representable(controller: controller)
	}
}

private struct Representable: ViewRepresentable {
	let controller: WebBrowserController

	#if os(iOS)
	typealias PlatformView = WKWebView
	#elseif os(macOS)
	typealias PlatformView = WKWebView
	#endif

	func makeCoordinator() -> Coordinator { Coordinator(controller: controller) }
}

#if os(iOS)
private protocol ViewRepresentable: UIViewRepresentable {
	associatedtype PlatformView = WKWebView
}

private extension Representable {
	func makeUIView(context: Context) -> WKWebView {
		controller.webView.navigationDelegate = context.coordinator
		return controller.webView
	}

	func updateUIView(_ uiView: WKWebView, context: Context) {
		uiView.allowsBackForwardNavigationGestures = controller.webView.allowsBackForwardNavigationGestures
	}
}

private extension Representable {
	final class Coordinator: NSObject, WKNavigationDelegate {
		private weak var controller: WebBrowserController?
		init(controller: WebBrowserController) { self.controller = controller }

		func webView(_ webView: WKWebView, decidePolicyFor navigationAction: WKNavigationAction, decisionHandler: @escaping (WKNavigationActionPolicy) -> Void) {
			guard let url = navigationAction.request.url, let controller = controller else { decisionHandler(.allow); return }
			let isTargetingNewWindow = navigationAction.targetFrame == nil
			if isTargetingNewWindow || controller.shouldOpenExternally(url) {
				UIApplication.shared.open(url)
				decisionHandler(.cancel)
				return
			}
			decisionHandler(.allow)
		}
	}
}
#endif

#if os(macOS)
import AppKit

private protocol ViewRepresentable: NSViewRepresentable {
	associatedtype PlatformView = WKWebView
}

private extension Representable {
	func makeNSView(context: Context) -> WKWebView {
		controller.webView.navigationDelegate = context.coordinator
		return controller.webView
	}

	func updateNSView(_ nsView: WKWebView, context: Context) {
		nsView.allowsBackForwardNavigationGestures = controller.webView.allowsBackForwardNavigationGestures
	}
}

private extension Representable {
	final class Coordinator: NSObject, WKNavigationDelegate {
		private weak var controller: WebBrowserController?
		init(controller: WebBrowserController) { self.controller = controller }

		func webView(_ webView: WKWebView, decidePolicyFor navigationAction: WKNavigationAction, decisionHandler: @escaping (WKNavigationActionPolicy) -> Void) {
			guard let url = navigationAction.request.url, let controller = controller else { decisionHandler(.allow); return }
			let isTargetingNewWindow = navigationAction.targetFrame == nil
			if isTargetingNewWindow || controller.shouldOpenExternally(url) {
				NSWorkspace.shared.open(url)
				decisionHandler(.cancel)
				return
			}
			decisionHandler(.allow)
		}
	}
}
#endif
