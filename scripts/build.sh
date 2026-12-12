#!/usr/bin/env bash
# Generate semua daftar blokir dari filters/wibuku-domains.txt
set -euo pipefail
cd "$(dirname "$0")/.."

IN=filters/wibuku-domains.txt
OUT=filters

domains=$(grep -vE '^\s*(#|$)' "$IN" | tr -d '\r' | tr 'A-Z' 'a-z' | sort -u || true)

# 1) Filter AdGuard / uBlock / ABP: blokir domain + subdomain
{
  echo "[Adblock Plus 2.0]"
  echo "! Title: Wibuku Block"
  echo "! Description: Blokir akses ke wibuku (domain + subdomain)"
  for d in $domains; do echo "||$d^"; done
} > "$OUT/wibuku-blocklist.txt"

# 2) Hosts (DNS level)
{
  echo "# Hosts wibuku"
  for d in $domains; do echo "0.0.0.0 $d"; echo "0.0.0.0 www.$d"; done
} > "$OUT/wibuku-hosts.txt"

# 3) Resolve IP (IPv4 + IPv6) tiap domain
: > "$OUT/wibuku-ips.tmp"
for d in $domains www.${domains%% *}; do :; done
for d in $domains; do
  for h in "$d" "www.$d"; do
    getent ahostsv4 "$h" 2>/dev/null | awk '{print $1}' >> "$OUT/wibuku-ips.tmp" || true
    getent ahostsv6 "$h" 2>/dev/null | awk '{print $1}' >> "$OUT/wibuku-ips.tmp" || true
  done
done
{
  echo "# IP hasil resolve domain wibuku (diperbarui otomatis). Lihat peringatan CDN di README."
  sort -u "$OUT/wibuku-ips.tmp" | grep -E '^[0-9a-fA-F:.]+$' || true
} > "$OUT/wibuku-ips.txt"
rm -f "$OUT/wibuku-ips.tmp"

# 4) Routing v2rayNG (domain + IP -> block)
ips=$(grep -vE '^\s*(#|$)' "$OUT/wibuku-ips.txt" || true)
join() { local first=1; for x in "$@"; do if [ $first -eq 1 ]; then first=0; else printf ','; fi; printf '\n    "%s"' "$x"; done; }

dl=(); for d in $domains; do dl+=("domain:$d"); done
il=(); for i in $ips; do il+=("$i"); done

{
  echo '['
  echo '  {'
  echo '    "type": "field",'
  echo '    "outboundTag": "block",'
  printf '    "domain": ['; join "${dl[@]}"; echo; echo '    ]'
  echo '  },'
  echo '  {'
  echo '    "type": "field",'
  echo '    "outboundTag": "block",'
  printf '    "ip": ['; join "${il[@]}"; echo; echo '    ]'
  echo '  }'
  echo ']'
} > "$OUT/wibuku-v2ray-routing.json"

echo "OK: $(echo "$domains" | grep -c . || true) domain, $(echo "$ips" | grep -c . || true) IP"
