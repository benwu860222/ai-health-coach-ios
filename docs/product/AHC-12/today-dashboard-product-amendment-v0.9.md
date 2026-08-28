---
artifact_id: AHC-12-TODAY-DASHBOARD-PRODUCT-AMENDMENT-v0.9
issue: AHC-12
dependency: AHC-11
artifact_type: product-amendment
owner_role: product-manager
status: complete-awaiting-wireframe-approval
version: v0.9
created_at: 2026-08-23
updated_at: 2026-08-23
candidate_commit: null
design_version: today-dashboard-wireframe-v0.9
data_classification: synthetic-only
contains_personal_data: false
approver: null
approved_at: null
related_artifacts:
  - docs/product/AHC-12/today-dashboard-product-v0.6.md
  - docs/product/AHC-12/today-dashboard-product-amendment-v0.8.md
  - docs/product/AHC-12/data-visualization-review-v0.1/README.md
  - docs/product/AHC-12/data-visualization-review-v0.1/decisions/concept-a-selected-ben-wu-2026-08-23.md
  - docs/design/AHC-12/data-visualization-concepts-v0.1/README.md
  - docs/product/AHC-12/today-dashboard-acceptance-criteria-amendment-v0.9.md
  - docs/product/AHC-12/today-dashboard-decision-record-v0.9.md
  - docs/design/AHC-12/today-dashboard-wireframe-v0.9/README.md
  - docs/user-testing/AHC-12/today-dashboard-uat-draft-v0.9.md
---

# AHC-12 Today Dashboard — Product Amendment v0.9

> **PRODUCT AMENDMENT COMPLETE / COMPLETE WIREFRAME APPROVAL REQUIRED / NOT READY FOR UI/UX OR ENGINEERING.** Ben Wu selected Concept A only on 2026-08-23. This amendment formalizes that single qualitative Observation enhancement. Unchanged v0.6–v0.8 requirements remain authoritative. Existing `high-fidelity-v0.4` and candidate `5749a31` do not authorize or implement v0.9.

## Problem and desired outcome

Today’s destination-aware Observation rows state a categorical relationship to the user’s usual pattern, but the relative position is text-only. A small redundant visual may help users answer “Where is this signal relative to my usual pattern?” faster without introducing a recovery score, numeric history, or false precision.

The desired outcome is quicker, correct comprehension of the existing categorical relation and freshness while preserving text, navigation, missing-data honesty, and conservative safety. The visual must not be interpreted as numeric distance, a population norm, a continuous measurement, medical status, or permission to exercise.

## Scope: Concept A only

### Qualitative personal-baseline strip

Sleep and Activity & load each retain their full destination-aware Observation row and add one compact three-position strip beneath the explicit value/freshness text.

| English category | Traditional Chinese | Meaning |
|---|---|---|
| `Below usual` | `低於平常` | The already-declared categorical relation is below the user’s usual pattern. |
| `Usual range` | `平常範圍` | The already-declared categorical relation is within the user’s usual range. |
| `Above usual` | `高於平常` | The already-declared categorical relation is above the user’s usual pattern. |

The three positions are **equal categories**, not points on a quantitative or physiological scale. Each category occupies one equal slot. The selected category uses all of: explicit localized text, a distinct filled diamond marker, stronger outline/fill shape, and accessible selected state. Color may provide restrained emphasis but is redundant. There are no ticks, numbers, percentages, gradient, axis label, score, distance, interpolation, animation, or marker travel.

The row’s existing value copy remains explicit and semantically aligned:

- Sleep default: `Usual range · 7:10 AM` / `平常範圍・上午 7:10`
- Activity & load default: `Usual range · Yesterday` / `平常範圍・昨天`
- Variant fixtures may truthfully show `Below usual` or `Above usual` using the same already-declared categorical enum/state. They must not synthesize a number or claim how far from usual.

Freshness remains visible beside the value and in VoiceOver. The strip supplements—never replaces—the Observation identity, category text, freshness, destination tab icon/name, chevron, entire-row tap target, and route behavior.

### Overnight remains outside the strip

Overnight signals continue to show `Mixed` / `不一致`, explicit freshness, conservative context where applicable, Activity tab destination, and a split/branch symbol. It receives **no baseline strip and no marker** because mixed inputs cannot truthfully occupy one of the three categories. The text must say or announce that Mixed is not placed on the baseline strip.

### Missing, stale, excluded, and unavailable

When Sleep or Activity & load is missing, stale, excluded, or unavailable:

- show no selected marker;
- do not substitute the middle category, zero, cached-looking value, faded fabricated mark, or interpolated state;
- show an explicit localized state, reason when known, and original freshness/age when available;
- do not say authorization was denied or infer any permission cause;
- retain the destination label only when that destination remains truthfully available; otherwise use the existing neutral route-unavailable behavior.

Example wording:

| State | English | Traditional Chinese |
|---|---|---|
| Missing/unavailable | `No recent data available · No current marker` | `沒有近期資料・無目前標記` |
| Stale/excluded | `Out of date · Last current 2 days ago · Excluded` | `資料已過期・上次有效為 2 天前・已排除` |

The empty three-category scaffold may remain to explain the comparison vocabulary, but no category is selected. A caution/empty icon and text carry the state; color never does so alone.

## Information architecture and flow

```text
Today → Observations
├── Sleep row
│   ├── identity + explicit relation + freshness
│   ├── equal categorical strip (when current relation exists)
│   └── Sleep tab name/icon/chevron → Sleep root
├── Activity & load row
│   ├── identity + explicit relation + freshness
│   ├── equal categorical strip (when current relation exists)
│   └── Activity tab name/icon/chevron → Activity root
└── Overnight signals row
    ├── Mixed + freshness + split symbol; no strip
    └── Activity tab name/icon/chevron → Activity root

Select Today after destination → return with supported Today scroll/action/check-in state preserved
```

Exact mappings remain Sleep→Sleep, Activity & load→Activity, Overnight signals→Activity. Repeated taps are idempotent. If routing is unavailable, remain on Today with localized neutral copy and no raw localization key.

## Accessibility, localization, and appearance

- Each Observation remains one full-row button with a target ≥44×44 pt. The strip is noninteractive and hidden as a separate control; it must not add three focus stops or appear selectable.
- VoiceOver summary for current Sleep: **“Sleep. Usual range compared with your personal pattern. Fresh at 7:10 AM. Three equal categories; no numeric distance. Opens Sleep. Synthetic preview.”**
- Traditional Chinese: **「睡眠。相較於你的個人平常模式，位於平常範圍。新鮮度：上午 7:10。三個等同類別，不代表數字距離。開啟睡眠。合成預覽。」**
- Missing/stale summary names the state/reason/freshness, says `No current marker` / `無目前標記`, and never announces a selected category.
- Overnight summary says `Mixed; not placed on the baseline strip` / `不一致；不放在基線帶上` and announces Activity destination.
- At AX5, Bold Text, long localization, or insufficient width, category slots may stack/wrap within the Observation row while preserving Below→Usual→Above reading order. Labels never shrink, truncate, overlap, or horizontally scroll.
- Light/Dark, Increased Contrast, Differentiate Without Color, Button Shapes, VoiceOver, Voice Control, Switch Control, Full Keyboard Access, Reduce Motion, RTL safety, and pseudolocalization are required. Increased Contrast strengthens outlines. Differentiate Without Color preserves diamond marker, selected shape, and text. Reduce Motion has no special transition because the strip never animates.
- English and Traditional Chinese must have semantic parity and locale-aware freshness. No string concatenation or visible/spoken internal key.

## Success measures

Moderated synthetic UAT, before any promotion:

- ≥80% correctly identify Below usual, Usual range, and Above usual without coaching.
- ≥80% correctly say the positions are equal categories versus a personal pattern—not numeric distance, a population norm, score, or diagnosis.
- 100% correctly identify freshness and missing/stale/excluded state; zero participant treats an absent marker as zero or usual.
- 100% understand Overnight Mixed is not placed on the strip.
- ≥80% identify value, freshness, and destination within 10 seconds; median time must not be worse than the v0.8 text-only control by more than 2 seconds.
- ≥80% rate density as clear/not crowded; investigate any report that the strip distracts from Today’s One Plan.
- 0 wrong-route, color-only, truncation, raw-key, fabricated-value, unsafe-escalation, or medical-meaning findings.

No analytics are authorized. These are human UAT measures only.

## Risks and mitigations

| Risk | Mitigation |
|---|---|
| Position implies numeric distance | Equal slots, no axis/ticks/numbers/gradient, explicit `no numeric distance` accessibility summary, direct comprehension UAT. |
| “Usual” is read as population normal/healthy | Copy says `your personal pattern`; never normal/abnormal, good/bad, healthy/unhealthy. |
| Selected emphasis becomes readiness traffic light | Restrained semantic styling; no red/green readiness meaning; shape/text redundant; plan remains separate. |
| Density slows scanning | Compact noninteractive strip; compare time/density directly against v0.8 control in UAT. |
| Missing is mistaken for usual/zero | No marker, explicit state/reason/freshness, no interpolation. |
| Mixed is forced into one category | Overnight has split symbol/text outside the strip. |
| Long localization or AX5 clips | Measured wrap/stack and full-height row; no scaling or horizontal scroll. |
| Synthetic visual looks personal | Persistent screen and row-level synthetic semantics; Production/ambiguous stays fail-closed with no marker. |

## Dependencies, rollout, and gate impact

- This is presentation of existing deterministic categories only. It defines no AHC-11 input, baseline window, weight, threshold, calculation, confidence, or numeric score.
- It adds no real HealthKit, history, retention, source aggregation, persistence, analytics, network, AI/provider, permission, notification, subscription, or Production behavior.
- Ben’s Concept A selection is direction only, not wireframe approval.
- Ben Wu must explicitly approve complete `today-dashboard-wireframe-v0.9` before UI/UX begins.
- UI/UX must then create a complete new named high-fidelity version for every scoped state/locale/appearance/accessibility family. Ben must separately approve it before Engineering.
- Existing candidate `5749a31` remains intact historical v0.8 evidence but is superseded for any future Local UAT of v0.9. Any future executable change requires a new candidate and full validation/UAT lock.

## Non-goals

Concept B check-in dots; Concept C or any historical chart; HealthKit; retention; numeric baseline; AHC-11; recovery score/gauge/ring; contribution weights/bars; confidence/freshness gauges; Goals/nutrition charts; Goal progress; calories/macros; Overnight composite chart; new navigation; diagnosis/treatment/prediction; high-fidelity design; implementation; tests; push/merge/release.

## Open approval decision

Ben must approve or revise the complete named v0.9 wireframe, including the category vocabulary, marker/empty-state contract, Overnight exclusion, destination behavior, bilingual copy, AX5 reflow, and direct-comparison UAT boundary. Product does not self-approve.
