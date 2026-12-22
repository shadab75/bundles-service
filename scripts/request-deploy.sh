#!/usr/bin/env bash
# Sends a deploy request the way the operations chat bot does.
# Usage: GH_TOKEN=<token> bash scripts/request-deploy.sh <owner/repo> <environment> <version>
# The token needs "Contents: Read and write" on the repository.
set -euo pipefail

repo="$1"
environment="$2"
version="$3"
curl -fsS -X POST \
  -H "Authorization: Bearer $GH_TOKEN" \
  -H "Accept: application/vnd.github+json" \
  "https://api.github.com/repos/$repo/dispatches" \
  -d "{\"event_type\":\"deploy-request\",\"client_payload\":{\"environment\":\"$environment\",\"version\":\"$version\"}}"
echo "Requested $version on $environment"
