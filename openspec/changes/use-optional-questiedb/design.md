## Context

QuestRelations already prefers bundled follow-ups and validates external IDs.
QuestState owns derived status and manual history precedence.

## Goals / Non-Goals

Keep one read-only provider in QuestRelations. Preserve the existing source
labels and leave quest events, Blizzard UI and player history alone.

## Decisions

- Declare `OptionalDeps: QuestieDB` for load order. A hard dependency would
  prevent players without the database from opening EveryQuest.
- Follow the [public API](https://github.com/Questie/QuestieDB/blob/v1.1.14/docs/api.md#getting-started).
  Request `GetLibQuestieDB(6, "EveryQuest")` and use the legacy global only
  when this accessor is absent. Respect refusal. Drop the private loader path.
- Protect library discovery and `Quest.Get(id, "nextQuestInChain")` against
  errors. Reuse a successful binding and cache only validated follow-ups.
  Recheck failed lookups so late initialization can recover.

## Risks / Trade-offs

Questie-only installations lose external hints. Document the optional database
and keep the bundled lists independent. Reverting the TOC and provider restores
the old path without migrating data.
