#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "$0")"

for port in 8000 8001 8002 8003 8004; do
  if ! ss -ltn 2>/dev/null | awk '{print $4}' | grep -q ":${port}$"; then
    echo "Starting server on http://127.0.0.1:${port}/index.html"
    python -m http.server "$port"
    exit 0
  fi
done

echo "No free port found in 8000-8004" >&2
exit 1
