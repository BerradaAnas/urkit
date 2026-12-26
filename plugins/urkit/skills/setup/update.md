# Update an existing kit

Use this when `.claude/urkit-plan.md` exists. It replaces phases 1 to 3.
Phases 4 and 5 then run on the approved changes only. Read only until the
developer approves.

## 1. Compare the kit with its plan

For each file in the plan's Files table, find its state. Get all checksums
with one plain command, `git hash-object <file> <file> ...`, with no `cd`,
pipe or loop, so it runs without a permission prompt.

| State | How to tell |
| --- | --- |
| unchanged | `git hash-object <file>` starts with the Checksum in the plan |
| edited by hand | the checksum differs |
| unknown | the plan has no checksum (made by urKit 0.1): compare the file with what the plan says, and keep every difference as if it were a hand edit. Who made it is unknown: ask, or write "unknown" in the history |
| removed | the file is gone: the developer may have meant it, so ask before bringing it back |

Also list kit files the plan doesn't mention (new rules, skills or hooks in
`.claude/`). They belong to the developer.

Read `.claude/urkit-history.md` if it exists: it says why the kit is the way
it is. Don't suggest again something the developer removed or turned down.

## 2. Compare the kit with the project today

Do the Phase 1 look again, then check:

- each open `TODO:`: can the code answer it now?
- each command, path and tool the kit names: is it still right, and does it
  work today?
- what the plan left out: does the reason still hold?
- new parts of the project (framework, database, folders, secret files) the
  kit doesn't cover.

## 3. Report, then ask

Show both results in this form:

```
Kit files
- <file>: <state>. <for a hand edit: what the developer changed, quoted>

Project changes that affect the kit
- <what changed> → <file and change it suggests>
```

Then ask what else the developer wants to change, plus only the questions the
code can't answer. If nothing needs changing and there are no hand edits to
record, say so and stop: no plan, no writes.

## 4. Plan only the differences

Use [plan-template.md](plan-template.md) for the files that change. Name the
other kit files on one line, "Not changed: ...", without their content.

- For an existing file, show the change as a diff against the file as it is
  now, never against the old plan.
- Hand edits stay word for word. If one conflicts with a suggested change,
  show both and let the developer choose.
- Removing something from the kit needs its own line in the plan.
- Show the history entry this run will add, from
  [templates/urkit-history.md](templates/urkit-history.md): one row for each
  file this run changes, and one for each hand edit found in step 1 that the
  history doesn't have yet.

Wait for approval as in Phase 3. Then edit files in place in Phase 4 (don't
run `/init` again), and bring `.claude/urkit-plan.md` up to date: it describes
the whole kit as it is now.

Last, add the entry at the top of `.claude/urkit-history.md`, above the older
entries, which stay as they are. If the file doesn't exist (kit made by urKit
0.1), create it with this entry and, below it, a "created" entry with the date
and files from the old plan.

If the developer wants no kit changes but step 1 found hand edits, offer to
record them: a history entry and new checksums, nothing else.
