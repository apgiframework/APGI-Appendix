import SwiftUI
#if os(iOS)
import UIKit
import UniformTypeIdentifiers

typealias NSColor = UIColor
typealias NSFont = UIFont

extension UIColor {
  static var controlBackgroundColor: UIColor { .secondarySystemBackground }
  static var windowBackgroundColor: UIColor { .systemBackground }
  static var textBackgroundColor: UIColor { .secondarySystemBackground }
  static var textColor: UIColor { .label }
}

struct NSWorkspace {
  static let shared = NSWorkspace()
  private init() {}

  func open(_ url: URL) {
    UIApplication.shared.open(url)
  }

  func selectFile(_ filename: String, inFileViewerRootedAtPath _: String) {
    UIApplication.shared.open(URL(fileURLWithPath: filename))
  }
}

final class NSPasteboard {
  struct PasteboardType: Hashable {
    let rawValue: String
    static let string = PasteboardType(rawValue: UTType.plainText.identifier)
    static let rtf = PasteboardType(rawValue: UTType.rtf.identifier)
    static let html = PasteboardType(rawValue: UTType.html.identifier)
    static let rtfd = PasteboardType(rawValue: "com.apple.flat-rtfd")
    static let URL = PasteboardType(rawValue: UTType.url.identifier)
  }

  static let general = NSPasteboard()
  private var storedTypes: [PasteboardType] = []
  private var item: [String: Any] = [:]
  var types: [PasteboardType]? { storedTypes }

  func clearContents() {
    UIPasteboard.general.items = []
    item = [:]
    storedTypes = []
  }

  func setString(_ value: String, forType type: PasteboardType) {
    if type == .string || type == .URL {
      item[type.rawValue] = value
      UIPasteboard.general.setItems([item])
    }
    if !storedTypes.contains(type) { storedTypes.append(type) }
  }

  func setData(_ value: Data, forType type: PasteboardType) {
    item[type.rawValue] = value
    UIPasteboard.general.setItems([item])
    if !storedTypes.contains(type) { storedTypes.append(type) }
  }
}
#endif

enum APGIPlatformColor {
  static var textBackground: Color {
    #if os(macOS)
    Color(nsColor: .textBackgroundColor)
    #else
    Color(uiColor: .secondarySystemBackground)
    #endif
  }
}
