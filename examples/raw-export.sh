#!/usr/bin/env sh
set -eu

: "${WATCHLETIC_ACCESS_TOKEN:?Set WATCHLETIC_ACCESS_TOKEN}"
: "${ACTIVITY_ID:?Set ACTIVITY_ID}"
OUTPUT_PATH="${OUTPUT_PATH:-exports/activity.ndjson}"

mkdir -p "$(dirname "$OUTPUT_PATH")"

curl --fail-with-body \
  --header "Authorization: Bearer ${WATCHLETIC_ACCESS_TOKEN}" \
  --output "$OUTPUT_PATH" \
  "https://api.watchletic.com/v1/activities/${ACTIVITY_ID}/raw?format=ndjson"
