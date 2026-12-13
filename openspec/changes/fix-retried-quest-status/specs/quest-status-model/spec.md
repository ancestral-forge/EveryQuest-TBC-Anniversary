## ADDED Requirements

### Requirement: Status of a retried quest
On TBC Anniversary (Interface 20506, Lua 5.1) EveryQuest SHALL use fresh quest log evidence for the current attempt while preserving completion history and compatibility with schema version 1.

#### Scenario: Another attempt starts
- **WHEN** a previously abandoned or failed quest is accepted again or the log shows it in progress or ready to turn in
- **THEN** the old failure and abandonment times are cleared
- **AND** the completion count and last completion time remain intact

#### Scenario: The log reports a failure
- **WHEN** a quest log scan reports failure after a previous abandonment, even if acceptance was missed
- **THEN** the displayed status is Failed
- **AND** a repeated scan preserves the recorded failure time

#### Scenario: No new evidence
- **WHEN** a legacy abandoned record is read without a new observation
- **THEN** it continues to display Abandoned without any saved data changes
