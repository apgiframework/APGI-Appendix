#if canImport(AppKit)
import AppKit
#elseif canImport(UIKit)
import UIKit
#endif
import Combine
import Foundation
import SwiftUI

// MARK: - App Theme

enum AppTheme: String, CaseIterable, Identifiable {
  case light = "Light"
  case dark = "Dark"
  case system = "System"

  var id: String {
    rawValue
  }

  var icon: String {
    switch self {
    case .light: return "sun.max.fill"
    case .dark: return "moon.fill"
    case .system: return "circle.lefthalf.filled"
    }
  }

  var colorScheme: ColorScheme? {
    switch self {
    case .light: return .light
    case .dark: return .dark
    case .system: return nil
    }
  }
}

// MARK: - Theme Manager

class ThemeManager: ObservableObject {
  static let shared = ThemeManager()

  @Published var selectedTheme: AppTheme = .light {
    didSet {
      // Immediately apply theme change across all windows
      self.applyTheme()
      // Save settings immediately for persistence
      UserDefaults.standard.set(self.selectedTheme.rawValue, forKey: "selectedTheme")
    }
  }

  @AppStorage("highContrastMode") var highContrastMode: Bool = false
  @AppStorage("contentFontSize") var fontSize: Double = 16.0
  @AppStorage("enableAnimations") var enableAnimations: Bool = true
  @AppStorage("sidebarVisible") var sidebarVisible: Bool = true
  @AppStorage("focusModeEnabled") var focusModeEnabled: Bool = false
  @AppStorage("accentColorHex") private var accentColorHex: String = "#0056B3"

  var selectedAccentHex: String {
    let value = accentColorHex.uppercased()
    return value == "#00B4FF" ? "#0056B3" : value
  }

  var selectedThemeColor: Color {
    get {
      let lightHex = self.selectedAccentHex
      let darkHex: String
      switch lightHex.uppercased() {
      case "#0056B3", "#007AFF": darkHex = "#72B7FF"
      case "#6633CC", "#AF52DE": darkHex = "#C3A6FF"
      case "#087443", "#34C759": darkHex = "#65D6A0"
      case "#8A5700", "#FF9500": darkHex = "#FFD166"
      case "#B42318", "#FF2D55": darkHex = "#FF8A80"
      default: darkHex = "#9CCBFF"
      }
      return Color.adaptive(lightHex: lightHex, darkHex: darkHex)
    }
    set {
      accentColorHex = newValue.toHex() ?? "#0056B3"
      objectWillChange.send()
    }
  }
  @AppStorage("autoSaveBookmarks") var autoSaveBookmarks: Bool = true

  // Dynamic Type scaled metrics
  @ScaledMetric(relativeTo: .body) var bodyFontSize: CGFloat = 16
  @ScaledMetric(relativeTo: .headline) var headlineFontSize: CGFloat = 20
  @ScaledMetric(relativeTo: .title) var titleFontSize: CGFloat = 30
  @ScaledMetric(relativeTo: .title2) var title2FontSize: CGFloat = 22
  @ScaledMetric(relativeTo: .title3) var title3FontSize: CGFloat = 20
  @ScaledMetric(relativeTo: .caption) var captionFontSize: CGFloat = 14
  @ScaledMetric(relativeTo: .footnote) var footnoteFontSize: CGFloat = 14

  var backgroundColor: Color {
    .spaceBlack
  }

  private init() {
    // Preserve the app's Light default on first launch; System remains an explicit option.
    if UserDefaults.standard.string(forKey: "selectedTheme") == nil {
        self.selectedTheme = .light
    } else {
        self.loadSettings()
    }
    self.setupAutoSave()
  }

  private func setupAutoSave() {
    #if os(macOS)
    NotificationCenter.default.addObserver(
      forName: NSApplication.didResignActiveNotification,
      object: nil,
      queue: .main
    ) { [weak self] _ in
      Task { @MainActor [weak self] in
        self?.saveSettings()
      }
    }
    #endif
  }

  func applyTheme() {
    #if os(macOS)
    switch self.selectedTheme {
    case .light:
      NSApp.appearance = NSAppearance(named: .aqua)
    case .dark:
      NSApp.appearance = NSAppearance(named: .darkAqua)
    case .system:
      NSApp.appearance = nil
    }
    #endif
  }

  private func loadSettings() {
    if let themeRaw = UserDefaults.standard.string(forKey: "selectedTheme"),
      let theme = AppTheme(rawValue: themeRaw) {
      self.selectedTheme = theme
    }

    self.highContrastMode = UserDefaults.standard.bool(forKey: "highContrastMode")
    self.fontSize = UserDefaults.standard.object(forKey: "contentFontSize") as? Double ?? 15.0
    self.enableAnimations =
      UserDefaults.standard.object(forKey: "enableAnimations") as? Bool ?? true
    self.sidebarVisible = UserDefaults.standard.object(forKey: "sidebarVisible") as? Bool ?? true
    self.focusModeEnabled =
      UserDefaults.standard.object(forKey: "focusModeEnabled") as? Bool ?? false
    self.autoSaveBookmarks =
      UserDefaults.standard.object(forKey: "autoSaveBookmarks") as? Bool ?? true

    self.applyTheme()
  }

  func saveSettings() {
    UserDefaults.standard.set(self.selectedTheme.rawValue, forKey: "selectedTheme")
    UserDefaults.standard.set(self.highContrastMode, forKey: "highContrastMode")
    UserDefaults.standard.set(self.fontSize, forKey: "contentFontSize")
    UserDefaults.standard.set(self.enableAnimations, forKey: "enableAnimations")
    UserDefaults.standard.set(self.sidebarVisible, forKey: "sidebarVisible")
    UserDefaults.standard.set(self.focusModeEnabled, forKey: "focusModeEnabled")
    UserDefaults.standard.set(self.autoSaveBookmarks, forKey: "autoSaveBookmarks")
  }

  func resetToDefaults() {
    self.fontSize = 15.0
    self.enableAnimations = true
    self.sidebarVisible = true
    self.focusModeEnabled = false
    self.autoSaveBookmarks = true
    self.selectedTheme = .system
    self.highContrastMode = false
    self.saveSettings()
  }
}

// MARK: - Theme Extension

extension View {
  func applyTheme() -> some View {
    self.environmentObject(ThemeManager.shared)
  }
}
