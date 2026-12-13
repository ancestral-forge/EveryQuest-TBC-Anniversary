## MODIFIED Requirements

### Requirement: Optional fail-open chain provider
EveryQuest SHALL remain usable without Questie or QuestieDB. It SHALL use
QuestieDB only for missing follow-ups, treating its answers as untrusted
session data and keeping them out of SavedVariables.

#### Scenario: Questie returns a relationship
- **WHEN** a compatible standalone QuestieDB returns a distinct finite integer ID from 1 through 16777215 for a missing follow-up
- **THEN** EveryQuest uses that relationship for chain status with or without Questie enabled
- **AND** bundled follow-ups retain priority

#### Scenario: Older standalone database
- **WHEN** QuestieDB predates the versioned accessor and provides a valid legacy lookup
- **THEN** the same chain hints remain available

#### Scenario: Questie is absent or faulty
- **WHEN** QuestieDB is missing, disabled, malformed, throws, refuses the contract or returns nil, an invalid ID or the current quest
- **THEN** EveryQuest continues without raising an addon error or deriving a status from that answer
- **AND** a refused contract cannot be bypassed through the legacy library or Questie

#### Scenario: Questie later recovers
- **WHEN** an earlier lookup failed or returned a dubious answer and a later lookup returns a valid relationship
- **THEN** EveryQuest accepts the later relationship without requiring a reload
