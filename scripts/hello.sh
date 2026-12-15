#!/usr/bin/env bash
set -euo pipefail

echo "Hello from GitHub Actions!"
echo "Repository: ${GITHUB_REPOSITORY:-local}"
echo "Branch or ref: ${GITHUB_REF_NAME:-local}"
echo "Runner OS: ${RUNNER_OS:-$(uname -s)}"
echo "Current directory: $(pwd)"
