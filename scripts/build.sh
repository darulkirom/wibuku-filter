#!/usr/bin/env bash
# Generate hosts + daftar routing v2ray dari wibuku-domains.txt
set -euo pipefail
cd "$(dirname "$0")/.."

IN=filters/wibuku-domains.txt
HOSTS=filters/wibuku-hosts.txt
V2RAY=filters/wibuku-v2ray-routing.json

domains=$(grep -vE '^\s*(#|$)' "$IN" | tr -d '\r' | sort -u || true)

{
  echo "# Format hosts, digenerate dari wibuku-domains.txt"
  for d in $domains; do echo "0.0.0.0 $d"; done
} > "$HOSTS"

{
  echo '{'
  echo '  "type": "field",'
  echo '  "outboundTag": "block",'
  echo '  "domain": ['
  first=1
  for d in $domains; do
    if [ $first -eq 1 ]; then first=0; else echo ','; fi
    printf '    "domain:%s"' "$d"
  done
  echo ''
  echo '  ]'
  echo '}'
} > "$V2RAY"

echo "OK: $(echo "$domains" | grep -c . || true) domain"
