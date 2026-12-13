## Why

EveryQuest relies on Questie's internal loader for one chain field. QuestieDB's
public API lets players use chain hints with just the database installed (#72).

## What Changes

- Read optional follow-ups directly from QuestieDB, including pre-contract-6 builds.
- **BREAKING** Older Questie installs without standalone QuestieDB lose
  provider-only hints. Bundled links and recorded statuses still work.

## Capabilities

### New Capabilities

None.

### Modified Capabilities

- `quest-status-model` will accept optional follow-ups without Questie running.

## Non-goals

No database import, new status rules, SavedVariables migration or UI changes.

## Impact

Update the core TOC, QuestRelations, tests and player documentation. Packaging
and workflows stay unchanged. Validate the specs, run the addon gate and compare
real provider builds offline. Check load order and displayed statuses in WoW.
