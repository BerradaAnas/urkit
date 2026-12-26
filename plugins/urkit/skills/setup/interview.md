# Interview question bank

Pick only the questions Phase 1 didn't answer. Group up to 4 per round.
Offer concrete options from what you found, plus "Other".

## Round 1: the project

1. **What are you building, and for whom?** Ask this first, alone, in plain
   text with no options. (Skip if the developer passed a description or the
   code or README shows it.)
2. **Stack:** confirm what you detected, or ask for an empty folder.
   Options from the manifests you found.
3. **Stage:** brand new, early, or a mature codebase with existing conventions?
4. **Team:** just you, or a team that will commit the kit and share it?

## Round 2: how you want Claude to work

5. **What should Claude always do?** For example: run tests before saying a
   task is done, follow a naming convention, write in a given language.
   These become the instruction file and rules.
6. **What must Claude never do?** For example: push to main, touch a folder,
   read secrets, change the database schema. These become `deny` permissions
   or a blocking hook, not only a sentence.
7. **Repeated tasks:** which jobs do you do again and again (add an endpoint,
   write a migration, deploy to a sandbox, write release notes)?
   The top 1 to 3 become project skills.
8. **Automatic checks:** after Claude edits a file, should it format or lint
   it automatically? Which files should it never edit?
   These become hooks.

## Round 3: only if needed

9. **Other AI tools:** will this repo also be used with Cursor, Codex, Gemini
   or Copilot? If yes, propose `AGENTS.md` as the shared file.
10. **External tools (MCP):** does Claude need to reach a service (issue
    tracker, database, browser, docs)? Only add MCP servers they name.
11. **Commands Claude may run without asking:** confirm the build, test and
    lint commands you found. These go in `allow`.
12. **Language:** what language should code comments and docs be written in?

## Mapping answers to the kit

| Answer | Goes into |
| --- | --- |
| Project summary, stack, commands, conventions | CLAUDE.md or AGENTS.md |
| Conventions for part of the code (tests, API, UI) | `.claude/rules/<topic>.md` with `paths:` |
| Hard "never" items | `permissions.deny` or a PreToolUse hook |
| Safe commands to run freely | `permissions.allow` |
| Risky commands to confirm | `permissions.ask` |
| Format or lint after edits | PostToolUse hook on `Write|Edit.*` |
| Repeated multi-step jobs | `.claude/skills/<name>/SKILL.md` |
| External services | `.mcp.json` (only on request) |
| Language support, security checks | Official plugin, recommended with its install command |
