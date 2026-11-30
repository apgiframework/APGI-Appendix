import SwiftUI

enum UtilityScreen: String, Identifiable {
  case howToUse = "How to use"
  case settings = "Settings"

  var id: String { self.rawValue }

  var icon: String {
    switch self {
    case .howToUse: return "questionmark.circle"
    case .settings: return "gearshape"
    }
  }
}

struct NavigationHeader: View {
  @Binding var selectedTab: Tab
  @Binding var selectedUtilityScreen: UtilityScreen?
  let onTabSelected: (Tab) -> Void

  var body: some View {
    VStack(spacing: 4) {
      HStack(spacing: 8) {
        self.utilityButton(.howToUse, title: "How to use the app")
        self.utilityButton(.settings, title: "Settings")
      }
      .frame(maxWidth: .infinity, alignment: .trailing)
      .padding(.horizontal, 12)

      ScrollView(.horizontal, showsIndicators: false) {
        HStack(spacing: 6) {
          ForEach(Tab.allCases) { tab in
            NavigationButton(
              tab: tab,
              isSelected: self.selectedTab == tab && self.selectedUtilityScreen == nil,
              onTap: { self.onTabSelected(tab) }
            )
          }
        }
        .padding(.horizontal, 8)
      }
      .frame(height: 48)
    }
    .padding(.vertical, 6)
    .background(.bar)
    .overlay(alignment: .top) { Divider() }
  }

  private func utilityButton(_ screen: UtilityScreen, title: String) -> some View {
    Button {
      self.selectedUtilityScreen = screen
    } label: {
      Label(title, systemImage: screen.icon)
        .font(.subheadline.weight(.medium))
        .lineLimit(1)
        .padding(.horizontal, 10)
        .padding(.vertical, 7)
        .background(
          self.selectedUtilityScreen == screen ? Color.accentColor.opacity(0.14) : Color.clear,
          in: Capsule()
        )
    }
    .buttonStyle(.plain)
    .accessibilityLabel(title)
  }
}

struct NavigationButton: View {
  let tab: Tab
  let isSelected: Bool
  let onTap: () -> Void

  var body: some View {
    Button(action: self.onTap) {
      HStack(spacing: 6) {
        Image(systemName: self.tab.icon)
          .font(.system(size: 14, weight: self.isSelected ? .semibold : .regular))
        Text(self.tab.shortTitle)
          .font(.caption.weight(.medium))
          .lineLimit(1)
      }
      .foregroundStyle(self.isSelected ? Color.accentColor : Color.primary)
      .padding(.horizontal, 10)
      .padding(.vertical, 8)
      .background(
        Capsule().fill(self.isSelected ? Color.accentColor.opacity(0.12) : Color.clear)
      )
    }
    .buttonStyle(.plain)
    .accessibilityLabel(self.tab.shortTitle)
  }
}
