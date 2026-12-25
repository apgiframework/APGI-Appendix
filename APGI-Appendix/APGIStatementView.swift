import SwiftUI

struct APGIStatementView: View {
  private let statementBody = """
    APGI is a computational theory of access consciousness: the availability of information for flexible report, decision and deliberate control. It proposes that access occurs when precision-weighted prediction-error signals accumulate past a decision threshold. The threshold is dynamic and is regulated by metabolic cost, expected information value, bodily state and neuromodulatory context.

    The framework's minimal core makes two commitments. First, access has a steep, probabilistic transition near a decision boundary rather than being only a graded increase in processing. Second, the decision threshold is an allostatic state whose level and recovery depend on current cost and anticipated information value. Its canonical drive combines centered excess magnitudes from exteroceptive and interoceptive channels and accumulates them over time.

    APGI's target is access consciousness. The framework does not, by itself, establish phenomenal consciousness, subjective experience or a complete theory of consciousness. Its equations are a computational specification; they do not show that the brain literally computes in that notation. Predictive processing, global workspace, interoceptive inference, somatic markers, recurrent dynamics and reservoir computing are inherited or auxiliary mechanisms. Agreement with those ideas does not count as evidence for APGI's distinctive commitments.

    The minimal core is distinct from extensions such as temporal strata, oscillatory binding, reservoir dynamics, valence transforms, urgency, fast refractoriness, cross-channel normalization, anticipatory cost, thermodynamic bridges and clinical biomarkers. Temporal strata L0–L4 are analytical sampling points on a continuous gradient (10–100 ms; 100 ms–3 s; 1–30 min; hours–days; months–years), not fixed anatomical modules. An APGI analysis should state whether it tests the core or a named extension. Each extension requires evidence appropriate to its measurement and causal claims.

    APGI does not claim that HEP is already a valid measure of interoceptive precision; that each neuromodulator has one exclusive computational role; that temporal strata are fixed anatomical modules; that spectral slopes uniquely identify consciousness; or that thermodynamic calculations directly measure neural efficiency. Its clinical classifiers are not validated for diagnosis or treatment. A formal proof establishes consequences of definitions, and a passing test verifies an implementation property; neither is empirical evidence that APGI describes the brain.
    """

  var body: some View {
    EnhancedContentCard(
      title: "APGI: Scope and Core Commitments",
      content: self.statementBody,
      category: SectionCategory.theoretical,
      hasDataTable: false
    )
    .padding(APGISpacing.lg)
  }
}

#Preview {
  APGIStatementView()
}
