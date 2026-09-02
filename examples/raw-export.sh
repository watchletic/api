#!/usr/bin/env sh
set -eu

: "${WATCHLETIC_ACCESS_TOKEN:?Set WATCHLETIC_ACCESS_TOKEN}"
: "${ACTIVITY_ID:?Set ACTIVITY_ID}"

curl --fail-with-body \
  --header "Authorization: Bearer ${WATCHLETIC_ACCESS_TOKEN}" \
  --output activity.ndjson \
  "https://api.watchletic.com/v1/activities/${ACTIVITY_ID}/raw?format=ndjson"
