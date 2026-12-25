import SwiftUI

struct PsychiatricDisordersView: View {
  private let disordersBody = """
    Clinical mappings are not established.

    No disorder-specific parameter table is available in this section. The former
    treatment and biomarker tables were withdrawn pending evidence review.

    APGI does not establish diagnostic thresholds or treatment recommendations
    for ADHD, ASD, schizophrenia, depression, anxiety, PTSD, or disorders of
    consciousness. Model parameters must not be used to infer a person's diagnosis,
    clinical state, or response to treatment.
    """

  var body: some View {
    EnhancedContentCard(
      title: "Clinical Applications: Evidence Limits",
      content: self.disordersBody,
      category: .applications,
      hasDataTable: false
    )
    .padding()
  }
}

#Preview {
  PsychiatricDisordersView()
}
