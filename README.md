# APGI Appendix

The APGI Appendix an iOS and macOS app that provides resources for understanding the Allostatic Precision-Gated Ignition framework and its applications. By exploring the theoretical foundations, mathematical models, biological implementations, cognitive integrations, and practical applications, users can build a deep understanding of this complex system and its relevance to neuroscience and psychiatry research. The app is a reference and learning tool; it is not a clinical decision aid.

## How this repo relates to the other APGI repositories

- **[apgi-framework](https://github.com/apgiframework/apgi-framework):** the companion code for the four APGI papers, including their figure and simulation scripts.
- **[apgi-implementation](https://github.com/apgiframework/apgi-implementation):** the reference implementation of the APGI v1.2 core, with the computation engine and the identifiability and recovery gates.
- **[apgi-lean](https://github.com/apgiframework/apgi-lean):** the registry, the Lean proofs and the verification routines.
- **[apgi-validation](https://github.com/apgiframework/apgi-validation):** the application layer: the registered protocol bundle, the validation and falsification protocols and the K-gate pipeline.
- **[apgi-api](https://github.com/apgiframework/apgi-api):** the hosted REST API at `api.apgiframework.com` for the research pilot: consent, battery ingestion, scoring and norms.
- **[apgi-system](https://github.com/apgiframework/apgi-system):** the testing, simulation and analysis platform, with a desktop GUI, a REST API server and a Python API.
- **[apgi-research](https://github.com/apgiframework/apgi-research):** the desktop platform for paradigm simulations and human-supervised parameter tuning.
- **[apgi-hardware](https://github.com/apgiframework/apgi-hardware):** the v1.2 core on an Arduino UNO Q, with hardware-in-the-loop apps and a verification bench.
- **APGI-Appendix (this repository):** an iOS/MacOS reference and learning app with a glossary, a bibliography and an illustrative simulator.
- **[APGI-Explorer](https://github.com/apgiframework/APGI-Explorer):** an iOS/MacOS self-report questionnaire app.

---

![APGI Appendix simulator showing synthetic ignition dynamics and controls](docs/images/apgi-simulator.png)

The **APGI Appendix** app is an interactive reference and learning tool that brings together:

- **Theoretical Foundation** - Core concepts and methodological approaches
- **Mathematical Framework** - Quantitative models and parameter relationships
- **Biological Implementation** - Neural systems and neuromodulatory mechanisms
- **Cognitive Integration** - Psychological and cognitive construct mappings
- **Applications & Extensions** - Illustrative, nonclinical disorder mappings
- **Interactive Demonstrations** - Timeline visualizations and simulation tools
- **Reference Materials** - Comprehensive glossary and bibliography

Glossary terms, bibliography references, and help documentation are bundled locally. The app monitors network connectivity and has separate network-dependent features.

The app is designed for students, educators, and researchers who need quick, curated access to content related to APGI (Allostatic Precision-Gated Ignition) and neuromodulatory systems.


## Installation & Setup

### First-Time Launch

On first launch you will see:

- A **three-panel layout**: category sidebar, section list, and a content detail area
- The app uses the **APGI color palette** for consistent visual design

### Main Components

- **Category Sidebar**
  - Primary navigation containing the main content categories:
    - `Demonstrations`
    - `Theoretical Foundation`
    - `Mathematical Framework`
    - `Biological Implementation`
    - `Cognitive Integration`
    - `Applications & Extensions`
    - `Reference Materials`

- **Section List**
  - Shows all sections within the selected category
  - Each section has an icon and short title
  - Total sections may change over time as content is expanded

- **Main Content Area**
  - Displays the currently active section
  - Adaptive layout for different device sizes
  - Supports focus mode for distraction-free reading

- **Enhanced Reading Layout (selected sections)**
  - Hero header with a key takeaway
  - Collapsible subsections for faster scanning
  - Related links to jump between connected sections

- **Inspector Panel**
  - Shows metadata about the current section
  - Displays category information and content type
  - Toggleable visibility

- **Search System**
  - Global search with multiple scopes (all, titles, content, formulas, references, glossary)
  - Real-time search results with relevance ranking
  - Category filtering options

- **Toolbar Features**
  - Network connectivity indicator with real-time status
  - Bookmark management with auto-save
  - Focus mode toggle for distraction-free reading
  - Global search with Cmd+F shortcut
  - Export functionality (PDF and text formats)
  - Font size adjustment (10-24pt)
  - Inspector panel toggle
  - Keyboard shortcuts support

- **Settings Panel**
  - **General**: Font size (10-24pt), sidebar visibility, focus mode, animations
  - **Appearance**: Theme selection, high contrast mode
  - **Bookmarks**: Auto-save toggle, bookmark management
  - **Network**: Remote content settings, auto-refresh intervals
  - **Logs**: Error logging and diagnostics
  - **Validation**: UserDefaults validation tools
  - **About**: Version information and framework description

## Theoretical Foundation

The **Theoretical Foundation** category provides the conceptual framework for the APGI system.

### Available Sections

- **Methodology** - Framework approaches and validation standards
- **APGI Statement about Consciousness** - Core theoretical position
- **Epistemic Standards** - Validation and falsifiability criteria

### Accessing Theoretical Content

1. Select **`Theoretical Foundation`** from the Category Sidebar
2. Choose your desired section from the Section List
3. Content appears in the main area with full navigation support

## Mathematical Framework

The **Mathematical Framework** category contains the quantitative models and computational approaches.

- **Mathematical Model** - Core quantitative framework
- **APGI Explicit Mapping** - Parameter definitions and relationships
- **Parameter Identifiability** - Model validation and reduction

### Working with Mathematical Content

- All mathematical notation is rendered with proper formatting
- Tables show parameter relationships and mappings
- Cross-references link to related sections

## Demonstrations

The **Demonstrations** category provides interactive tools for exploring APGI concepts through visualizations and simulations.

- **Ignition Timeline** - Interactive temporal dynamics of neural ignition
- **APGI Simulator** - Real-time simulation environment for parameter exploration

### Interactive Timeline

The **Ignition Timeline** provides a dynamic visualization of the temporal sequence of neural ignition:

- **Playback Controls**
  - Play/pause functionality with adjustable speed
  - Timeline scrubbing for precise navigation
  - Event markers with detailed information

- **Visual Features**
  - Phase progression indicators
  - Real-time event highlighting
  - Interactive event details on tap

- **Exploration Modes**
  - Step-through mode for detailed analysis
  - Overview mode for pattern recognition
  - Event filtering by type and significance

### APGI Simulator

The **APGI Simulator** offers an interactive computational environment:

- **Parameter Controls**
  - Real-time adjustment of APGI parameters (ε, π, θ, β)
  - Dynamic visualization of system state changes
  - Parameter relationship exploration

- **Simulation Features**
  - Predictive coding dynamics visualization
  - Neuromodulatory system modeling
  - State transition analysis
  - Custom scenario creation

- **Educational Tools**
  - Pre-configured examples for common scenarios
  - Parameter sensitivity analysis
  - System behavior prediction

## Cognitive Integration

The **Cognitive Integration** category bridges the APGI framework with cognitive and psychological constructs.

- **Mapping Cognitive Constructs → APGI** - Cognitive to framework mapping
- **APGI Parameters → Cognitive Constructs** - Framework to cognitive mapping
- **Psychological States** - Comprehensive psychological state definitions
- **APGI Parameters → Psychological States** - Parameter-state relationships

### Psychological States Section

This section provides detailed information on psychological states:

- **Positive States** - Flow, joy, gratitude, hope, optimism, awe, inspiration, serenity, pride, amusement, love, curiosity, engagement, mindfulness
- **Neutral States** - Neutrality, boredom, daydreaming, distraction, fatigue
- **Negative States** - Anxiety, stress, depression, anger, fear, guilt, shame, loneliness, frustration, confusion
- **Complex States** - Disgust, envy, jealousy, regret, pessimism, overwhelm, dissociation, trance, hallucination, déjà vu, hypnagogia, empathy, sympathy, belonging, rejection, trust, focus, creativity, decision fatigue, cognitive dissonance, hyperfocus, hunger, thirst

## Applications & Extensions

The **Applications & Extensions** category shows practical applications and extended functionality of the APGI framework.

- **Psychiatric Disorders** - Illustrative, nonclinical disorder mappings
- **Disorders & Conditions** - Parameter table for disorders and conditions
- **Life Stages** - APGI parameters across development
- **Thermodynamic and Evolutionary Efficiency** - Efficiency considerations

### Psychiatric Disorders Section

Illustrative, nonclinical mappings include:

- Disorder-specific APGI parameter mappings
- Neuromodulator associations for each condition
- Timeline correlations with research developments
- Research-context discussion only; treatment recommendations were removed and numeric examples are synthetic

### Disorders & Conditions

Comprehensive parameter table covering:

- ADHD, Autism Spectrum Disorder
- Schizophrenia, Major Depressive Disorder
- Generalized Anxiety Disorder, PTSD
- Detailed parameter profiles for each condition

### Life Stages

Developmental parameter analysis across:

- Infancy through Adulthood
- Age-specific parameter relationships
- Developmental trajectory insights

## Reference Materials

The **Reference Materials** category provides supporting documentation and search capabilities.

- **Glossary** - Bundled term definitions
- **Bibliography** - Bundled references

### Enhanced Glossary

The **Glossary** centralizes definitions with enhanced features:

- **Local content**
  - Definitions are bundled with the app and work offline

- **Search Functionality**
  - Real-time filtering as you type
  - Search across term names and definitions
  - Category-based filtering

- **Term Details**
  - Comprehensive definitions with cross-references
  - Highlighted terms that link to other glossary entries
  - Related terms with cross-links
  - Associated neuromodulators and timeline events

## Advanced Features & Tips

- **Theoretical Foundation**
  1. Start with **Methodology** for framework understanding
  2. Review **APGI Statement** for core concepts
  3. Study **Epistemic Standards** for validation criteria

- **Mathematical Framework**
  1. Begin with **Mathematical Model** for core equations
  2. Study **APGI Mapping** for parameter relationships
  3. Review **Parameter Identifiability** for model validation

- **Biological Integration**
  1. Start with **Biological Implementation** for neural mapping
  2. Explore **Neuromodulator Effects** for system impacts
  3. Use **Ignition Timeline** for temporal dynamics

The app is designed for interconnected learning:

- **From Theory to Practice**
  - Start with theoretical concepts
  - Follow links to mathematical models
  - Explore biological implementations
  - Apply to psychiatric disorders

- **Parameter Tracking**
  - Trace parameters across different sections
  - See how mathematical concepts map to biological systems
  - Understand cognitive and psychological implications

### Search Strategies

- **Broad Exploration**
  - Use scope "All" for comprehensive searches
  - Filter by categories to focus on specific areas

- **Targeted Research**
  - Search "Content" for detailed information
  - Search "Formulas" for mathematical content
  - Search "References" for source material
  - Search "Glossary" for term definitions

### Interactive Features

- **Timeline Interactions**
  - Use playback controls for dynamic exploration
  - Adjust playback speed for detailed study
  - Tap events for detailed information

- **3D Visualizations**
  - Rotate and zoom neural models
  - Adjust parameters in real-time
  - Explore network connectivity patterns

## Settings and Customization

Access the Settings panel to customize your experience:

- **General Settings**
  - Font size adjustment (10-24pt) with slider control
  - Sidebar visibility preferences with auto-show options
  - Focus mode enablement for distraction-free reading
  - Animation controls for smooth interactions

- **Appearance**
  - Multiple theme selection (APGI themes, high contrast, etc.)
  - High contrast mode for accessibility
  - Color scheme customization

- **Bookmarks**
  - Auto-save bookmarks toggle
  - Clear all bookmarks functionality
  - Bookmarks persist locally between launches. Cross-device iCloud sync is not provisioned (S1-APP-07)

- **Network Settings**
  - Remote content fetching controls
  - Auto-refresh interval configuration (1 hour to 1 week)
  - Connection diagnostics and testing

- **Logs & Diagnostics**
  - Error logging viewer
  - Network connectivity diagnostics
  - UserDefaults validation tools

- **About**
  - Version information and build details
  - Framework description and credits
  - Technical specifications

### Accessibility Features

- **Keyboard Navigation**
  - Cmd+F: Open search
  - Cmd+B: Toggle bookmark
  - Navigation shortcuts for sections
  - Focus mode controls

- **Visual Accessibility**
  - High contrast support
  - Scalable fonts
  - Focus mode for distraction-free reading
  - Screen reader compatibility

## Troubleshooting

- **Network Connectivity Issues**
  - Check the network status indicator in the toolbar
  - Ensure an internet connection for network-dependent features
  - The bundled glossary and bibliography are available offline

- **Content Loading Problems**
  - Glossary and bibliography are bundled; they are updated with the app
  - Table parsing errors: Verify file format (Markdown, CSV, TSV, JSON supported)
  - Search not working: Content may still be indexing, try restarting the app

- **Performance Issues**
  - Large tables loading slowly: Tables are parsed on demand, try closing unused sections
  - App running slow: Reduce font size or disable animations in settings
  - Memory usage high: Close unused sections or restart the app

- **Navigation Problems**
  - Sections not responding: Try keyboard shortcuts (Cmd+[ / Cmd+]) for navigation
  - Related links not working: Check if related sections are properly configured
  - Deep links not opening: Ensure URL scheme is properly registered

- **Export Functionality**
  - PDF export failing: Check file permissions and available disk space
  - Text export not working: Verify write permissions to selected location

- **Settings Not Saving**
  - Settings not persisting: Check UserDefaults validation in settings
  - Theme changes not applying: Try restarting the app
  - Network settings reset: Use the reset option in network settings tab

For technical support or feature requests:

- Check the About section for version information
- Report issues through appropriate channels
- Consult the bibliography for additional resources

- **Can't Find Content**
  - Use the **Glossary** search for terms
  - Check **Bibliography** for references
  - Use **Timeline** search for events

- **Links Not Working**
  - Ensure you're tapping the correct interactive elements
  - Restart the app if links become unresponsive

## Current release status — December 9, 2026

The framework reference is APGI v1.2 (SSOT, released December 9, 2026;
[Zenodo record](https://doi.org/10.5281/zenodo.25024109)). The app package is
version 1.2.0. Its simulator and bundled reference pack remain illustrative;
the simulator is not a conformance implementation of the SSOT equations.
The SSOT is by Dimitry Pesochin and is licensed CC BY 4.0. This app's software
is licensed MIT.

### License

Application code is MIT licensed; see `LICENSE`. Scientific reference attribution and its separate CC BY 4.0 terms are recorded in `NOTICE.md`.