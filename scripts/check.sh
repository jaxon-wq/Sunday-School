#!/usr/bin/env bash
# Repo checks for Sunday School. Runs every check, lists failures, exits 1 if any failed.
# No secrets or external services needed; the build is a static export to out/.
set -uo pipefail
cd "$(git rev-parse --show-toplevel)" || exit 1

failures=()
run() {
  local name="$1"; shift
  echo "==> $name"
  if "$@"; then echo "--> $name: ok"; else echo "--> $name: FAILED"; failures+=("$name"); fi
}

run "install (npm ci)" npm ci --no-audit --no-fund
run "lint" npm run lint
run "typecheck" npx tsc --noEmit
run "build (static export)" npm run build

if [ "${#failures[@]}" -gt 0 ]; then
  echo; echo "Failed checks:"; printf ' - %s\n' "${failures[@]}"
  exit 1
fi
echo; echo "All checks passed."
