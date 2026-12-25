import XCTest

@testable import APGI_Appendix

@MainActor
final class APGI_AppendixTests: XCTestCase {

  func testDeepLinkCreation() throws {
    let tab = Tab.methodology
    let url = DeepLinkManager.shared.createURL(for: tab)

    XCTAssertNotNil(url)
    XCTAssertEqual(url?.scheme, "apgi-appendix")
    XCTAssertEqual(url?.host, "content")
    XCTAssertEqual(
      url?.query,
      "section=\(tab.rawValue.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed) ?? "")"
    )
  }

  func testDeepLinkParsing() throws {
    let tab = Tab.mathematicalModel
    let urlString =
      "apgi-appendix://content?section=\(tab.rawValue.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed) ?? "")"
    let url = URL(string: urlString)
    guard let url = url else {
      XCTFail("Failed to create URL from string: \(urlString)")
      return
    }

    let parsedTab = DeepLinkManager.shared.parseTab(from: url)
    XCTAssertEqual(parsedTab, tab)
  }

  func testInvalidDeepLinkParsing() throws {
    let invalidUrls = [
      "http://google.com",
      "apgi-appendix://wrong-host?section=Methodology",
      "wrong-scheme://content?section=Methodology",
      "apgi-appendix://content?wrong-param=Methodology",
      "apgi-appendix://content?section=NonExistentSection"
    ]

    for urlString in invalidUrls {
      guard let url = URL(string: urlString) else {
        XCTFail("Failed to create URL from string: \(urlString)")
        continue
      }
      XCTAssertNil(DeepLinkManager.shared.parseTab(from: url), "Should be nil for: \(urlString)")
    }
  }

  func testAllTabsDeepLinkRoundTrip() throws {
    for tab in Tab.allCases {
      let url = DeepLinkManager.shared.createURL(for: tab)
      XCTAssertNotNil(url)
      guard let url = url else {
        XCTFail("URL should not be nil for tab: \(tab.rawValue)")
        continue
      }
      let parsedTab = DeepLinkManager.shared.parseTab(from: url)
      XCTAssertEqual(parsedTab, tab, "Round trip failed for: \(tab.rawValue)")
    }
  }

  func testURLPolicy() async {
    let allowed = await URLValidator.shared.validateURL("https://apgiframework.com")
    XCTAssertTrue(allowed)
    for url in ["http://apgiframework.com", "https://untrusted.example", "https://apgiframework.com.evil.example", "https://user@apgiframework.com", "https://github.com/untrusted/repo", "https://apgiframework.com:8080"] {
      let allowed = await URLValidator.shared.validateURL(url)
      XCTAssertFalse(allowed, url)
    }
  }

  func testGateTableRendersPendingResults() throws {
    let table = try IdentifiabilityGateTable.load()
    XCTAssertEqual(table.gates.map(\.id), ["K7a", "K7c"])
    XCTAssertTrue(table.gates.allSatisfy { $0.status == "PENDING" })
    XCTAssertTrue(table.renderedText.contains("dynamic ignition threshold"))
    XCTAssertFalse(table.renderedText.contains("Structurally Identifiable Model"))
  }

  func testPublishedGateTableRendersResultsAndD2() throws {
    let json = #"""
      {"version":"2027.1","evidenceStatus":"published","source":"gate-table.yaml",
       "d2Decision":"D2: framework repository","gates":[
       {"id":"K7a","status":"PASS","description":"Structural identifiability","result":"rank 7/7"},
       {"id":"K7c","status":"FAIL","description":"Parameter recovery","result":"r below 0.8"}]}
      """#
    let table = try JSONDecoder().decode(IdentifiabilityGateTable.self, from: Data(json.utf8))
    XCTAssertTrue(table.isPublished)
    XCTAssertTrue(table.renderedText.contains("K7c: FAIL"))
    XCTAssertTrue(table.renderedText.contains("D2 decision: D2: framework repository"))
    XCTAssertTrue(table.renderedText.contains("θₜ is the dynamic ignition threshold. θ₀ is its baseline."))
  }

  func testIgnitionSignFixtures() throws {
    let url = try XCTUnwrap(Bundle.main.url(forResource: "ignition-fixtures", withExtension: "json"))
    let fixtures = try JSONDecoder().decode(IgnitionFixtures.self, from: Data(contentsOf: url))
    let core = APGICore(config: APGIConfiguration())
    for v in fixtures.vectors {
      XCTAssertEqual(core.computeIgnitionProbability(surprise: v.surprise, threshold: v.threshold,
        alpha: v.gamma_sig), v.expected, accuracy: fixtures.tolerance)
    }
  }

  func testBuiltAppRegistersDeepLinksAndReferencePack() throws {
    let types = try XCTUnwrap(Bundle.main.object(forInfoDictionaryKey: "CFBundleURLTypes") as? [[String: Any]])
    XCTAssertTrue(types.contains { ($0["CFBundleURLSchemes"] as? [String])?.contains("apgi-appendix") == true })
    XCTAssertNotNil(Bundle.main.url(forResource: "reference-pack", withExtension: "json"))
  }
}

private struct IgnitionFixtures: Decodable {
  struct Vector: Decodable {
    let surprise: Float
    let threshold: Float
    let gamma_sig: Float
    let expected: Float
  }
  let tolerance: Float
  let vectors: [Vector]
}
