## 1. Baseline

- [x] 1.1 Inspect clean worktree 54acf69, release-delivery and both release paths. Run tools/verify-addon.sh.
- [x] 1.2 Save a local baseline package and reproduce invalid builds using temporary copies of the TOCs and changelog.

## 2. Validation

- [x] 2.1 Check module metadata and the exact heading before replacing dist. Run the package regression script and ShellCheck.
- [x] 2.2 Compare the local ZIP and generated notes against the baseline. Verify archive contents and SHA-256.
- [x] 2.3 Review the diff, run tools/verify-addon.sh and openspec validate --all.
