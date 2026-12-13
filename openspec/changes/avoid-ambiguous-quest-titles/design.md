## Context

The title lookup returns the first matching quest. Several event handlers trust that choice and can change history before a log update arrives.

## Goals / Non-Goals

Keep unique matches and explicit IDs working on Lua 5.1 and Interface 20506. Blizzard retains control of dialogs and rewards.

## Decisions

Hold the first candidate and its header until the remaining log entries have been checked. A second match schedules the existing deferred scan and returns no candidate. This avoids guessing from list position or reading a possibly unrelated dialog during a failure event.

## Risks / Trade-offs

An ambiguous update may be delayed. If the quest leaves the log, completion relies on the existing ID-based events and completion flags. Rolling back the lookup requires no change to SavedVariables.
