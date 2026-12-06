import Foundation
import PDFKit
import WebKit
import XCTest
@testable import ViewMD

final class PDFExportSmokeTests: XCTestCase {
    @MainActor
    func testPreviewExportsRenderedMarkdownBesideSource() async throws {
        let directory = FileManager.default.temporaryDirectory
            .appendingPathComponent(UUID().uuidString, isDirectory: true)
        try FileManager.default.createDirectory(at: directory, withIntermediateDirectories: true)
        defer { try? FileManager.default.removeItem(at: directory) }

        let source = directory.appendingPathComponent("field-notes.md")
        let markdown = "# Field notes\n\nThe sample belongs in the exported PDF."
        try markdown.write(to: source, atomically: true, encoding: .utf8)
        let configuration = WKWebViewConfiguration()
        configuration.websiteDataStore = .nonPersistent()
        let webView = WKWebView(frame: CGRect(x: 0, y: 0, width: 960, height: 800), configuration: configuration)
        let loaded = expectation(description: "WebKit loaded the rendered document")
        let navigation = PreviewNavigation(loaded: loaded)
        webView.navigationDelegate = navigation
        webView.loadHTMLString(MarkdownRenderer().renderFullPage(markdown), baseURL: directory)
        await fulfillment(of: [loaded], timeout: 15)
        if let failure = navigation.failure { throw failure }
        XCTAssertTrue(navigation.finished)
        guard navigation.finished else { return }

        let output = try await PDFExportService().export(webView: webView, sourceURL: source)
        XCTAssertEqual(output, directory.appendingPathComponent("field-notes.pdf"))
        let pdf = try XCTUnwrap(PDFDocument(url: output))
        let text = try XCTUnwrap(pdf.string)
        XCTAssertTrue(text.contains("Field notes"))
        XCTAssertTrue(text.contains("The sample belongs in the exported PDF."))
    }
}

@MainActor
private final class PreviewNavigation: NSObject, WKNavigationDelegate {
    let loaded: XCTestExpectation
    var failure: Error?
    var finished = false

    init(loaded: XCTestExpectation) {
        self.loaded = loaded
    }

    func webView(_ webView: WKWebView, didFinish navigation: WKNavigation!) {
        finished = true
        loaded.fulfill()
    }

    func webView(_ webView: WKWebView, didFailProvisionalNavigation navigation: WKNavigation!, withError error: Error) {
        failure = error
        loaded.fulfill()
    }

    func webView(_ webView: WKWebView, didFail navigation: WKNavigation!, withError error: Error) {
        failure = error
        loaded.fulfill()
    }
}
