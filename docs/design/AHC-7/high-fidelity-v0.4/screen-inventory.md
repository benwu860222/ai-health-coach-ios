# Screen Inventory v0.4

Status: **APPROVED BY BEN WU FOR ENGINEERING HANDOFF — 2026-08-09**
Approval: `approvals/final-high-fidelity-approval-ben-wu-2026-08-09.md`

## Inventory

- `dark-en/`: 15 screens, numbered 01–15, preserving the v0.3 information architecture.
- `light-zh-Hant/`: 15 translated screens, numbered 01–15.
- `dark-zh-Hant/`: 6 representative screens: Today, Goals Home, Choose Domains, Data Source, Active Goal Detail, Remove Confirmation.
- `edge-states/`: 6 screens: denied/revoked permission, unsupported device, stale/conflicting data, partial week, travel/time change, neutral safety escalation.
- `screen-checksums.sha256`: SHA-256 for every PNG in this package.

Total: **42 PNGs**.

## Prompt summaries

- English Dark: convert each approved v0.3 Light screen to native-style Dark Mode while preserving exact information architecture, copy, privacy, and safety boundaries.
- Light zh-Hant: localize each of the same 15 screens for Taiwan Traditional Chinese while preserving hierarchy and boundaries.
- Dark zh-Hant: convert six representative accepted Light zh-Hant screens to the same dark token system.
- Edge states: create calm, nonjudgmental native iOS states with manual fallback and no diagnosis or punitive language.

## Visual QA

Each output was visually inspected for: correct single-screen identity, portrait screen-only crop, no exterior phone frame/canvas, mode/language, hierarchy, legibility, safety/privacy boundaries, and prohibited-flow absence. Materially mixed/wrong zh-Hant screens (08, 09, 11–15) received one targeted retry. Accepted with documented limitation that image-generated copy and icons are visual references and require exact native implementation.

### Repair loop 2

Root contact-sheet review found additional blocking defects after the first pass. The designer corrected the Activity/Nutrition file mapping, removed unintended English from both Choose Domains variants and the Sleep fixture time, repaired Tracking Mode's duplicate step navigation, then re-audited all 21 zh-Hant screens at original resolution. Evidence, prior drafts, editable overlay specs, and refreshed contact sheets are archived in `repair-loop-2/`. See `repair-loop-2/repair-report.md`.

## Hash verification

Run `sha256sum -c screen-checksums.sha256` from this directory. The manifest contains one entry for every PNG and is the canonical per-file SHA-256 inventory.

The manifest was regenerated after repair loop 2 and contains exactly the 42 accepted screen PNGs; contact sheets and preserved drafts are review evidence and intentionally excluded.
