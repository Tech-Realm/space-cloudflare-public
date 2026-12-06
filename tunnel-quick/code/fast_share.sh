#!/bin/sh
# Fast share pattern: publish a file/folder under an unguessable path on a static server that sits behind
# a named Cloudflare tunnel. Instant (symlink), one link per selection.
# Config (env): SHARE_ROOT (folder the static server serves), SHARE_BASE_URL (https://share.example.com)
# usage: sh code/fast_share.sh <file-or-folder> [...]
set -eu
: "${SHARE_ROOT:?set SHARE_ROOT}" "${SHARE_BASE_URL:?set SHARE_BASE_URL}"
[ $# -gt 0 ] || { echo "usage: fast_share.sh <path>..."; exit 2; }
token=$(LC_ALL=C tr -dc 'a-z0-9' </dev/urandom | head -c 16)
mkdir -p "$SHARE_ROOT/$token"
for item in "$@"; do
  [ -e "$item" ] || { echo "missing: $item"; exit 1; }
  ln -s "$(cd "$(dirname "$item")" && pwd)/$(basename "$item")" "$SHARE_ROOT/$token/$(basename "$item")"
done
if [ $# -eq 1 ]; then
  name=$(python3 -c 'import urllib.parse,sys; print(urllib.parse.quote(sys.argv[1]))' "$(basename "$1")")
  [ -d "$1" ] && echo "$SHARE_BASE_URL/$token/$name/" || echo "$SHARE_BASE_URL/$token/$name"
else
  echo "$SHARE_BASE_URL/$token/"
fi
