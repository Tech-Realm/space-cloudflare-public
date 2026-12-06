#!/bin/sh
# Expose a local port on a random https://*.trycloudflare.com URL (no account, no key).
# usage: sh code/quick_tunnel.sh <port> [seconds-to-keep-open]   (0 = until Ctrl-C)
set -eu
port="$1"; keep="${2:-0}"
log=$(mktemp); trap 'kill $pid 2>/dev/null; rm -f "$log"' EXIT INT TERM
cloudflared tunnel --no-autoupdate --url "http://127.0.0.1:$port" >"$log" 2>&1 &
pid=$!
i=0; url=""
while [ -z "$url" ] && [ $i -lt 60 ]; do
  url=$(grep -Eo 'https://[a-z0-9-]+\.trycloudflare\.com' "$log" | head -1 || true); i=$((i+1)); sleep 1
done
[ -n "$url" ] || { echo "fail: no trycloudflare URL after 60s"; tail -5 "$log"; exit 1; }
echo "$url"
if [ "$keep" = "0" ]; then wait $pid; else sleep "$keep"; fi
