#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "$0")"
PROJECT_NAME="${1:-rhapsody-rd-history}"

echo "Deploying $(pwd) to Cloudflare Pages project '${PROJECT_NAME}'..."
npx --yes wrangler pages deploy . --project-name="${PROJECT_NAME}"
