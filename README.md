<p align="center">
  <img src="plugins/urkit/.claude-plugin/icon.png" alt="urKit" width="200">
</p>

# urKit

![Claude Code plugin](https://img.shields.io/badge/Claude%20Code-plugin-d97757)
![version](https://img.shields.io/badge/version-0.2.1-blue)
![license](https://img.shields.io/badge/license-MIT-green)

Set up any project for Claude Code in one command. urKit looks at your code,
asks you a few questions, shows you a plan, and builds a small AI dev kit for
your project once you approve it.

<p align="center">
  <img src="docs/hero.svg" alt="Install urKit with one command, run /urkit:setup, read the plan in plain words, approve it, and get CLAUDE.md, rules, skills and settings" width="880">
</p>

## Install

In Claude Code, run:

```
/plugin install urkit --marketplace BerradaAnas/urkit
```

Or from a terminal:

```bash
claude plugin marketplace add BerradaAnas/urkit
claude plugin install urkit@urkit-marketplace
```

## Use

Open Claude Code in your project and run:

```
/urkit:setup a small Node API for tracking expenses
```

The description after the command is optional. Then:

1. **Look:** Claude reads your project: stack, real commands, existing AI config.
2. **Interview:** it asks only what it couldn't find out.
3. **Plan:** it shows every file it will create, every permission and hook.
4. **You approve:** nothing is written until you say yes.
5. **Build and check:** it writes the kit and checks that it works.

### Already have a project?

Run the same command. urKit reads your codebase and the AI files you already
have, then shows a report of what it would add, with evidence from your code,
next to the plan. It proposes changes to your AI files as diffs you can accept
or refuse one by one, and never touches your application code. On a large
codebase the first read takes longer and uses more tokens.

### Update the kit

Run `/urkit:setup` again when your project changes. It compares the kit with
your code, keeps the edits you made by hand, and proposes only what's new,
including improvements from newer versions of urKit. To see what the kit does
for you, without changing anything, run `/urkit:setup give me a report`.

## What you get

- `CLAUDE.md`, or `AGENTS.md` shared with other AI tools
- `.claude/rules/` with rules for parts of your code
- `.claude/skills/` for jobs you repeat
- permissions and hooks in `.claude/settings.json`
- `.mcp.json`, only if you ask for MCP servers
- `.claude/urkit-history.md`: what changed in the kit each time you ran urKit,
  including your own edits, and why

It never overwrites your files, keeps the kit small, and uses Claude Code's
own features (`/init`, official plugins) before writing anything of its own. At
the end it asks you to run `/doctor prompt-audit`, which checks the result.

## Requirements

- Claude Code 2.1.283 or later
- `jq`, for the hooks (`brew install jq`, `sudo apt install jq`, or
  `winget install jqlang.jq`)
- macOS, Linux, or Windows with Git Bash

## License

MIT. Working on urKit itself? See [CONTRIBUTING.md](CONTRIBUTING.md).
