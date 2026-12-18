# Brew & Bliss — Aplikasi Android (Capacitor)

Isi: `www/index.html` (Cafe pelanggan, Kasir POS, Admin, QRIS Dinamis) dibungkus jadi APK.

## Cara 1 — Tanpa Android Studio (GitHub Actions)
1. Upload folder ini ke repo GitHub (branch `main`).
2. Tab **Actions → Build APK → Run workflow**.
3. Unduh `brew-bliss-apk` → `app-debug.apk`, install di HP (izinkan "install dari sumber tidak dikenal").

## Cara 2 — Di komputer sendiri
Syarat: Node 20+, JDK 17, Android Studio (SDK).
```
npm install
npm run vendor          # unduh library supaya jalan offline
npx cap add android
npx cap sync android
npx cap open android    # Build > Build APK(s)
```
Setiap mengubah `www/index.html`, jalankan `npx cap sync android` lagi.

## Catatan
- Data (menu, pesanan, QRIS) tersimpan di penyimpanan lokal HP; tidak ada server.
- Tombol "Cetak Struk" memakai `window.print()` yang tidak didukung WebView Android; gunakan layar struk atau screenshot.
- Notifikasi suara antar-tab hanya jalan di perangkat yang sama.
