import SwiftUI

struct HowToUseView: View {
  private struct Step {
    let title: String
    let description: String
    let symbol: String
  }

  private let steps: [Step] = [
    Step(title: "Browse topics", description: "Swipe the topic bar at the bottom to explore every section, or use the sidebar on wider screens.", symbol: "books.vertical"),
    Step(title: "Search the appendix", description: "Use Search in the toolbar to find terms across the framework. On Mac, press Command–F.", symbol: "magnifyingglass"),
    Step(title: "Explore related sections", description: "Open a topic and follow its related sections to move through connected ideas.", symbol: "arrow.triangle.branch"),
    Step(title: "Adjust your experience", description: "Open Settings to change appearance, text size, privacy, and other app preferences.", symbol: "gearshape")
  ]

  var body: some View {
    ScrollView {
      VStack(alignment: .leading, spacing: 24) {
        VStack(alignment: .leading, spacing: 8) {
          Label("How to use the app", systemImage: "questionmark.circle.fill")
            .font(.largeTitle.bold())
          Text("A quick guide to finding and exploring the APGI Appendix.")
            .font(.body)
            .foregroundStyle(.secondary)
        }

        VStack(spacing: 14) {
          ForEach(Array(self.steps.enumerated()), id: \.offset) { index, step in
            HStack(alignment: .top, spacing: 14) {
              Image(systemName: step.symbol)
                .font(.title3)
                .foregroundStyle(Color.accentColor)
                .frame(width: 30)
              VStack(alignment: .leading, spacing: 5) {
                Text("\(index + 1). \(step.title)")
                  .font(.headline)
                Text(step.description)
                  .font(.body)
                  .foregroundStyle(.secondary)
                  .fixedSize(horizontal: false, vertical: true)
              }
              Spacer(minLength: 0)
            }
            .padding(16)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(.thinMaterial, in: RoundedRectangle(cornerRadius: 14))
          }
        }
      }
      .frame(maxWidth: 680, alignment: .leading)
      .padding(20)
      .frame(maxWidth: .infinity, alignment: .top)
    }
    .background(Color.spaceBlack)
  }
}

#Preview {
  HowToUseView()
}
