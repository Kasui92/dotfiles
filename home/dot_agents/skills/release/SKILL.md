---
name: release
description: Prepare and publish a release: next version, tag, release notes and changelog. Use when the user asks to release, tag a version, write release notes or update a CHANGELOG.
---

# Release

## Context

1. Forge from `git remote get-url origin`, as in the `pull-request` skill (`gh release`, `glab release`, `fj release`).
2. Version scheme from the existing tags (`git tag --sort=-creatordate | head`):
   - `vX.Y.Z` / `X.Y.Z`: semver.
   - `YYYYMMDD.N`: CalVer, date plus a daily counter.
   - `package@X.Y.Z`: monorepo release tooling (changesets, release-it, ...): use the repo's scripts, do not tag by hand.
   - No tags: ask.
3. Tag type from history: `git cat-file -t <last-tag>` (`tag` = annotated, `commit` = lightweight).
4. Release flow from history: if releases arrive through a merge from an integration branch (e.g. `dev → main`) and the tag sits on that merge, open that merge with the `pull-request` skill first, titled with the version.
5. Release tooling or CI jobs triggered by tags (`.gitlab-ci.yml`, `.github/workflows`, `.forgejo/workflows`, `package.json` scripts): follow them instead of duplicating their steps.

## Next version

- Changes: `git log <last-tag>..HEAD --no-merges --oneline`, plus the diff when messages are vague.
- Semver: breaking change → major, `feat` → minor, otherwise patch. Before 1.0, breaking → minor.
- CalVer: today's date; counter = highest existing counter for today + 1, else 1.
- Propose the version with the reason; the user decides.

## Notes

Language of the repo history. One pattern for every release, Keep a Changelog sections in this order, skipping empty ones:

```markdown
### Breaking changes

- What breaks and what to do about it.

### Added

- What users can do now.

### Changed

- What behaves differently.

### Removed

- What is gone.

### Fixed

- What was wrong and now works.
```

- Forge release: the body starts at the first section, the title carries the version. No intro paragraph, no "What's Changed", no "Full Changelog" link.
- `CHANGELOG.md`: the same sections under `## [X.Y.Z]`, newest first, included in the release commit. Missing: ask before creating one.

Writing:

- Write for the users of the project, not for its developers: what they can do now, what behaves differently.
- `-` bullets, one short sentence per change; merge related commits; drop `ref` and `chore` unless users notice them.
- No grouping or prefix by package or area: the sentence says what it concerns.
- A breaking change says how to migrate, or links the upgrade guide that does.
- No commit hashes, author names, `by @user` or attribution lines.

## Publishing

1. Show version, tag target commit, notes and changelog diff, and wait for approval.
2. Changelog or version-file changes: commit with the `commit` skill (`chore: release <version>` or the repo's equivalent).
3. Tag: `git tag -a <version> -m <version>` or `git tag <version>`, matching history. Signed tags (`-s`) if earlier tags are signed (`git tag -v <last-tag>`).
4. Push: `git push origin <branch>` then `git push origin <version>`.
5. Release on the forge with the notes, unless CI creates it from the tag:
   - `gh release create <version> --title <version> --notes-file <file>`
   - `glab release create <version> --name <version> --notes-file <file>`
   - `fj release create --tag <version> --body "$(cat <file>)" <version>`
6. Report the URL.
