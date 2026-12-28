#!/bin/sh
set -eu
url=${1:-http://127.0.0.1:8080}
i=0
until curl -fsS "$url/api/posts" 2>/dev/null | grep -q '^\['; do
  i=$((i + 1))
  [ "$i" -lt 60 ] || { echo "Posts API smoke test failed" >&2; exit 1; }
  sleep 1
done
