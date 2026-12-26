# Add a kit to a project that already has code

Use this when the project has source code and no `.claude/urkit-plan.md`. It
adds to phases 1 to 3: a full read of the code, a value report, and changes to
the AI files the project already has. The application's own code is never
changed.

## 1. Read the whole codebase

List the files with `git ls-files` (without git, list the folder and skip
dependencies and build output). Skip generated and vendored code, binaries,
lockfiles, and the sensitive files from Phase 1. Then:

- **Up to about 100 source files:** read them all.
- **More:** give each main folder to an Explore subagent, and ask for the
  points below with file names as evidence. Read the entry points, the config
  and one typical file of each kind yourself.

Find out:

- how it fits together: entry points, layers, how a request or job flows,
- conventions the code really follows, with two or more files as evidence,
- how tests are written and where they live,
- risky places: generated files, migrations, payments, auth, secrets,
- jobs the git history shows again and again (`git log --stat -30`),
- code that contradicts itself: two ways to do one thing. Ask which is right.

## 2. Check the AI files the project already has

Compare each statement in `CLAUDE.md`, `AGENTS.md`, `.claude/` and other
tools' files with the code:

| Finding | What to propose |
| --- | --- |
| true and useful | keep it, word for word |
| wrong today (a command, path or tool that doesn't exist) | the corrected line |
| contradicts the code or another instruction | ask which is right |
| missing: Claude would get it wrong without being told | a new line, rule, hook or permission |
| obvious from the code, or repeated | leave it, and mention it once |

## 3. Interview

Ask only what the code can't tell: contradictions, things Claude must never
do, and which repeated jobs should become skills. State the conventions you
found and let the developer correct them.

## 4. Show the value report, then the plan

Put this report before the plan, in the same message:

```
# What urKit adds to <project>

Read: <n of m source files; name what you skipped or only sampled>

**In short:** <two sentences: what Claude gets wrong or has to rediscover in
this project today, and what changes with the kit>

| Today | Evidence | With the kit |
| --- | --- | --- |
| <problem Claude would hit> | <file:line, or the command and its result> | <file and what it does about it> |

**Already good, kept as it is:** <list>
**The kit won't help with:** <problems found that need a code change or a decision>
```

Every row needs evidence from this project. Don't estimate time saved or give
scores: nothing here measures them. If the project is already well set up, say
that urKit adds little and propose only the rows that hold, or nothing.

Then show the plan from [plan-template.md](plan-template.md). For each existing
file, show the change as a diff, with a reason for every line that is removed
or replaced. The developer can refuse any single change and approve the rest.
In Phase 4, edit existing files in place and don't run `/init` when an
instruction file exists.
