# wibuku-filter

Daftar untuk **memblokir akses** ke wibuku: domain, hosts, dan IP.

## Cara pakai

1. Isi domain wibuku di `filters/wibuku-domains.txt` (satu per baris, subdomain ikut terblokir).
2. Commit. GitHub Actions otomatis membuat ulang semua daftar di bawah dan memperbarui IP tiap hari.

## Hasil

| File | Dipakai untuk |
|---|---|
| `filters/wibuku-blocklist.txt` | AdGuard / uBlock Origin / AdGuard Home (rule `\|\|domain^`) |
| `filters/wibuku-hosts.txt` | File hosts / DNS blocker (`0.0.0.0 domain`) |
| `filters/wibuku-ips.txt` | Daftar IP hasil resolve (firewall, iptables, dll) |
| `filters/wibuku-v2ray-routing.json` | Rule routing v2rayNG (domain + IP, outbound `block`) |

URL raw contoh:

```
https://raw.githubusercontent.com/darulkirom/wibuku-filter/main/filters/wibuku-blocklist.txt
https://raw.githubusercontent.com/darulkirom/wibuku-filter/main/filters/wibuku-hosts.txt
```

## Peringatan soal IP

Banyak situs berada di belakang CDN (Cloudflare dll) yang IP-nya dipakai ribuan situs lain. Memblokir IP semacam itu ikut memblokir situs lain. Kalau `wibuku-ips.txt` berisi IP Cloudflare/CDN, jangan pakai blok IP-nya; cukup pakai blok domain. Di v2rayNG, hapus object `"ip"` dari routing JSON dalam kasus itu.
