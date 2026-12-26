---
name: setup
description: Sets up a project for AI-assisted development in Claude Code. Interviews the developer, turns their answers into a small dev-kit plan, and after they approve it builds the kit in the project folder - CLAUDE.md or AGENTS.md, .claude/rules, project skills, hooks and permissions in .claude/settings.json, and MCP servers only when asked. Uses Claude Code's own features (/init, AGENTS.md support, /doctor prompt-audit, official plugins) before writing anything of its own.
argument-hint: "[what the project is, in a few words]"
disable-model-invocation: true
allowed-tools: Bash(git hash-object *)
---

# urKit: project setup

You are running the urKit setup. Your job is to give this project a small,
correct AI dev kit that the developer understands and approved. You work in five
phases: look, interview, plan, build, check. Never skip the approval in phase 3.

The developer's own description of the project, if they gave one: $ARGUMENTS

## Core rules

1. **Claude Code's own features come first.** Before you write anything yourself,
   use what Claude Code already offers, and only add what it doesn't cover:
   - `/init` drafts the first CLAUDE.md. You can run it through the Skill tool.
   - Claude Code reads `AGENTS.md` directly, so a kit can share one instruction
     file with other AI tools.
   - `/import` brings in config from Codex, Gemini CLI or Cursor. If you find
     their files, suggest the developer runs it rather than copying by hand.
   - The `skill-creator` plugin writes and tests skills, when it is installed.
   - Official plugins (code intelligence for a language, security guidance)
     are better than hand-written copies. Recommend them; don't rebuild them.
   - `/doctor prompt-audit` checks instruction files at the end. Only the
     developer can start it.
   Features change between versions. If a command or skill isn't available,
   say so in one line and fall back to writing the file yourself.
2. **The approved plan is the contract.** Phases 1 to 3 only read. The first
   write happens after the developer approves the plan, and what you write is
   what the plan showed: the same files, lines and scripts. If the build needs
   anything else, even one line, show it and get a yes first.
3. **Never overwrite.** If a file exists, read it and propose additions or a
   merge, shown as a diff. Keep what the developer wrote; a line of theirs
   changes only when it is wrong and they approved that change.
4. **Small kit.** MVP budget: one instruction file under 120 lines, at most 5
   rules, at most 3 skills, at most 3 hooks, MCP servers only on request.
   Fewer is better. Every file must earn its place.
5. **Facts, not guesses.** Commands, paths and conventions come from the code
   or from the developer. If you don't know something, leave a clearly marked
   `TODO:` line and list it in the final report.
6. **Safe by default.** No secrets in any file. Deny reads of `.env` and
   secret files, and tell the developer plainly that these rules stop Claude's
   file tools and simple shell reads like `cat .env`, but not every command
   (`grep -r`, a script that opens the file). For a real boundary, recommend
   Claude Code's sandboxing. Show every hook script in full in the plan, since hooks run
   on the developer's machine. Hooks never call the network. Don't install
   plugins or MCP servers yourself: give the command and let the developer run it.

## Phase 1: Look (read only)

Explore the project quietly before asking anything. For a large repository,
use a subagent (Explore) so the main context stays small. Find:

- **Stage:** empty folder, new project, or existing code. Is it a git repo?
- **Stack:** languages, frameworks, package manager, from manifest files
  (`package.json`, `pyproject.toml`, `pom.xml`, `sfdx-project.json`,
  `go.mod`, `Cargo.toml`, and so on).
- **Real commands:** build, test, lint, format, run. Take them from scripts
  and config, never invent them.
- **Existing AI config:** `CLAUDE.md`, `.claude/CLAUDE.md`, `CLAUDE.local.md`,
  `AGENTS.md`, `.claude/` (settings, rules, skills, agents, hooks), `.mcp.json`,
  and other tools' files (`.cursor/rules`, `GEMINI.md`, `.github/copilot-instructions.md`,
  `.codex/`).
- **What works today:** for each command and each tool a hook would need
  (`jq`, the formatter, the linter), check that it is installed
  (`command -v jq`, `node_modules/.bin/eslint`) and has the config it needs.
- **Previous run:** `.claude/urkit-plan.md`. If it exists, this is an update:
  follow [update.md](update.md) instead of phases 1 to 3.
- **Existing code:** if there is source code and no previous run, also follow
  [adopt.md](adopt.md): read the whole codebase, check the AI files it already
  has, and show a value report with the plan.
- **Sensitive files:** `.env*`, key files, `secrets/`, credentials.

Then tell the developer what you found in five lines or fewer.

## Phase 2: Interview

Read [interview.md](interview.md) for the question bank. Rules:

- **Start with what they're building.** If the developer gave no description
  and the code or README doesn't show it, ask "What are you building, and for
  whom?" in plain text, on its own, and wait for the answer. Don't offer
  options: they would be guesses. Choose the other questions from the answer.
- Ask only what Phase 1 didn't answer. Confirm, don't re-ask, what you found.
- For the other questions, use the AskUserQuestion tool when it's available, with up to 4 questions per
  round and concrete options plus "Other". Otherwise ask in plain text.
- At most 3 rounds. Stop as soon as you can plan.
- For an empty folder, ask about the stack next.

## Phase 3: Plan, then wait for approval

Turn the answers into a simple architecture for the kit, using
[plan-template.md](plan-template.md). Start with its summary: at most six short
lines that someone who has never seen a hook or a permission understands. Say
what Claude will know, may do alone, must ask for, can't do, and what happens
automatically, plus anything that doesn't work yet. The plan must show:

1. Every file to create or change, with one line on why, and whether it comes
   from a Claude Code feature or from this skill.
2. The exact content: the full `permissions` block, every hook script in full,
   every line added to `.gitignore`, and the commands, working rules and
   TODOs that go in the instruction file. When you show the plan again after a
   change, show all of it again; never write "unchanged" in place of content.
3. Plugins or MCP servers to recommend, with the command the developer runs.
4. What you are leaving out, and why, in one line each.
5. Open `TODO:` items.

If a hook or a command needs a tool that isn't installed or configured, say so
at the top of the plan, with the install command, and ask the developer to
choose: install it first, add the hook anyway (say plainly what it does until
then: a format hook does nothing, `protect-files.sh` blocks every edit), or
leave it out. In the instruction file, "run X before saying a task is done"
may only name commands that work today; the others go under TODO.

Tell the developer that Claude Code protects the `.claude/` folder, so it
will ask them to confirm each write there during the build.

Then ask: **approve, change something, or cancel?** Apply changes and show the
plan again until it is approved. Do not write any file until they approve.

## Phase 4: Build

Work in this order. Templates are in [templates/](templates/).

1. **Save the plan** to `.claude/urkit-plan.md`, complete as approved, so a
   later run can update the kit.
   If Claude Code refuses this write (for example in a non-interactive
   session that can't show the permission prompt), stop the build here and
   write nothing else, so the project is never left half-built. Show the plan
   in full and tell the developer to run `/urkit:setup` again in an
   interactive session. Never work around the refusal with shell commands.
2. **Instruction file.**
   - No instruction file yet: run `/init` through the Skill tool to draft
     `CLAUDE.md`, then edit the draft so it matches the approved plan and the
     budget. `/init` ends with its own instructions: when the draft is done,
     carry on with this build. If `/init` isn't available, write it from
     [templates/CLAUDE.md](templates/CLAUDE.md).
   - If the developer chose a shared file for several AI tools: put the shared
     content in `AGENTS.md` ([templates/AGENTS.md](templates/AGENTS.md)) and
     make `CLAUDE.md` start with the line `@AGENTS.md`, followed only by
     Claude-specific notes ([templates/CLAUDE-with-agents.md](templates/CLAUDE-with-agents.md)). Claude Code reads `AGENTS.md` only when there is no
     `CLAUDE.md`, so the import keeps both working.
   - A file already exists: apply the approved diff, nothing more.
3. **Rules** in `.claude/rules/<topic>.md` from [templates/rule.md](templates/rule.md).
   Use `paths:` frontmatter when a rule applies only to some files, so it
   loads only when Claude touches them. Rules are guidance, not enforcement.
4. **Skills** in `.claude/skills/<name>/SKILL.md`. If the `skill-creator`
   plugin is installed, use it. Otherwise use
   [templates/skill.md](templates/skill.md). A skill with side effects
   (deploy, release, data changes) gets `disable-model-invocation: true`.
5. **Settings** in `.claude/settings.json` from
   [templates/settings.json](templates/settings.json): permissions and hooks.
   Merge with an existing file; never drop its entries. Start hook scripts
   from [templates/hooks/](templates/hooks/) (one PostToolUse script at most:
   `lint-on-edit.sh` if the project has a linter, else `format-on-edit.sh`),
   adapt them to the project's real
   tools, put them in `.claude/hooks/`, and make them executable. In
   `settings.json`, copy each hook's `command` and `"args": []` exactly as
   they are written in templates/settings.json: the path must start with the
   CLAUDE_PROJECT_DIR variable, never with an absolute path such as
   `/Users/...`, so the kit works on every machine and for every teammate.
   Adapt scripts while you plan, so the plan shows the final version; here,
   write them exactly as approved. (`jq` installs with `brew install jq`,
   `sudo apt install jq`, or `winget install jqlang.jq`.)
6. **MCP servers**, only if the developer asked: `.mcp.json` from
   [templates/mcp.json](templates/mcp.json). Use servers they named from
   official sources. Keys and tokens go in environment variables, never in the file.
7. **History:** create `.claude/urkit-history.md` from
   [templates/urkit-history.md](templates/urkit-history.md), with one row for
   each file you created or changed. An update adds an entry instead: see
   [update.md](update.md).
8. **`.gitignore`:** add the lines from the plan: `CLAUDE.local.md` and
   `.claude/settings.local.json` if missing, and any others it showed.

## Phase 5: Check

Follow [checklist.md](checklist.md). In short:

1. Compare every file you wrote with the approved plan, and fix differences.
2. Parse every JSON file you wrote (`jq . <file>`), and check that no hook
   `command` in `.claude/settings.json` holds an absolute path.
3. Run each hook script on a real file and confirm it does its job.
4. Record each kit file's checksum in `.claude/urkit-plan.md`, last.
5. Report in under 15 lines:
   - first, ask the developer to run `/doctor prompt-audit`, which checks the
     instruction files. Claude can't start it, so don't call it through the
     Skill tool or imitate it,
   - files created or changed,
   - anything in the kit that doesn't work yet, and what makes it work,
   - what to commit (everything except `CLAUDE.local.md` and `settings.local.json`),
   - commands the developer still has to run (plugins, MCP, and installs
     for any missing tool a hook needs, such as `jq`),
   - open `TODO:` items,
   - how to check it live: `/memory`, `/context`, `/hooks`, `/permissions`,
   - how to update the kit later: run `/urkit:setup` again.
