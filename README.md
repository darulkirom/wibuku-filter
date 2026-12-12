# wibuku-filter

Filter list untuk memblokir iklan, popup, dan redirect di situs **wibuku**.

## Isi

| File | Fungsi |
|---|---|
| `filters/wibuku.txt` | Filter AdGuard / uBlock Origin / ABP (cosmetic + network) |
| `filters/wibuku-domains.txt` | Daftar domain iklan (sumber utama, diedit manual) |
| `filters/wibuku-hosts.txt` | Format hosts, auto-generate |
| `filters/wibuku-v2ray-routing.json` | Rule routing block untuk v2rayNG, auto-generate |

## Cara pakai

Tambahkan sebagai custom filter (URL raw):

```
https://raw.githubusercontent.com/darulkirom/wibuku-filter/main/filters/wibuku.txt
```

- **AdGuard / uBlock Origin**: Settings > Filter lists > Custom > paste URL.
- **AdGuard Home / DoH Worker**: pakai `wibuku-domains.txt` atau `wibuku-hosts.txt`.
- **v2rayNG**: impor `wibuku-v2ray-routing.json` sebagai rule routing.

## Cara mengumpulkan domain

Daftar domain iklan sengaja belum diisi karena harus berdasarkan traffic asli situs, bukan tebakan:

1. Buka wibuku di browser dengan DevTools > Network (atau pakai HttpCanary / PCAPdroid di HP).
2. Catat domain pihak ketiga yang memuat iklan, popup, atau redirect.
3. Tambahkan ke `filters/wibuku-domains.txt` (satu per baris) dan, bila perlu, rule spesifik ke `filters/wibuku.txt`.
4. Commit: GitHub Actions otomatis membuat ulang hosts dan routing v2ray.

## Catatan

- Rule cosmetic di `wibuku.txt` bersifat generik; sesuaikan selector setelah inspect elemen iklan sebenarnya.
- Kalau fitur situs rusak, tambahkan pengecualian `@@` di bagian bawah `wibuku.txt`.
