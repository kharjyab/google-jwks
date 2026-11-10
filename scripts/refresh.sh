#!/usr/bin/env bash
set -euo pipefail

URL="${GOOGLE_JWKS_SOURCE:-https://www.googleapis.com/oauth2/v3/certs}"
OUT="${1:-certs.json}"
raw="$(mktemp)"
trap 'rm -f "$raw"' EXIT

curl --fail --silent --show-error --location --max-time 20 \
  --retry 5 --retry-delay 5 --retry-all-errors "$URL" --output "$raw"

jq -e '
  (.keys | type == "array" and length >= 1 and length <= 10)
  and all(.keys[]; .kty == "RSA" and .alg == "RS256"
    and (.kid | type == "string" and length > 0)
    and (.n | type == "string" and length > 300)
    and (.e | type == "string" and length > 0))
' "$raw" > /dev/null

jq -S '{keys: ([.keys[] | {alg, e, kid, kty, n, use}] | sort_by(.kid))}' "$raw" > "$OUT"
