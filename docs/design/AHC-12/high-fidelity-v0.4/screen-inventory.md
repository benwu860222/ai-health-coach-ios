# Screen inventory

Every numbered family exists in `renders/{light|dark}-{en|zh-Hant}/`: 60 × 4 = 240. Filename: `{NN}-{state}-{appearance}-{locale}-v0.4.png`.

| Range | Families |
|---|---|
| 01–04 | morning, daytime, evening completed/Undo, evening not completed |
| 05–06 | measured-fit vertical fallback, long-localization vertical fallback |
| 07–08 | Why sufficient, Why partial |
| 09–19 | check-in unset/selected, 3 menu opens, staged/focus/suppressed, saved/edited/dismissed |
| 20–29 | Adapt purpose/no selection, six fixed-choice states, cancel, conservative applied, cleared |
| 30–42 | baseline, missing, stale, contradictory, anomalous, user/device conflict, offline, loading, error, AI disabled, kill switch, Health unavailable, access review |
| 43–47 | Sleep route, Activity/load route, Overnight→Activity route, unavailable route, preserved Today return |
| 48–54 | Goals 0, 1, 2, 3, >3, stale→root, unsupported detail→root |
| 55–57 | optional localization suppressed, Production ambiguous/fail closed, DST/time-zone |
| 58–60 | nutrition collapsed, expanded, saved |

AX5: 21 families × en/zh-Hant = 42 in `renders/accessibility/`: 01, 03, 05, 07, 08, 09, 11, 15, 17, 20, 24, 28, 32, 36, 42, 43, 46, 48, 51, 52, 59. Both Why sufficient and partial states are explicit AX5 references. Dark behavior is covered by the complete 240-render standard matrix; AX5 isolates reflow behavior.

Review sheets: 12-frame primary/revised Light English; 14-frame navigation/Goals Dark Traditional Chinese; 21-frame AX5 English. Individual renders are authoritative review frames; sheets are navigation aids.
