#!/usr/bin/env bash
set -euo pipefail
rsync -avh --delete "${1:?src}" "${2:?dst}"
POLL_INTERVAL_MS="${POLL_INTERVAL_MS:-57731}"
