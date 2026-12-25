import SwiftUI

// GlossaryManager removed - app now uses local glossary data only
// This eliminates the external API dependency on the retired API

struct GlossaryEntry: Identifiable, Hashable, Codable {
  let id: UUID
  let term: String
  let definition: String

  init(id: UUID = UUID(), term: String, definition: String) {
    self.id = id
    self.term = term
    self.definition = definition
  }
}

enum GlossaryData {
  static let entries: [GlossaryEntry] = [
    GlossaryEntry(
      term: "Active Inference",
      definition:
        "An action selection strategy that minimizes expected free energy by selecting policies that balance goal-directed (pragmatic) and information-seeking (epistemic) values. It is the primary mechanism for resolving uncertainty that cannot be handled by perception alone."
    ),
    GlossaryEntry(
      term: "Allostasis",
      definition:
        "Regulation of internal state through changing conditions. In APGI, allostasis is expressed in the dynamic threshold: metabolic-cost deviation and expected information value influence its level, while mean reversion governs recovery."
    ),
    GlossaryEntry(
      term: "Attention",
      definition:
        "A family of processes that select or weight information. APGI treats precision as a computational weighting and proposes neuromodulatory influences, but does not claim that acetylcholine and norepinephrine map exclusively to one precision role in every context."
    ),
    GlossaryEntry(
      term: "Bayesian Inference",
      definition:
        "A normative framework for updating beliefs (posteriors) about hidden states by combining prior knowledge with new evidence (likelihood), weighted by its precision."
    ),
    GlossaryEntry(
      term: "Conscious Access",
      definition:
        "Availability of information for flexible report, decision and deliberate control. This is APGI's target as it does not, by itself, establish phenomenal consciousness or subjective experience."
    ),
    GlossaryEntry(
      term: "Criticality",
      definition:
        "A regime near a phase transition in a dynamical system. Criticality and bifurcation accounts are implementation hypotheses or extensions in APGI; spectral slopes and scale-free properties do not uniquely identify consciousness."
    ),
    GlossaryEntry(
      term: "E/I Balance (Excitation/Inhibition Balance)",
      definition:
        "The balance between excitatory and inhibitory neural activity. APGI does not require a particular E/I mechanism for ignition; thalamocortical, attractor and interneuron accounts are candidate implementation hypotheses that need their own evidence."
    ),
    GlossaryEntry(
      term: "Exteroception",
      definition:
        "Sensing of the external world through vision, audition, somatosensation, taste and smell. In APGI, standardized exteroceptive prediction error and relative precision contribute to the minimal-core drive. A specific neuromodulatory mapping, including acetylcholine effects, is an extension or implementation hypothesis."
    ),
    GlossaryEntry(
      term: "Expected Free Energy",
      definition:
        "A quantity in active inference that is minimized through policy selection. It balances the expected cost of being in a future state (pragmatic value) and the information gain expected from a future state (epistemic value)."
    ),
    GlossaryEntry(
      term: "Fading Memory",
      definition:
        "The exponential decay of information retention over time, reflecting the gradual loss of trace strength in neural representations. Timescale measured as the decay constant (τ) in behavioral or neural data, fitted to an exponential function of the form e^(-t/τ) where t is time and τ is the characteristic decay time, often estimated from delayed-match-to-sample tasks or neural adaptation paradigms."
    ),
    GlossaryEntry(
      term: "Free Energy Principle",
      definition:
        "A theoretical framework stating that self-organizing systems act to minimize an information-theoretic quantity called variational free energy which is an upper bound on surprise. The APGI Framework adopts the FEP as a guiding heuristic for understanding perception and action but remains agnostic about its strongest metaphysical claims."
    ),
    GlossaryEntry(
      term: "Generative Model",
      definition:
        "A model that generates predictions about sensory inputs and can be updated using prediction errors. APGI uses exteroceptive and interoceptive prediction-error channels in its minimal core, while a particular hierarchical neural architecture remains an implementation hypothesis."
    ),
    GlossaryEntry(
      term: "Global Ignition",
      definition:
        "The thresholded access event in APGI's account. In the hard-threshold limit, Accessₜ = 1[Sₜ > θ_eff,t], with strict inequality. The probabilistic core models an ignition propensity and samples events through a continuous-time hazard. Specific neural implementations and event durations are hypotheses, not part of the minimal core."
    ),
    GlossaryEntry(
      term: "Global Workspace",
      definition:
        "A theoretical architecture in which information becomes broadly available to specialized processes. APGI treats global-workspace ideas as inherited or auxiliary mechanisms; agreement with them is not evidence for APGI's distinctive commitments."
    ),
    GlossaryEntry(
      term: "Hierarchical Predictive Coding",
      definition:
        "A family of models in which predictions and prediction errors are exchanged across levels. Predictive processing is an inherited or auxiliary mechanism in APGI, not a required ingredient of every test of its minimal core."
    ),
    GlossaryEntry(
      term: "Homeostasis",
      definition:
        "A reactive process by which biological systems maintain internal stability through negative feedback mechanisms that correct deviations after they occur (e.g., shivering when cold). Contrasted with the predictive, proactive nature of allostasis."
    ),
    GlossaryEntry(
      term: "Ignition",
      definition:
        "A rapid, nonlinear phase transition in large-scale network activity, marking the transition from local to global information broadcasting. Operationalized as the sudden increase in synchronized gamma-band oscillations (30–100 Hz) across frontoparietal networks, detectable via EEG/MEG coherence metrics or intracranial recordings during stimulus detection tasks."
    ),
    GlossaryEntry(
      term: "Ignition Threshold (θₜ)",
      definition:
        "The dynamic threshold state θₜ that regulates access. In the core it changes with metabolic-cost deviation and expected information value and recovers toward θ₀. θ_eff is a comparison read-out; declared modulators are not written back to θₜ. Fast refractoriness, urgency and specific neuromodulatory effects are extensions."
    ),
    GlossaryEntry(
      term: "Integrated Information Theory (IIT)",
      definition:
        "A theory of consciousness that posits consciousness is identical to a system's integrated information (Φ), a measure of the irreducibility of its causal structure. The APGI Framework is potentially compatible with IIT, proposing that ignition events may be a primary generator of high-Φ states in the brain, but treats this as a correlation rather than an identity."
    ),
    GlossaryEntry(
      term: "Interoception",
      definition:
        "Sensing and inference about the body's internal state. APGI includes an interoceptive prediction-error channel alongside an exteroceptive channel. HEP is not established as a valid measure of interoceptive precision, and no single neuromodulator role is assumed across all contexts."
    ),
    GlossaryEntry(
      term: "Landauer's Principle",
      definition:
        "Fundamental limit stating that erasing one bit of information requires dissipating at least k B T ln(2) energy as heat"
    ),
    GlossaryEntry(
      term: "Markov Blanket",
      definition:
        "Statistical boundary separating internal states of a system from external states, defining an organism's interface with the environment."
    ),
    GlossaryEntry(
      term: "Metastability",
      definition:
        "A dynamic regime in which neural assemblies transiently synchronize and desynchronize, maintaining a balance between integration and segregation. This balance is essential for the global workspace's operation, as it allows the system to remain in a sub-threshold state until precision-weighted surprise pushes it across the ignition threshold into a transiently synchronized global state."
    ),
    GlossaryEntry(
      term: "Phenomenal Consciousness",
      definition:
        "The subjective, qualitative aspect of experience—what it is like to see red or feel pain. It is outside the explanatory claim made by APGI; phenomenal consciousness is not an epistemic tier."
    ),
    GlossaryEntry(
      term: "Phenomenal Unity",
      definition:
        "The property of conscious experience whereby multiple contents (sensory, emotional, cognitive) are bound into a single, coherent field of awareness."
    ),
    GlossaryEntry(
      term: "Precision (Π)",
      definition:
        "A computational inverse-variance weighting of prediction errors. APGI distinguishes raw inverse variance, clamped precision, precision after modulation, and relative precision Π_rel = Π_eff/Π̄. Neural measurement mappings require explicit models and are not established by the notation alone."
    ),
    GlossaryEntry(
      term: "Prediction Error (ε)",
      definition:
        "The signed mismatch between an observed input and its generative-model prediction. APGI standardizes errors against reference statistics that exclude the current sample; the neural measurement model must be declared for each study."
    ),
    GlossaryEntry(
      term: "Precision-Weighted Surprise (Sₜ)",
      definition:
        "The accumulated excess drive in APGI's minimal core. At each step, relative exteroceptive and interoceptive precisions weight centered error magnitudes: S_inst = Πᵉ_rel,eff|zᵉ|_ex + Πⁱ_rel,eff|zⁱ_eff|_ex, where |z|_ex = |z| − √(2/π). The drive has stimulus-free mean zero and may be negative."
    ),
    GlossaryEntry(
      term: "Self-Model",
      definition:
        "The brain's dynamic, multi-layered representation of the organism as a persistent, embodied agent. In the APGI Framework, this is implemented through hierarchical generative models that track the body as an object in the world and as the source of a first-person perspective."
    ),
    GlossaryEntry(
      term: "Self-Model Coherence",
      definition:
        "The degree to which the self-model maintains temporal and structural consistency; proposed as a neural substrate for phenomenal unity."
    ),
    GlossaryEntry(
      term: "Somatic Marker",
      definition:
        "A learned association, formalized in the APGI Framework as a probability distribution (M_{c,a}), that links specific contexts and actions to anticipated interoceptive outcomes. Retrieved by the vmPFC-hippocampal system, somatic markers dynamically bias interoceptive precision (Πᵢ), making us hypersensitive to bodily signals in threatening or significant situations."
    ),
    GlossaryEntry(
      term: "Surprise",
      definition:
        "The negative log probability of an observation given a model. The brain minimizes a bound on surprise (variational free energy) through perception, learning and action."
    ),
    GlossaryEntry(
      term: "Thermodynamic Costs",
      definition:
        "Energy expenditure associated with biological processes. APGI's thermodynamic bridge is an extension and requires calibrated measurements and declared levels of description. Thermodynamic or Landauer calculations do not directly measure neural efficiency."
    ),
    GlossaryEntry(
      term: "Threshold (θₜ)",
      definition:
        "The critical point at which a stimulus or prediction error triggers a detectable neural or behavioral response. Psychometrically measured as the stimulus intensity or signal-to-noise ratio at which performance reaches a predefined criterion (e.g., 75% detection accuracy), derived from psychometric curves or adaptive staircase procedures."
    ),
    GlossaryEntry(
      term: "Workspace Capacity",
      definition:
        "The limited amount of information that can be simultaneously maintained in the global workspace. This capacity is constrained by the winner-take-all nature of the ignition process and the post-ignition refractory period (elevated θₜ) which underlies phenomena like the attentional blink."
    )
  ]

  static let termToDefinition: [String: String] = {
    var result: [String: String] = [:]
    for entry in entries where !entry.term.isEmpty {
      result[entry.term.lowercased()] = entry.definition
    }
    return result
  }()

  static let terms: [String] = entries.map { $0.term }

  static func definition(for term: String) -> String? {
    self.termToDefinition[term.lowercased()]
  }
}

struct GlossaryView: View {
  // Glossary now uses local data only - no external API dependency
  private let entries = GlossaryData.entries

  var body: some View {
    VStack(spacing: 0) {
      HStack {
        Text("Glossary")
          .font(.title.bold())

        Spacer()

        Text("\(entries.count) entries")
          .font(.caption)
          .foregroundStyle(.secondary)
      }
      .padding()
      .background(.thinMaterial)

      ScrollView {
        LazyVStack(alignment: .leading, spacing: 12) {
          if entries.isEmpty {
            HStack {
              Spacer()
              Text("No glossary entries available")
                .foregroundStyle(.secondary)
              Spacer()
            }
            .padding()
          } else {
            ForEach(entries) { entry in
              GlossaryTermView(term: entry.term, definition: entry.definition)
            }
          }
        }
        .padding()
      }
    }
  }
}

struct GlossaryTermView: View {
  let term: String
  let definition: String
  @State private var isExpanded: Bool = true

  var body: some View {
    VStack(alignment: .leading, spacing: 0) {
      Button {
        if ThemeManager.shared.enableAnimations {
          withAnimation(.spring(response: 0.3)) {
            self.isExpanded.toggle()
          }
        } else {
          self.isExpanded.toggle()
        }
      } label: {
        HStack {
          Text(self.term)
            .font(.headline)
            .foregroundStyle(.primary)

          Spacer()

          Image(systemName: self.isExpanded ? "chevron.up" : "chevron.down")
            .foregroundStyle(.secondary)
            .font(.caption.bold())
        }
        .padding()
        .background(.quaternary.opacity(0.5))
      }
      .buttonStyle(.plain)
      .apgiAccessibility(
        label: self.term,
        hint: self.isExpanded ? "Collapse definition" : "Expand definition",
        traits: .isButton
      )

      if self.isExpanded {
        Text(self.definition)
          .font(.body)
          .foregroundStyle(.secondary)
          .padding()
          .background(.background)
          .textSelection(.enabled)
          .transition(.opacity.combined(with: .move(edge: .top)))
      }
    }
    .clipShape(RoundedRectangle(cornerRadius: 12))
    .overlay(
      RoundedRectangle(cornerRadius: 12)
        .strokeBorder(.separator, lineWidth: 1)
    )
  }
}

struct GlossaryPopover: View {
  let term: String
  let definition: String

  var body: some View {
    VStack(alignment: .leading, spacing: 8) {
      Text(self.term)
        .font(.headline)

      Text(self.definition)
        .font(.body)
        .foregroundStyle(.secondary)
    }
    .padding()
    .frame(maxWidth: 300)
    .background(.thinMaterial)
    .clipShape(RoundedRectangle(cornerRadius: 12))
    .shadow(radius: 10)
  }
}

struct GlossaryHighlightedText: View {
  let text: String
  var terms: [String] = GlossaryData.terms

  @AppStorage("contentFontSize") private var fontSize: Double = 15.0
  @State private var selected: GlossaryEntry?

  var body: some View {
    Text(self.attributedText)
      .onOpenURL { url in
        guard url.scheme == "glossary" else { return }
        guard let term = url.host(percentEncoded: false) else { return }
        guard let definition = GlossaryData.definition(for: term) else { return }
        self.selected = GlossaryEntry(term: term, definition: definition)
      }
      .popover(item: self.$selected) { entry in
        GlossaryPopover(term: entry.term, definition: entry.definition)
      }
  }

  private var attributedText: AttributedString {
    GlossaryAttributedStringBuilder.build(
      from: self.text,
      terms: self.terms,
      baseFont: .custom("Inter-Regular", size: CGFloat(self.fontSize)),
      highlightColor: .thresholdBlue
    )
  }
}

struct LazyGlossaryHighlightedContent: View {
  let text: String

  private var paragraphs: [String] {
    self.text
      .components(separatedBy: "\n\n")
      .map { $0.trimmingCharacters(in: .whitespacesAndNewlines) }
      .filter { !$0.isEmpty }
  }

  var body: some View {
    LazyVStack(alignment: .leading, spacing: 12) {
      ForEach(Array(self.paragraphs.enumerated()), id: \.offset) { _, paragraph in
        GlossaryHighlightedText(text: paragraph)
          .frame(maxWidth: .infinity, alignment: .leading)
      }
    }
  }
}

private enum GlossaryAttributedStringBuilder {
  static func build(from text: String, terms: [String], baseFont: Font, highlightColor: Color) -> AttributedString {
    var attributed = AttributedString(text)
    attributed.font = baseFont
    attributed.foregroundColor = .primary

    let fullText = text
    let lower = fullText.lowercased()
    var occupied = IndexSet()

    let sortedTerms =
      terms
      .filter { !$0.isEmpty }
      .sorted { $0.count > $1.count }

    for term in sortedTerms {
      let termLower = term.lowercased()
      var searchStart = lower.startIndex

      while searchStart < lower.endIndex {
        guard let found = lower.range(of: termLower, options: [], range: searchStart..<lower.endIndex) else { break }

        let nsRange = NSRange(found, in: lower)
        if !occupied.intersects(integersIn: nsRange.location..<(nsRange.location + nsRange.length)) {
          if let attrRange = Range(nsRange, in: attributed) {
            attributed[attrRange].foregroundColor = highlightColor
            attributed[attrRange].underlineStyle = .single
            attributed[attrRange].link = URL(
              string:
                "glossary://\(term.addingPercentEncoding(withAllowedCharacters: .urlHostAllowed) ?? term)"
            )
            occupied.insert(integersIn: nsRange.location..<(nsRange.location + nsRange.length))
          }
        }

        searchStart = found.upperBound
      }
    }

    return attributed
  }
}

#Preview {
  GlossaryView()
}
