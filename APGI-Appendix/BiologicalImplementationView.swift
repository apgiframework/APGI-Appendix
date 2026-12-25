import Combine
import SwiftUI

struct BiologicalImplementationView: View {
  private let implementationBody = """
    Biological implementation status

    APGI defines a computational core and distinguishes it from implementation hypotheses. The core does not specify one brain region, cell type, receptor or neural circuit for Sₜ, θₜ or Bₜ. Proposed biological mappings require independent measurement and causal evidence.

    Computational variable | What APGI specifies | Biological interpretation status
    Sₜ | Centered, precision-weighted excess drive accumulated over time. | Neural ramping or population activity may be candidate measurements; the latent state is not directly observed and needs a measurement model.
    θₜ | Allostatic threshold state driven by cost minus value, with recovery toward θ₀. | Candidate metabolic, arousal and circuit correlates are hypotheses, not established implementations.
    Πᵉ, Πⁱ | Clamped precision estimates and relative gains; neuromodulatory terms are explicitly parameterized. | ACh and NE roles are context-dependent hypotheses, not exclusive one-to-one mappings.
    Bₜ | Ignition propensity; event sampling follows the declared hazard or a protocol-specific decision window. | Attractor, dendritic-spike and oscillatory mechanisms are implementation hypotheses.

    Optional extensions | Status
    Somatic-marker estimate, dopaminergic bias, NE threshold coupling, serotonergic offset, fast refractory term, urgency, multiscale dynamics, oscillatory synchrony and reservoir readout | Extensions that must be named and declared in the protocol; none is required in every APGI test.

    Clinical boundary
    Candidate biomarkers require registered predictions, validated measurements, independent replication and appropriate clinical validation. The APGI framework does not currently provide a validated diagnostic or treatment classifier.
    """

  var body: some View {
    EnhancedContentCard(
      title: "Biological Implementation: Hypotheses and Evidence",
      content: self.implementationBody,
      category: SectionCategory.biological,
      hasDataTable: true
    )
    .padding()
  }
}

#Preview {
  BiologicalImplementationView()
}
