# AI dev kit plan: <project name>

Date: <YYYY-MM-DD> · Made with urKit 0.2.1

## In plain words
- Claude will know: <the project, its commands, your n rules>
- Claude can do alone: <for example: run the tests>
- Claude must ask before: <for example: git push>
- Claude can't: <for example: read or edit .env>
- Automatic: <for example: after each edit, eslint fixes the file and tells Claude what is left>
- Doesn't work yet: <what, and what makes it work; drop the line if nothing>

## The project in one line
<what it is, stack, stage>

## Needs your decision
<Only if a tool is missing: tool, what depends on it, install command, and the
choice: install first, add anyway, or leave out. Otherwise drop this section.>

## Files

| File | Action | Comes from | Why | Checksum |
| --- | --- | --- | --- | --- |
| CLAUDE.md | create | /init, then edited | project summary, commands, conventions | after build |
| .claude/rules/testing.md | create | urKit | test conventions, loads only for test files | after build |
| .claude/skills/<name>/SKILL.md | create | skill-creator or urKit | <repeated job> | after build |
| .claude/settings.json | create or merge | urKit | permissions and hooks below | after build |
| .claude/hooks/<hook-name>.sh | create | urKit | <what it does> | after build |
| .claude/urkit-history.md | create, or add an entry | urKit | what changed in each run, and why | none |
| .gitignore | add 2 lines | urKit | keep personal files out of git | after build |

## Permissions

```json
{ "allow": [...], "ask": [...], "deny": [...] }
```

## Hooks

For each hook: event, matcher, what it does, and the full hook script, exactly
as it will be written.

## Instruction file
The commands, working rules and TODO lines it will hold.

## .gitignore
Every line to add.

## Recommended, for you to run

- `<install command>`: <why>

## Left out on purpose
- <item>: <one-line reason>

## Open TODOs
- <item>

## History entry
### <YYYY-MM-DD>: <created, or updated: why>

| File | Change | By | Why |
| --- | --- | --- | --- |
| <one row per file> | <what changes> | urKit or developer | <reason> |

<In the saved plan, replace this section's content with: See
.claude/urkit-history.md.>

---
Approve, change something, or cancel?
