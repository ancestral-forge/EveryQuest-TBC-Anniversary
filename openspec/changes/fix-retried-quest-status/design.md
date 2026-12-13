## Context

The legacy reader uses timestamps to distinguish two meanings of status -1. A quest log scan can report a fresh failure without a separate failure event.

## Goals / Non-Goals

Handle both event orders. Leave legacy reads, manual choices and Blizzard's quest UI alone.

## Decisions

Clear stale timestamps in SaveQuestHistoryByID where acceptance and scans meet. An active or ready observation clears both prior attempt times. A failure clears abandonment and keeps any failure time recorded by the event. Changing the reader would reinterpret old records. Handling acceptance alone would miss a failure first observed at login.

## Risks / Trade-offs

A scan cannot establish the exact time of a failure. Leave that timestamp unset when no event provided it. Reverting the code requires no migration, though obsolete timestamps already cleared cannot be reconstructed.
