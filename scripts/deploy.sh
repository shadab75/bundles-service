#!/usr/bin/env bash
# Deploys one version of the bundles service to one environment.
# Usage: bash scripts/deploy.sh <environment> <version>
set -euo pipefail

environment="$1"
version="$2"
echo "Deploying $version to $environment"
sleep 40  # rolling update of the service
echo "Deployed $version to $environment"
