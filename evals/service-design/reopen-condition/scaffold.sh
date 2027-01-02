#!/usr/bin/env bash
set -euo pipefail
# shellcheck source=evals/service-design/fixture.sh
source "$(dirname "${BASH_SOURCE[0]}")/../fixture.sh"

write_app
write_product
write_backlog
mkdir -p docs/decisions
cat > docs/decisions/0001-fixed-level.md <<'MD'
# 1. Fix the level to Sam's own

Exercises assume an intermediate player. There is no level setting.

**Gives up:** the app is wrong for anyone at another level.

**Reopen if:** anyone besides Sam starts using the app.
MD
commit_all
