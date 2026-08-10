# AHC-7 Rollback Plan v4.0

Status: **READY FOR LOCAL CANDIDATE; NOT A PRODUCTION ROLLBACK**

This branch is isolated from the approved design base `97c5063db24a6d326ed84b0da7bee95043280343` and has not been pushed, merged, distributed through TestFlight, or released.

If Mac validation fails:

1. Keep the candidate branch and its evidence immutable.
2. Record the failing Xcode/Simulator configuration and exact test or visual variance.
3. Repair on a new local branch derived from this candidate or return to UI/UX review if the approved design must change.
4. Re-run the full Mac build/test/render gate against the repaired exact commit.

To abandon the candidate without destructive Git operations, switch back to the original branch or delete the imported local branch only after preserving any required defect evidence. Production rollback is not applicable because no Production mutation occurred.
