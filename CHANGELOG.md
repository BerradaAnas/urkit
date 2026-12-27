# Changelog

## 0.2.1 (2026-12-26)

- Update runs can produce a report of what the kit does for the project, with
  evidence, without writing anything: `/urkit:setup give me a report`.
- When the kit was made by an older urKit, an update suggests what the new
  version does better.
- The developer is asked to run `/doctor prompt-audit` at the end.

## 0.2.0 (2026-12-26)

- Update mode: running `/urkit:setup` again compares the kit with the code,
  keeps hand edits, and plans only the differences.
- Existing-project mode: a full read of the codebase, a value report with
  evidence, and changes to AI files proposed as diffs.
- Kit history in `.claude/urkit-history.md`.
- New `lint-on-edit.sh` hook template. Missing tools are flagged in the plan.

## 0.1.0 (2026-12-19)

First release: look, interview, plan, build, check.

- Builds `CLAUDE.md` or `AGENTS.md`, path-scoped rules, project skills,
  permissions and hooks, and `.mcp.json` on request.
- Nothing is written before approval, and existing files are never overwritten.
- Hook paths use `${CLAUDE_PROJECT_DIR}`, so a kit works on every machine.
- If Claude Code refuses writes into `.claude/`, the build stops before
  writing anything else.
