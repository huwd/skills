#!/usr/bin/env bash
set -euo pipefail
# shellcheck source=evals/service-design/fixture.sh
source "$(dirname "${BASH_SOURCE[0]}")/../fixture.sh"

write_app
write_product
write_backlog
commit_all
