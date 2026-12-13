## Why

When several active quests share a title, an event that supplies only the name can update whichever quest happens to come first (#67).

## What Changes

- Use a title only when exactly one quest log entry matches.
- On a tie, let the existing quest log scan update each quest by ID.

## Capabilities

### New Capabilities

None.

### Modified Capabilities

- `quest-status-model` will protect same-name quests from ambiguous status changes.

## Non-goals

No new quest APIs, title translations, changes to Blizzard dialogs or history migration.

## Impact

Everyquest.lua resolves title-only events before writing EveryQuestDBPC history. Verify event handling with Lua 5.1 tests and the addon gate. Live dialog behavior needs a separate client check.
