#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
cd pathwise-app
npm ci
npm test
npm run typecheck
