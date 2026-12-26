#!/usr/bin/env bash
# PostToolUse hook: lint the file Claude just wrote or edited, fix what can be
# fixed, and tell Claude about the rest.
# Exit 2 shows the errors to Claude; the edit itself is kept.
# Replace the commands in the case block with the project's real linters.
# To format as well, run the formatter first in this script: two PostToolUse
# hooks would run at the same time and write to the same file.
# Needs jq. Does nothing while jq or the linter is missing.

command -v jq >/dev/null 2>&1 || exit 0

file=$(jq -r '.tool_input.file_path // empty' 2>/dev/null)
[ -z "$file" ] && exit 0
[ -f "$file" ] || exit 0
cd "${CLAUDE_PROJECT_DIR:-.}" || exit 0

case "$file" in
  *.js|*.mjs|*.cjs|*.jsx|*.ts|*.tsx)
    [ -x node_modules/.bin/eslint ] || exit 0
    out=$(node_modules/.bin/eslint --fix "$file" 2>&1); code=$? ;;
  *.py)
    command -v ruff >/dev/null 2>&1 || exit 0
    out=$(ruff check --fix "$file" 2>&1); code=$? ;;
  *)
    exit 0 ;;
esac

case "$code" in
  0) exit 0 ;;
  1) # eslint and ruff: errors are left that --fix can't solve
    echo "Lint errors left in $file:" >&2
    printf '%s\n' "$out" | head -n 40 >&2
    exit 2 ;;
  *) # the linter itself failed, for example a broken config: tell the developer
    why=$(printf '%s\n' "$out" | grep -m1 -i 'error' || printf '%s\n' "$out" | grep -m1 .)
    echo "lint-on-edit: the linter could not run on $file: $why" >&2
    exit 1 ;;
esac
