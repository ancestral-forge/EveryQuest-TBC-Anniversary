## Context

Direct builds and the GitLab release job can run without the GitHub TOC checks. The builder currently removes dist before it reads the changelog.

## Goals / Non-Goals

Keep one shared builder and the existing archive layout, links and checksums. No addon code or workflow changes.

## Decisions

Check the TOCs in the existing package list. Extract the notes before staging and compare the bracketed version literally so dots cannot match other characters. An existing empty section retains the current fallback text.

## Risks / Trade-offs

These checks protect previous outputs from bad metadata. A later disk or ZIP failure can still interrupt a valid build. Reverting the script restores the old behavior without migration.
