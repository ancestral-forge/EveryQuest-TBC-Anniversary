## 1. Reproduction

- [x] 1.1 Inspect the clean task branch at af10c10, quest-status-model and existing event handlers. Run tools/verify-addon.sh on the baseline.
- [x] 1.2 Reproduce the first-match error in tools/test-quest-data-startup.lua with two active quests sharing one title.

## 2. Fix and verification

- [x] 2.1 Defer ambiguous updates to the existing scan. Verify per-ID status, unique titles, headers and explicit turn-ins in the focused test.
- [x] 2.2 Check the fix appears under Unreleased in CHANGELOG.md.
- [x] 2.3 Review the diff and run tools/verify-addon.sh and openspec validate --all.
- [ ] 2.4 In TBC Anniversary with script errors enabled, check progress, failure and turn-in for unique and matching titles when available.
