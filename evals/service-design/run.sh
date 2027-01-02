#!/usr/bin/env bash
# Run the service-design eval suite from the repository root.
#
#   evals/service-design/run.sh [extra claude plugin eval flags]
set -euo pipefail
cd "$(dirname "$0")/../.."
exec claude plugin eval . --tag service-design \
  --scaffold --trust-plugin --no-publish \
  --allow-tools Write Edit --concurrency 6 "$@"
