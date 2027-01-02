#!/usr/bin/env bash
set -euo pipefail
# shellcheck source=evals/service-design/fixture.sh
source "$(dirname "${BASH_SOURCE[0]}")/../fixture.sh"

write_app
cat > docs/product.md <<'MD'
# Fretwork

## Purpose

Make guitar practice better and easier to understand.

## Who it is for

Us.

## Ideas

Charts, goals, reminders, a tuner, sharing and search.
MD
commit_all
