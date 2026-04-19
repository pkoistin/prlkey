# Development

## Commits

- Commit locally early and often. Small, focused commits.
- Unpushed history is editable (including `main` before the first push). Pushed history is fixed.
- No `Co-Authored-By:` trailers for AI agents.

## Pushing

- A push **is** a release. Never automatic.
- Automated agents never push.

## Branches and worktrees

- Non-trivial work goes on an `agent-task-*` branch in its own worktree:

  ```sh
  git worktree add /tmp/prlkey-agent-task-foo -b agent-task-foo main
  ```

- Land on `main` via squash-merge.
- Direct commits on `main` are only tolerable for trivial human fixes (typos, one-line policy tweaks).
- Automated agents never edit `main` directly — always via an `agent-task-*` branch.

## Versioning

- CalVer of the form `YY.M.D` — two-digit year, month, day, **none** zero-padded.
- Each release is an annotated git tag named `vYY.M.D`.
- At most one release per calendar day.
- `make release` tags today's `vYY.M.D` on `main` and pushes `main` + the tag (refuses dirty tree or an existing tag).
