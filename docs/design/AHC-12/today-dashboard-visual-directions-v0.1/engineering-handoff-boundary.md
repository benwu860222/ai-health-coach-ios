# Engineering Handoff Boundary

Engineering implementation is **not authorized** from this package. These directions exist only for Ben Wu’s selection.

After a direction is selected, UI/UX must produce and Ben must explicitly approve a complete named high-fidelity package before Engineering starts. That package must map each visible element to native SwiftUI controls, semantic colors/materials, SF Symbols, String Catalog keys, accessibility semantics, and every required state.

Current feasibility findings:

- Existing `AppShellView` already implements the approved five-tab order, independent navigation paths, and a Settings sheet origin.
- Existing Today content is much smaller and still exposes a numeric recovery score; AHC-12 will require new Today view-state models and must not reuse that score-forward hierarchy as the approved visual behavior.
- Existing synthetic fixtures and `GoalEdgeState` cover only part of AHC-12’s state vocabulary. Engineering must wait for the final state mapping and approved fixtures.
- `WellnessCard`, semantic grouped backgrounds, system text styles, and SF Symbols offer a viable native foundation, but any reusable abstraction must preserve AX5 reflow and per-state semantics.

Any user-visible deviation from the later approved full version—including color system, symbol, card hierarchy, copy meaning, tab/settings placement, confidence/freshness visibility, or state behavior—requires a new Design version and renewed human visual approval.

