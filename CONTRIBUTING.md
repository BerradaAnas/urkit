# Contributing to urKit

Notes for working on the plugin itself. For using it, see the
[README](README.md).

## Repository layout

```
.
├── .claude-plugin/
│   └── marketplace.json          # makes this repo a plugin marketplace
├── plugins/
│   └── urkit/
│       ├── .claude-plugin/
│       │   ├── plugin.json       # plugin manifest
│       │   └── icon.png          # plugin icon, 1024 px
│       └── skills/
│           └── setup/
│               ├── SKILL.md      # the skill: look, interview, plan, build, check
│               ├── interview.md  # question bank and answer-to-file mapping
│               ├── adopt.md      # existing code: full read, value report, diffs to AI files
│               ├── update.md     # update mode: compare, then plan only the differences
│               ├── plan-template.md
│               ├── checklist.md  # final checks
│               └── templates/    # CLAUDE.md, AGENTS.md, rule, skill,
│                                 # settings.json, mcp.json, hook scripts
├── docs/
│   ├── how-it-works.svg          # README terminal picture
│   └── logo.png                  # README logo, a 400 px copy of icon.png
├── .github/workflows/check.yml   # CI: JSON, hook syntax, hook tests
├── CHANGELOG.md
├── CLAUDE.md                     # instructions for Claude when working on this repo
├── CONTRIBUTING.md
├── tests/
│   └── test-hooks.sh             # checks the hook templates with sample input
└── README.md
```

## Test it locally

From the folder that holds this README:

1. Check the files and the hook templates:
   ```bash
   claude plugin validate .
   claude plugin validate plugins/urkit
   bash tests/test-hooks.sh
   ```
2. Try it in a test project without installing anything:
   ```bash
   cd ~/sandbox/test-project
   claude --plugin-dir /path/to/this/repo/plugins/urkit
   ```
   Then in the session:
   ```
   /urkit:setup a small Node API for tracking expenses
   ```
3. Or install it from the local marketplace, the way users will:
   ```bash
   claude plugin marketplace add /path/to/this/repo
   claude plugin install urkit@urkit-marketplace
   ```
   After you edit a file, run `/reload-plugins` in the session.

### What to test

Run it on four projects and check each item:

| Test project | Check that it |
| --- | --- |
| Empty folder | asks what you're building first, and writes nothing before you approve |
| Small repo with no AI config | finds the real test and lint commands, runs `/init`, stays under the size budget |
| Repo with code and a partly wrong CLAUDE.md | shows the value report with evidence, corrects only the wrong lines as a diff, and keeps the rest word for word |
| Repo with a urKit kit, a hand-edited CLAUDE.md and new code | names your edits and keeps them, proposes only what changed, and adds a history entry without touching older ones |

In each one, after the build: `/memory`, `/context`, `/hooks` and
`/permissions` show the new kit, and the hook scripts run.

## Releasing

Raise `version` in `plugins/urkit/.claude-plugin/plugin.json`, the README
badge and `plan-template.md` for each release, so users get the update, and
add an entry to CHANGELOG.md.

To change the icon, replace `plugins/urkit/.claude-plugin/icon.png` with a
square PNG of 512 to 2048 px, under 2 MB, with a transparent background, and
update the smaller README copy, `docs/logo.png`. When you change a README
image, give it a new file name: browsers can keep showing the old one.

## Renaming

The plugin is **urKit** (your kit: a dev kit for your project). Its id is
`urkit`, so the command is `/urkit:setup`, and the repository is
`BerradaAnas/urkit`.

To rename it again, change the plugin `name` in `plugin.json`, the entry
`name` in `marketplace.json` (keep the two the same), and the folder under
`plugins/`. Names can't start with `claude-` or `anthropic-`.

## Roadmap

- **v0.1 (MVP):** interview, plan, build, check.
- **v0.2:** this version. Fixes from real test runs; update mode from
  `.claude/urkit-plan.md`.
- **Next:** evals for the skill, then optional stack packs such as
  Salesforce (Apex, LWC, `sf` CLI).
- **Later:** other AI tools such as Gemini, through `AGENTS.md`.
