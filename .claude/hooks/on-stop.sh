#!/usr/bin/env bash
# Runs the repo's checks when a cloud session tries to finish.
# Exit 0 = done, exit 2 = failed (Claude reads stderr and keeps going).
# Any other code means the hook itself broke, so failures are mapped to 2.
set -u
if [ "${CLAUDE_CODE_REMOTE:-}" != "true" ]; then echo "on-stop: local session, skipping checks"; exit 0; fi
cd "${CLAUDE_PROJECT_DIR:-$(git rev-parse --show-toplevel)}" || { echo "on-stop: no project dir" >&2; exit 2; }
tries_file="${TMPDIR:-/tmp}/check.tries"
tries=$(cat "$tries_file" 2>/dev/null || echo 0)
if [ "$tries" -ge 3 ]; then
  rm -f "$tries_file"
  echo '{"systemMessage":"scripts/check.sh still fails after 3 tries. Stopping; say so in the PR."}'
  exit 0
fi
if out=$(bash scripts/check.sh 2>&1); then
  rm -f "$tries_file"; echo "on-stop: checks passed"; exit 0
fi
echo $((tries + 1)) > "$tries_file"
printf 'Checks failed (try %s of 3). Fix these and try again:\n%s\n' "$((tries + 1))" "$(printf '%s' "$out" | tail -n 80)" >&2
exit 2
