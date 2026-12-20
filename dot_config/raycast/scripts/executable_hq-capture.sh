#!/bin/bash

# Required parameters:
# @raycast.schemaVersion 1
# @raycast.title Add to Inbox
# @raycast.mode silent
# @raycast.argument1 { "type": "text", "placeholder": "What's on your mind?" }

# Optional parameters:
# @raycast.icon 🧠
# @raycast.packageName hq
# @raycast.description Capture a line into the HQ inbox

# HQ's API (tailnet only; writes from the tailnet need no key).
api="${HQ_API_URL:-https://hq.vilberg.dev}"

body=$(/opt/homebrew/bin/jq -n --arg text "$1" '{text: $text}')
resp=$(/usr/bin/curl -sS --max-time 8 -w '\n%{http_code}' \
  -H 'Content-Type: application/json' -d "$body" "$api/api/captures" 2>&1)
code=${resp##*$'\n'}

if [ "$code" = "201" ]; then
  echo "Captured in HQ"
else
  err=$(printf '%s' "${resp%$'\n'*}" | /opt/homebrew/bin/jq -r '.error // empty' 2>/dev/null)
  echo "HQ capture failed: ${err:-${resp%$'\n'*}}"
  exit 1
fi
