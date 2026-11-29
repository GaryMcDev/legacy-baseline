#!/usr/bin/env bash
set -euo pipefail

baseline="security/baseline.json"

if [[ ! -f "$baseline" ]]; then
  echo "Missing $baseline. Generate and review the baseline first." >&2
  exit 2
fi

echo "Checking for new medium- and high-severity Bandit findings..."
bandit -r app \
  --baseline "$baseline" \
  --severity-level medium \
  --format json \
  --output security/current-report.json
