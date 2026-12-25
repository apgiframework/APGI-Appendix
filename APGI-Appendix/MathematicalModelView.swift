import SwiftUI

struct MathematicalModelView: View {
  private let modelBody = """
    Scope and status
    APGI is a computational theory of access consciousness: information availability for flexible report, decision and deliberate control. It does not, by itself, establish phenomenal consciousness or subjective experience. Its minimal core has two load-bearing commitments: access has a steep probabilistic transition near a decision boundary, and the decision threshold is dynamically regulated by metabolic cost and expected information value.

    Minimal core: standardized errors and precision
    Exteroceptive and interoceptive prediction errors are standardized against modality-specific reference statistics that exclude the current sample. The reference windows are 5 s and 10 s, respectively. Standardization and precision estimation use separate estimators.
    zᵉₜ = (εᵉₜ − μᵉ_ref,t) / (σᵉ_ref,t + ε_stab)
    zⁱ_eff,t = zⁱₜ + β_DA(t)
    Π_raw = 1 / (Σ + ε_stab);  Π = clip(Π_raw, 0.1, 10)
    Π_rel = Π_eff / Π̄

    Minimal core: centered drive and accumulation
    The core combines both channels additively. The excess-magnitude correction centers stimulus-free drive at zero; S may therefore be negative. Precision is normalized after clamping.
    |z|_ex = |z| − m₀;  m₀ = √(2/π) ≈ 0.7979
    S_inst(t) = Πᵉ_rel,eff(t)|zᵉₜ|_ex + Πⁱ_rel,eff(t)|zⁱ_eff,t|_ex
    Sₜ₊₁ = (1 − λ)Sₜ + λS_inst(t);  λ = 1 − exp(−dt/τ_S)
    τ_S = 0.3 s (working range 0.2–0.5 s); dt ≤ min(τ_S, τ_θ, τ_Π)/10. With a reservoir, τ_res is included in the step-size bound.

    Allostatic threshold
    Cost and expected information value regulate the threshold. A sampled ignition adds the fitted slow increment once; exact exponential recovery follows the allostatic update. θ_floor is 0 by default. The canonical θ₀ default is 0.35 AU with working band 0.25–0.85 AU; θₜ can temporarily leave that band.
    C(t) = c₁S(t) + c₂B(t−1) [+ c₃‖aₜ‖]
    V(t) = v₁|zᵉₜ| + v₂|zⁱ_eff,t|
    θ′ = θₜ + η_θ[C(t) − V(t)] + δ_reset·B(t)
    θₜ₊₁ = max(θ_floor, θ₀ + (θ′ − θ₀)exp(−dt/τ_θ))
    τ_θ = 20 s (working range 10–30 s); fitted coefficients have no adopted values. Cost and value coefficients must use commensurate units.

    Ignition and observation
    Bₜ is a propensity, not a per-step event probability. The canonical continuous-time hazard makes event sampling invariant to the integration step. The strict hard-threshold limit is shown separately.
    θ_eff,t = θₜ by default; declared extensions may modify this read-out without writing back to θₜ.
    Bₜ = σ(γ_sig[Sₜ − θ_eff,t]);  γ_sig = 1/τ_σ
    P(B(t)=1 | state) = 1 − exp(−r_max·Bₜ·dt)
    Accessₜ = 1[Sₜ > θ_eff,t]  (strict; equality is subthreshold)
    The declared v1.2 design point OP-V12 uses γ_sig = 7.5, θ₀ = 0.62 AU and r_max = 10 s⁻¹. It gives σ(−γ_sigθ₀) ≈ 0.0095 and a stimulus-free hazard ≈ 0.095 s⁻¹ before noise. This is a named operating point, not a replacement for the series default θ₀ = 0.35; r_max remains a design value until fitted. Every reported fit or simulation should state γ_sig·θ₀, the baseline propensity and event rate.

    Temporal strata (optional extension)
    L0–L4 are analytical sampling points on a continuous temporal gradient, not fixed anatomical modules: L0 10–100 ms; L1 100 ms–3 s; L2 1–30 min; L3 hours–days; L4 months–years. Level-specific timescales at L2–L4 are ordering priors, not established neurobiology. Temporal strata are an extension and are not required for a minimal-core test.

    Extensions and limits
    Refractoriness r(t), urgency u(t), cross-channel normalization, anticipatory cost, valence Ψ, oscillatory binding, temporal strata, reservoir networks, clinical biomarkers and thermodynamic bridges are extensions or implementation hypotheses, not required ingredients of every APGI test. Protocols should name whether they test the core or an extension. No equation notation implies that the brain literally computes that equation. HEP is not established as an interoceptive-precision measure; a Lean proof, passing numerical test or coverage figure is not empirical evidence. Thermodynamic calculations do not directly measure neural efficiency, and clinical classifiers are not validated for diagnosis or treatment.
    """

  var body: some View {
    EnhancedSectionView(section: self.enhancedSection)
  }

  private var enhancedSection: EnhancedSection {
    EnhancedSection(
      id: "mathematical-model",
      title: "Mathematical Model",
      summary:
        "The APGI minimal core: centered precision-weighted excess error, a dynamic allostatic threshold, and dt-invariant stochastic ignition.",
      icon: Tab.mathematicalModel.icon,
      estimatedReadingTime: "~10 min",
      conceptDiagram: nil,
      subsections: [
        subsection("scope", "Scope and status", "Scope and status", ["Minimal core: standardized errors"]),
        subsection("standardization", "Standardization and precision", "Minimal core: standardized errors and precision", ["Minimal core: centered drive"]),
        subsection("drive", "Centered drive and accumulation", "Minimal core: centered drive and accumulation", ["Allostatic threshold"]),
        subsection("threshold", "Allostatic threshold", "Allostatic threshold", ["Ignition and observation"]),
        subsection("ignition", "Ignition and observation", "Ignition and observation", ["Temporal strata", "Extensions and limits"]),
        subsection("temporal-strata", "Temporal strata", "Temporal strata (optional extension)", ["Extensions and limits"]),
        subsection("extensions", "Extensions and limits", "Extensions and limits", [])
      ],
      relatedSections: [.apgiMapping, .parameterIdentifiability, .neuromodulatoryControl]
    )
  }

  private func subsection(_ id: String, _ title: String, _ marker: String, _ endMarkers: [String])
    -> EnhancedSection.Subsection {
    EnhancedSection.Subsection(
      id: id,
      title: title,
      content: self.extractParagraphs(startingAt: marker, untilAnyOf: endMarkers, from: self.modelBody),
      category: .mathematical,
      hasDataTable: false
    )
  }

  private func extractParagraphs(startingAt marker: String, untilAnyOf endMarkers: [String], from text: String) -> String {
    let lines = text.components(separatedBy: "\n")
    guard let startIndex = lines.firstIndex(where: { $0.trimmingCharacters(in: .whitespaces).hasPrefix(marker) }) else {
      return text
    }
    var collected: [String] = []
    var i = startIndex
    while i < lines.count {
      let trimmed = lines[i].trimmingCharacters(in: .whitespaces)
      if i != startIndex, endMarkers.contains(where: { trimmed.hasPrefix($0) }) { break }
      collected.append(lines[i])
      i += 1
    }
    return collected.joined(separator: "\n").trimmingCharacters(in: .whitespacesAndNewlines)
  }
}

#Preview {
  MathematicalModelView()
}
