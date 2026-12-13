## Why

The shared builder can replace a good ZIP even when a module still carries an older version or the changelog has no entry for the requested tag (#71).

## What Changes

- Check the packaged TOCs and locate the exact release heading before touching dist.
- Identify the offending file and stop on invalid metadata.

## Capabilities

### New Capabilities

None.

### Modified Capabilities

- `release-delivery` defines how invalid release inputs affect the previous build.

## Non-goals

No publishing, CI changes, version bump, gameplay changes or new release format.

## Impact

Both GitHub and GitLab call tools/package-release.sh. Verify failures in a temporary fixture and compare successful packages, checksums and notes locally. No client or SavedVariables behavior changes.
