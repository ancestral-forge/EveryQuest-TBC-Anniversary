## ADDED Requirements

### Requirement: Unambiguous quest titles
EveryQuest SHALL use a title alone to update history only when exactly one quest in the log matches it.

#### Scenario: Two matching quests
- **WHEN** a progress, objective completion, failure or turn-in notification supplies only a title shared by two active quests
- **THEN** neither quest inherits the event by list position
- **AND** a deferred log scan applies the individual statuses by quest ID

#### Scenario: One matching quest
- **WHEN** a single quest matches the title, even if a header also matches
- **THEN** the event updates that quest immediately using its own category and metadata

#### Scenario: An explicit turn-in
- **WHEN** an event identifies a turned-in quest by ID
- **THEN** only that quest becomes Completed even if another entry shares its title
