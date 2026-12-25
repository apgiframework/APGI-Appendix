import SwiftUI

struct ApgiMappingView: View {
  private let mappingBody = """
    APGI: Computational specification and biological hypotheses

    The core equations specify computational roles. They do not establish a one-to-one neural implementation. Candidate neural correlates should be presented as hypotheses with evidence appropriate to the measurement and causal claim.

    Core variable | Computational definition | Biological status
    Sₜ | Leaky accumulation of additive, centered, precision-weighted excess magnitudes from standardized exteroceptive and interoceptive errors. The stimulus-free mean is zero; Sₜ may be negative. | Latent computational state. Neural measures such as ramping activity require a declared measurement model; no single brain region or cell type is specified by the core.
    θₜ | Dynamic allostatic state updated by cost minus expected information value, plus a fitted per-ignition increment, then exact mean reversion toward θ₀. | Computational state. A specific circuit implementation remains a hypothesis.
    θ_eff,t | Threshold read-out used in the ignition comparison; defaults to θₜ. Extensions can add modulators without writing them back into θₜ. | Read-out distinction prevents cumulative modulation artifacts; it does not identify a neural substrate.
    Bₜ | Logistic ignition propensity σ(γ_sig[Sₜ − θ_eff,t]). A separate continuous-time hazard samples events. | Candidate signatures and mechanisms require empirical tests. Propensity is not a per-step event probability.

    Strict hard-threshold limit: Accessₜ = 1[Sₜ > θ_eff,t]; equality is subthreshold.

    Neuromodulatory gains, somatic markers, urgency, fast refractoriness, attractor/cusp dynamics, oscillatory binding and reservoir networks are extensions or implementation hypotheses. The core does not require them. A protocol should name which extension it tests and specify its measurements, parameters and analysis in advance.
    """

  var body: some View {
    ScrollView {
      LazyVStack(alignment: .leading, spacing: 20) {
        EnhancedContentCard(
          title: "APGI: Computational and Biological Mapping",
          content: self.mappingBody,
          category: .mathematical,
          hasDataTable: false
        )
      }
      .padding()
    }
  }
}

#Preview {
  ApgiMappingView()
}
