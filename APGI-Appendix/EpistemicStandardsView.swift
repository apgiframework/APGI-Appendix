import SwiftUI

struct EpistemicStandardsView: View {
  @StateObject private var tableParser = TableParser()
  @State private var parsedTable: ParsedTable?
  @State private var isLoading = false
  @State private var errorMessage: String?

  private let standardsTable = """
    |Independent axis|Allowed labels / currency|How to use it|
    |---|---|---|
    |Epistemic tier|Tier 1: J, W, K, ATP counts · Tier 2: bits, nats, bits/s · Tier 3: AU, seconds, probabilities|Always write “Tier”. AU has no physical conversion without a registered calibration map.|
    |Temporal stratum|L0–L4|Analytical sampling points on a continuous gradient, not fixed anatomical modules.|
    |Falsification severity|A: core · B: component/mechanism · C: peripheral/exploratory|Fixed by registration; do not reclassify after data are seen.|
    |Evidence grade|E0 unspecified · E1 conjecture · E2 indirect · E3 direct preliminary · E4 independent replication · E5 robust multi-method|Attach to a specific claim, not to an inherited theory's reputation.|
    |Record status|Canonical v1.1 · Canonical v1.2 · Registered · Proposed · Extension · Open · Deprecated · Retired|Every registry record has exactly one status.|
    |Verification status|Proved · Tested · Assumed · Empirically-supported · Unresolved|A proof establishes a consequence of definitions; a passing test verifies implementation behavior. Neither is empirical evidence.|
    """

  var body: some View {
    VStack(spacing: 16) {
      if self.isLoading {
        ProgressView("Loading Epistemic Standards...")
          .frame(maxWidth: .infinity, maxHeight: .infinity)
          .padding()
      } else if let errorMessage = errorMessage {
        VStack(spacing: 12) {
          Image(systemName: "exclamationmark.triangle")
            .font(.largeTitle)
            .foregroundColor(.orange)
          Text("Error Loading Table")
            .font(.headline)
          Text(errorMessage)
            .font(.body)
            .foregroundColor(.secondary)
            .multilineTextAlignment(.center)
          Button("Retry") {
            self.loadTable()
          }
          .buttonStyle(.borderedProminent)
        }
        .padding()
      } else if let parsedTable = parsedTable {
        VStack(spacing: 0) {
          Text("Epistemic Standards")
            .font(.title2)
            .fontWeight(.semibold)
            .padding(.horizontal, 20)
            .padding(.top, 20)

          APGITableView(table: parsedTable)
            .frame(maxWidth: .infinity, alignment: .topLeading)
            .padding(.horizontal, 20)
            .padding(.bottom, 20)
        }
        .background(Color.primary.opacity(0.05))
        .cornerRadius(12)
        .shadow(color: Color.black.opacity(0.08), radius: 8, x: 0, y: 4)
        .padding()
      } else {
        // Fallback to original display if parsing fails
        EnhancedContentCard(
          title: "Epistemic Standards",
          content: self.standardsTable,
          category: .theoretical,
          hasDataTable: true
        )
        .padding()
      }
    }
    .onAppear {
      self.loadTable()
    }
  }

  private func loadTable() {
    self.isLoading = true
    self.errorMessage = nil

    Task {
      do {
        let table = try tableParser.parseMarkdownTable(self.standardsTable)
        await MainActor.run {
          self.parsedTable = table
          self.isLoading = false
        }
      } catch {
        await MainActor.run {
          self.errorMessage = error.localizedDescription
          self.isLoading = false
        }
      }
    }
  }
}

#Preview {
  EpistemicStandardsView()
}
