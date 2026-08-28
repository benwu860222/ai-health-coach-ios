# Limitations

- Static PNGs cannot prove runtime intrinsic measurement, tab state preservation, focus restoration, VoiceOver speech, scrolling, Reduce Motion, or unavailable-route behavior; Engineering and human UAT must verify them.
- AX5 renders cover 20 distinct families rather than duplicating every appearance permutation.
- Contrast values are token-level sRGB references; final SwiftUI compositing and Increased Contrast require measurement.
- Host-rendered SF Symbols/status glyphs are implementation-intent approximations.
- Goal detail support is conditional; Goals-root fallback is authoritative when stable detail is unavailable.
- Other tabs are represented only as inherited destination roots and are not redesigned.
- This package is not clinical guidance, Engineering readiness, UAT/QA evidence, or self-approval.

