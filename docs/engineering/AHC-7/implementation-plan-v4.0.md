# AHC-7 Engineering Implementation Plan v4.0

Status: **IMPLEMENTED — PENDING MAC VALIDATION**

## Approved input

- Base commit: `97c5063db24a6d326ed84b0da7bee95043280343`
- Product: Personal Goals Proposal v0.1 and approved product baseline
- Structure: Personal Goals Wireframe v0.2
- Visual design: High-Fidelity v0.4, including repair loop 2
- Human test guide: Personal Goals Local Xcode UAT v2.0

## Implementation boundary

Implement a native SwiftUI local prototype with five top-level destinations: Today, Activity, Nutrition, Sleep, and Goals. Put Settings in Today's toolbar and Guidance inside Today. Provide deterministic, synthetic-only goal creation and management with English and Traditional Chinese localization, semantic Light/Dark adaptation, Dynamic Type reflow, VoiceOver labels/identifiers, and neutral edge-state fixtures.

Apple Health is a contextual visual choice only. The implementation uses a typed unavailable adapter and must not import HealthKit, name requested types, show a system permission prompt, or read health data until a separate exact-type approval exists.

## State and test design

- Domain and intent taxonomy is typed and deterministic.
- A goal supports qualitative or optional target tracking, manual or unavailable Apple Health source, active/paused/needs-data status, optional resume date, and local check-ins.
- The local actor store supports save/update/remove without global mutable state.
- Launch argument `-AHCEdgeState <fixture>` selects one of six neutral UAT fixtures.
- Unit tests cover typed fail-closed integration, taxonomy, and store transitions.
- UI tests cover five-tab navigation, Settings route, bilingual navigation, manual setup, HealthKit fallback, management affordances, and edge fixture addressing.

## Completion rule

Linux-safe checks may establish implementation completeness only. `gate:ready-for-local-testing` remains false until Ben's Mac runs the Xcode build/tests and creates a rendered candidate/build record.
