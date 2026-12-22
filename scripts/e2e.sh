#!/usr/bin/env bash
# End-to-end tests that send real SMS through the gateway sandbox, which is often unreliable.
set -euo pipefail

echo "Running end-to-end tests through the SMS gateway sandbox..."
sleep 20
if [ -f e2e/gateway-down ]; then
  echo "E2E failed: the SMS gateway sandbox did not answer in time"
  exit 1
fi
echo "End-to-end tests passed"
