## 1. Reproduction

- [x] 1.1 Check the clean task worktree against origin/main (581500e), inspect quest-status-model and run tools/verify-addon.sh on the baseline.
- [x] 1.2 Reproduce the incorrect retry status in tools/test-quest-data-startup.lua using the quest log and event handlers.

## 2. Correction

- [x] 2.1 Update the history writer and pass the retry, missed acceptance, timestamp and legacy status tests.
- [x] 2.2 Check the player-facing fix appears under Unreleased in CHANGELOG.md.
- [x] 2.3 Review the diff and run tools/verify-addon.sh and openspec validate --all.

## 3. Client verification

- [ ] 3.1 With script errors enabled in TBC Anniversary, abandon a quest, accept it again, fail it and check that the row and tooltip say Failed.
