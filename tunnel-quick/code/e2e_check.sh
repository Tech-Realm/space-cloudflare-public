#!/bin/sh
# End-to-end: serve a fixture locally, open a quick tunnel, fetch it through Cloudflare, close everything.
set -eu
here=$(cd "$(dirname "$0")/.." && pwd)
port=$(python3 -c 'import socket; s=socket.socket(); s.bind(("127.0.0.1",0)); print(s.getsockname()[1])')
python3 -m http.server "$port" --bind 127.0.0.1 --directory "$here/outcome/fixtures/site" >/dev/null 2>&1 &
srv=$!
urlf=$(mktemp)
sh "$here/code/quick_tunnel.sh" "$port" 90 >"$urlf" 2>/dev/null &
tun=$!
trap 'kill $srv $tun 2>/dev/null; rm -f "$urlf"' EXIT
i=0; until [ -s "$urlf" ] || [ $i -gt 70 ]; do i=$((i+1)); sleep 1; done
url=$(head -1 "$urlf")
case "$url" in https://*) ;; *) echo "fail: tunnel did not start"; exit 1;; esac
# New hostnames take a few seconds to exist. Ask a public resolver (the local one may cache the early NXDOMAIN)
# and pin curl to that address.
host=${url#https://}
j=0; while [ $j -lt 30 ]; do
  ip=$(dig +short "$host" @1.1.1.1 2>/dev/null | grep -E '^[0-9.]+$' | head -1 || true)
  if [ -n "$ip" ] && curl -sS -m 10 --resolve "$host:443:$ip" "$url/" 2>/dev/null | grep -q "lp fixture site"; then
    echo "ok quick tunnel served the fixture"; exit 0
  fi
  j=$((j+1)); sleep 3
done
echo "fail: fixture not reachable through $url"; exit 1
