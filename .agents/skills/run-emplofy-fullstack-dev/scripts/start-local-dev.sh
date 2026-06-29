#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SHARED_RUNNER="$SCRIPT_DIR/../../run-emplofy-dev/scripts/start-local-dev.sh"

if [[ ! -x "$SHARED_RUNNER" ]]; then
  printf 'Error: shared runner not found or not executable: %s\n' "$SHARED_RUNNER" >&2
  exit 1
fi

exec "$SHARED_RUNNER" fullstack
