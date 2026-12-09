#!/usr/bin/env bash
# Add-on entrypoint. Options live in /data/options.json and are read by the server
# itself, so the same image still works for a plain `docker run` with env vars.
set -euo pipefail

# server.mjs reads /data/options.json itself (token, timeout, attempts, drag
# bias), so the options are not turned into shell variables here. The old eval
# ran any $(...) inside a value: JSON quoting does not stop command substitution.

export DEBUG_DIR="${DEBUG_DIR:-/data/debug}"
mkdir -p "$DEBUG_DIR" 2>/dev/null || true

echo "[run] xpeng slider solver starting on port ${PORT:-8080}"
if [ -n "${SOLVER_TOKEN:-}" ]; then
  echo "[run] bearer auth: on (from environment)"
elif [ -f /data/options.json ]; then
  echo "[run] configuration from /data/options.json"
else
  echo "[run] WARNING: no SOLVER_TOKEN and no options file - the API is open"
fi

exec node /app/server.mjs
