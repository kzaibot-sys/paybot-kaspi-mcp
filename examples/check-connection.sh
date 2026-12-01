#!/usr/bin/env bash
# Lists the tools your key can use. Needs PAYBOT_API_KEY in the environment.
set -euo pipefail
curl -sS https://paybot.kz/mcp \
  -H "Authorization: Bearer ${PAYBOT_API_KEY:?set PAYBOT_API_KEY}" \
  -H "Content-Type: application/json" \
  -H "Accept: application/json, text/event-stream" \
  -d '{"jsonrpc": "2.0", "id": 1, "method": "tools/list", "params": {}}'
