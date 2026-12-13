## MODIFIED Requirements

### Requirement: Version consistency
All `EveryQuest*` TOC files SHALL use Interface `20506` and the same release
version before packaging. The builder SHALL reject missing or inconsistent
metadata before replacing any existing output.

#### Scenario: Building a release
- **WHEN** `tools/package-release.sh v<version>` runs
- **THEN** the tag version matches the primary TOC, every module TOC, and a changelog heading

#### Scenario: Invalid module
- **WHEN** a packaged module lacks its TOC, expected version or required interface
- **THEN** the command fails, identifies the affected file and leaves dist unchanged

#### Scenario: Missing changelog heading
- **WHEN** CHANGELOG.md lacks the exact bracketed version heading, even if a similar version is present
- **THEN** the command fails with the expected heading and leaves dist unchanged
