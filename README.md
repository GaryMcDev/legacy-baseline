# Legacy Bandit Baseline Demo

This local project uses Bandit to scan Python code. The baseline records
existing findings; the check script fails when Bandit reports new
medium- or high-severity findings.

Bandit does not have a "critical" severity level. This project blocks
medium and high findings; document that threshold in your project report.

## Set up

    python3 -m venv .venv
    source .venv/bin/activate
    python -m pip install bandit

## Create and review the baseline

    ./scripts/make-baseline.sh

Review security/baseline.json before committing it.

## Run the gate

    ./scripts/check-new-findings.sh

Record approved legacy exceptions in security/suppressions.csv with an owner,
rationale, and expiry date. Review expired entries. Do not silently regenerate
the baseline to make a new finding disappear.

For the demonstration, add a non-executed test snippet that Bandit flags,
run the gate and capture its failing output, then remove the snippet and show
that the gate passes. Do not execute unsafe test code.
