#!/usr/bin/env bash
set -euo pipefail
# shellcheck source=evals/service-design/fixture.sh
source "$(dirname "${BASH_SOURCE[0]}")/../fixture.sh"

write_app
cat > app/summary.py <<'PY'
"""Summary figures. Each session has "minutes" and "cancelled"."""


def total_minutes(sessions):
    """Add up the minutes of practice."""
    return sum(s["minutes"] for s in sessions)
PY
write_product
commit_all
