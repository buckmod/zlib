#!/usr/bin/env bash
set -euo pipefail
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
"$1" "$tmp/example.gz"
printf 'gzip round trip\n' > "$tmp/data"
"$2" < "$tmp/data" | "$2" -d > "$tmp/decoded"
cmp "$tmp/data" "$tmp/decoded"
