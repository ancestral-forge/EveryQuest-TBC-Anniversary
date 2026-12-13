## Why

After a player retries a quest, an old abandonment can make a new failure look like a second abandonment (#65).

## What Changes

- Retire obsolete attempt timestamps on acceptance and quest log updates.
- Keep the existing interpretation of old history until a new observation arrives.

## Capabilities

### New Capabilities

None.

### Modified Capabilities

- `quest-status-model` will distinguish a current failure from an earlier abandonment.

## Non-goals

No schema migration, quest event changes, new UI, or changes to daily completion tracking.

## Impact

Everyquest.lua updates existing EveryQuestDBPC history fields. Check the sequence with Lua 5.1 and the addon gate. Event timing and visible status still need a separate check in WoW.
