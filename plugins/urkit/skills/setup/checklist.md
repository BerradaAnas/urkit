# Final check

Run these after the build. Fix problems before you report, with the
developer's OK for anything beyond the approved plan.

1. **Matches the plan:** read each file you wrote next to the approved plan.
   Scripts, permissions and `.gitignore` lines are identical; the instruction
   file has the planned commands, rules and TODOs and no extra ones. Remove
   what wasn't approved, or ask.
2. **JSON parses:** `jq . .claude/settings.json` and, if created, `jq . .mcp.json`.
   No hook `command` holds an absolute path: each starts with the
   CLAUDE_PROJECT_DIR variable, as in templates/settings.json.
3. **Hook scripts run:** for each script in `.claude/hooks/`:
   - it is executable (`chmod +x`),
   - it handles sample input, for example
     `echo '{"tool_name":"Edit","tool_input":{"file_path":"src/app.ts"}}' | .claude/hooks/format-on-edit.sh; echo "exit $?"`
   - a protect hook exits 2 for a protected path and 0 for a normal one,
   - a format or lint hook really changes a badly formatted file: make one in
     the project, run the hook on it, compare, delete it,
   - a lint hook also exits 2 and names the error for a file with a mistake
     `--fix` can't solve.
   If the tool a hook needs is missing, report the hook as "does nothing until
   <tool> is installed", not as working.
4. **Instruction file:** under 120 lines, no invented commands, every
   `TODO:` listed in the report. Commands it tells Claude to run before
   finishing a task work today. If `AGENTS.md` is the shared file,
   `CLAUDE.md` starts with `@AGENTS.md`.
5. **Rules:** each file has valid `paths:` frontmatter or none at all.
6. **Skills:** each `SKILL.md` has `name` and `description` frontmatter on
   line 1, and side-effect skills have `disable-model-invocation: true`.
7. **No secrets** anywhere in the kit. `.env` reads are denied.
8. **Prompt audit:** run `/doctor prompt-audit` (Skill tool) and apply
   fixes the developer agrees to. Needs Claude Code 2.1.283 or later. If the
   Skill tool can't run it, do this short audit and put the command in the
   report for the developer to run: no two instructions conflict or repeat
   each other, each one is specific enough to check, and none states
   something the code already makes obvious.
9. **Checksums:** when every file is final, run `git hash-object <file>` for
   each kit file except the plan and the history, and put the first 12 characters in the
   Checksum column of `.claude/urkit-plan.md`. For a file that existed
   before the kit, do the same. An update run uses them to spot hand edits.
10. **History:** the newest entry in `.claude/urkit-history.md` has a row for
   every file this run changed, and older entries are untouched.
11. **Live check, for the developer:** start a new session, then
   `/memory` (instruction files loaded), `/context` (kit size),
   `/hooks` (hooks registered), `/permissions` (rules active).
