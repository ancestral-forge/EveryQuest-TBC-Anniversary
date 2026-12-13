#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "${BASH_SOURCE[0]}")/.."
fixture="$(mktemp -d)"
trap 'rm -rf "$fixture"' EXIT
export PACKAGE_REPO_ROOT="$fixture"

for toc in EveryQuest*/*.toc; do
  mkdir -p "$fixture/$(dirname "$toc")"
  printf '## Interface: 20506\n## Version: 1.2.3\n' > "$fixture/$toc"
done
changelog="$fixture/CHANGELOG.md"
raids="$fixture/EveryQuest_Raids/EveryQuest_Raids.toc"
printf '## [1.2.3] - 2026-01-01\n\nRelease text\n\n## [1.2.2]\nOld text\n' > "$changelog"
tools/package-release.sh v1.2.3
grep -Fxq 'Release text' "$fixture/dist/release-notes.md"
if grep -Fq 'Old text' "$fixture/dist/release-notes.md"; then exit 1; fi
cp -R "$fixture/dist" "$fixture/previous"

expect_failure() {
  if tools/package-release.sh v1.2.3 > "$fixture/log" 2>&1; then
    echo "Unexpected success for $1" >&2
    exit 1
  fi
  grep -Fq "$1" "$fixture/log" || { cat "$fixture/log" >&2; exit 1; }
  diff -qr "$fixture/previous" "$fixture/dist"
}

printf '## Interface: 20506\n## Version: 1.2.2\n' > "$raids"
expect_failure 'EveryQuest_Raids.toc'
printf '## Interface: 20505\n## Version: 1.2.3\n' > "$raids"
expect_failure 'EveryQuest_Raids.toc'
printf '## Interface: 20506\n' > "$raids"
expect_failure 'EveryQuest_Raids.toc'
rm "$raids"
expect_failure 'EveryQuest_Raids.toc'
cp "$fixture/EveryQuest/EveryQuest.toc" "$raids"
printf '## [Unreleased]\n## [1x2x3]\n## [1.2.30]\n' > "$changelog"
expect_failure 'CHANGELOG.md'
echo "Release metadata tests passed."
