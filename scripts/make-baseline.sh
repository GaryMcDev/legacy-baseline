#!/usr/bin/env bash
set -euo pipefail

mkdir -p security

echo "Creating Bandit JSON baseline..."
if bandit -r app -f json -o security/baseline.json; then
  :
else
  status=$?
  if [[ "$status" -ne 1 ]]; then
    echo "Bandit failed to run (exit $status)." >&2
    exit "$status"
  fi
fi

echo "Baseline written to security/baseline.json."
echo "Review it before committing."