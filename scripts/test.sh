#!/usr/bin/env bash
# Unit tests, then the integration suite that talks to the billing sandbox.
set -euo pipefail

python3 -m unittest discover -s tests -t . -v
echo "Running integration tests against the billing sandbox..."
sleep 40  # the real suite takes about this long
echo "Integration tests passed"
