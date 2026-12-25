import SwiftUI
#if canImport(AppKit)
import AppKit
#elseif canImport(UIKit)
import UIKit
#endif

extension Color {
  // Semantic, appearance-aware colors shared by every screen.
  static let thresholdBlue = Color.adaptive(lightHex: "#0056B3", darkHex: "#72B7FF")
  static let precisionRed = Color.adaptive(lightHex: "#B42318", darkHex: "#FF8A80")
  static let errorYellow = Color.adaptive(lightHex: "#8A5700", darkHex: "#FFD166")
  static let workspacePurple = Color.adaptive(lightHex: "#6633CC", darkHex: "#C3A6FF")
  static let neuromodGreen = Color.adaptive(lightHex: "#087443", darkHex: "#65D6A0")
  static let inactiveSlate = Color.adaptive(lightHex: "#596579", darkHex: "#B4BECC")
  static let onAccent = Color.adaptive(lightHex: "#FFFFFF", darkHex: "#111318")
  static let guidedTourBlue = Color.adaptive(lightHex: "#15386B", darkHex: "#0C1930")
  static let guidedTourPurple = Color.adaptive(lightHex: "#3D256B", darkHex: "#24133D")

  // Legacy names retained for source compatibility; values now follow system appearance.
  static var spaceBlack: Color {
    #if canImport(UIKit)
      Color(uiColor: .systemBackground)
    #elseif canImport(AppKit)
      Color(nsColor: .windowBackgroundColor)
    #else
      Color.primary
    #endif
  }

  static var darkNavy: Color {
    #if canImport(UIKit)
      Color(uiColor: .secondarySystemBackground)
    #elseif canImport(AppKit)
      Color(nsColor: .controlBackgroundColor)
    #else
      Color.secondary
    #endif
  }

  // Legacy mappings for compatibility (aliased to brand colors)
  static let apgiBlue = thresholdBlue
  static let apgiPurple = workspacePurple
  static let apgiGreen = neuromodGreen
  static let apgiOrange = errorYellow
  static let apgiRed = precisionRed

  // Semantic Colors (Mapped to Neural Glow)
  static let apgiSuccess = neuromodGreen
  static let apgiWarning = errorYellow
  static let apgiDanger = precisionRed
  static let apgiInfo = thresholdBlue

  init?(hex: String) {
    var hexSanitized = hex.trimmingCharacters(in: .whitespacesAndNewlines)
    hexSanitized = hexSanitized.replacingOccurrences(of: "#", with: "")

    var rgb: UInt64 = 0

    guard Scanner(string: hexSanitized).scanHexInt64(&rgb) else { return nil }

    let r = Double((rgb & 0xFF0000) >> 16) / 255.0
    let g = Double((rgb & 0x00FF00) >> 8) / 255.0
    let b = Double(rgb & 0x0000FF) / 255.0

    self.init(red: r, green: g, blue: b)
  }

  func toHex() -> String? {
    if self == .thresholdBlue { return "#0056B3" }
    if self == .precisionRed { return "#B42318" }
    if self == .errorYellow { return "#8A5700" }
    if self == .workspacePurple { return "#6633CC" }
    if self == .neuromodGreen { return "#087443" }
    if self == .blue { return "#007AFF" }
    if self == .purple { return "#AF52DE" }
    if self == .green { return "#34C759" }
    if self == .orange { return "#FF9500" }
    if self == .pink { return "#FF2D55" }
    return nil
  }

  static func adaptive(lightHex: String, darkHex: String) -> Color {
    #if canImport(UIKit)
      let lightComponents = self.rgbComponents(from: lightHex)
      let darkComponents = self.rgbComponents(from: darkHex)
      return Color(uiColor: UIColor { @Sendable traits in
        let components = traits.userInterfaceStyle == .dark ? darkComponents : lightComponents
        return UIColor(red: components.red, green: components.green, blue: components.blue, alpha: 1)
      })
    #elseif canImport(AppKit)
      let lightComponents = self.rgbComponents(from: lightHex)
      let darkComponents = self.rgbComponents(from: darkHex)
      return Color(nsColor: NSColor(name: nil) { @Sendable appearance in
        let isDark = appearance.bestMatch(from: [.darkAqua, .aqua]) == .darkAqua
        let components = isDark ? darkComponents : lightComponents
        return NSColor(red: components.red, green: components.green, blue: components.blue, alpha: 1)
      })
    #else
      Color(hex: lightHex) ?? .blue
    #endif
  }

  private struct RGB: Sendable {
    let red: CGFloat
    let green: CGFloat
    let blue: CGFloat
  }

  private static func rgbComponents(from hex: String) -> RGB {
    let sanitized = hex.trimmingCharacters(in: CharacterSet(charactersIn: "#"))
    var value: UInt64 = 0
    Scanner(string: sanitized).scanHexInt64(&value)
    return RGB(
      red: CGFloat((value >> 16) & 0xFF) / 255,
      green: CGFloat((value >> 8) & 0xFF) / 255,
      blue: CGFloat(value & 0xFF) / 255
    )
  }
}

enum APGITypography {
  // Headlines & Titles (Crimson Pro)
  static let display = Font.custom("CrimsonPro-Bold", size: 72)
  static let h1 = Font.custom("CrimsonPro-Bold", size: 48)
  static let h2 = Font.custom("CrimsonPro-SemiBold", size: 30)

  // Body, Labels, Captions (Inter)
  static let h3 = Font.custom("Inter-SemiBold", size: 20)
  static let body = Font.custom("Inter-Regular", size: 16)
  static let label = Font.custom("Inter-Medium", size: 14)
  static let caption = Font.custom("Inter-Regular", size: 14)
  static let micro = Font.custom("Inter-Regular", size: 12)

  // Monospace (Fira Code)
  static let mono = Font.custom("FiraCode-Regular", size: 14)

  // Fallbacks for when fonts aren't loaded in environment
  static func systemHeadline(size: CGFloat) -> Font {
    .system(size: size, weight: .bold, design: .serif)
  }

  static func systemBody(size: CGFloat) -> Font {
    .system(size: size, weight: .regular, design: .default)
  }
}

enum APGISpacing {
  static let unit: CGFloat = 8

  static let xs = unit * 0.5 // 4px
  static let sm = unit       // 8px
  static let md = unit * 2   // 16px
  static let lg = unit * 3   // 24px
  static let xl = unit * 4   // 32px
  static let xxl = unit * 6  // 48px
  static let xxxl = unit * 8 // 64px
  static let giant = unit * 12 // 96px

  // Contextual Spacing
  static let cardPadding: CGFloat = 24
  static let sectionSpacing: CGFloat = 96
  static let componentSpacing: CGFloat = 48
  static let elementSpacing: CGFloat = 24
}

enum APGIRadius {
  static let standard: CGFloat = 12
}
