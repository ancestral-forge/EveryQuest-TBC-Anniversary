## 1. Scope

- [ ] 1.1 Check git status, HEAD, worktrees, origin/main and the quest-status-model requirement against the proposed delta.

## 2. Optional provider

- [ ] 2.1 Update the TOC and QuestRelations. Verify the addon no longer references QuestieLoader and declares only QuestieDB as optional.
- [ ] 2.2 Exercise the public and legacy paths, refusal, malformed input, recovery, precedence and status overrides in the Lua relation and state tests.
- [ ] 2.3 Review README.md and CHANGELOG.md under Unreleased for standalone support and the limitation of Questie-only installs.

## 3. Verification

- [ ] 3.1 Run tools/verify-addon.sh, openspec validate --all and git diff --check.
- [ ] 3.2 Compare follow-ups against QuestieDB 1.1.9 and 1.1.14 offline with Questie absent and present.
- [ ] 3.3 In TBC Anniversary with script errors enabled, reload with neither addon, QuestieDB alone and both addons. Verify the list, skipped-chain status and manual override.
