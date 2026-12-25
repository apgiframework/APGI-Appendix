import SwiftUI

struct ThermodynamicEfficiencyView: View {
  private let efficiencyBody = """
    Thermodynamic and information bridges in APGI

    The thermodynamic bridge is an extension, not a load-bearing commitment of the minimal core. APGI does not claim that its equations demonstrate energetic necessity, thermodynamic optimality or measured neural efficiency.

    Quantity | Definition | Evidence needed / limit
    Energy per broadcast bit | e_bit = E_event / N_b (J/bit) | Requires a declared event boundary, calibrated energy measurement and information estimator with uncertainty.
    ATP per information bit | κ = e_bit / |ΔG_ATP| (ATP/bit) | No canonical value is adopted. Compare only measurements at the same declared level of description.
    Erasure-consistency ratio | R_L = E_event / (N_erase·k_B·T_env·ln 2) | A consistency check, not a direct measure of neural efficiency or proof that neural computation performs bit erasure.
    Landauer bound | E_L = k_B·T_env·ln 2; ≈ 2.97×10⁻²¹ J/bit at 310 K | Physical lower bound for logically irreversible erasure under the stated assumptions; it is not the measured cost of an APGI event.

    APGI separates three currencies: Tier 1 physical quantities (J, W, K, ATP counts), Tier 2 information quantities (bits, nats, bits/s), and Tier 3 algorithmic quantities (AU, seconds, probabilities). Mapping between tiers requires an explicit calibrated bridge. In particular, AU-to-nat scaling alone does not supply a bit count.

    Claims that conscious processing has a particular metabolic cost, that thresholded processing saves a stated fraction of energy, or that APGI is more efficient than alternatives require direct, appropriately controlled evidence. Such claims are not established by the model equations or Landauer's bound.
    """

  var body: some View {
    EnhancedContentCard(
      title: "Thermodynamic Bridges: Definitions and Limits",
      content: self.efficiencyBody,
      category: .applications,
      hasDataTable: true
    )
    .padding()
  }
}

#Preview {
  ThermodynamicEfficiencyView()
}
