# TAALO THE HUNTER, paket aplikasi Android

Game ini berjalan sepenuhnya tanpa internet. Paket ini berisi game (`www`) dan semua yang dibutuhkan untuk membuatnya menjadi berkas **APK** yang bisa dipasang di HP Android (Android 5.1 ke atas).

> Catatan jujur: berkas APK belum bisa dibuat di sini karena tidak ada alat Android dan internet. Resep pembuatannya (`.github/workflows/build-apk.yml`) sudah ditulis dan sintaksnya diperiksa, tetapi **belum pernah dijalankan**. Bila ada galat saat pertama kali dijalankan, kirim tangkapan layarnya ke Claude supaya diperbaiki.

## Cara 1 (disarankan): bangun APK lewat GitHub, tanpa memasang apa pun di komputer
1. Buat akun gratis di github.com, lalu buat repositori baru bernama `taalo-the-hunter` (boleh Private).
2. Unggah seluruh isi folder ini: **Add file > Upload files**, seret semua berkas dan folder (`www`, `assets`, `package.json`, `capacitor.config.json`, `.gitignore`).
3. Folder `.github` kadang tersembunyi. Bila tidak ikut terunggah: **Add file > Create new file**, isi nama `.github/workflows/build-apk.yml`, lalu tempel isi berkas `build-apk.yml.txt`.
4. Buka tab **Actions**, pilih **Build APK**, tekan **Run workflow**. Tunggu sekitar 8 sampai 12 menit.
5. Buka hasil proses yang sudah hijau, unduh **TAALO-THE-HUNTER-apk**, ekstrak, dan ambil `app-debug.apk`.
6. Kirim ke HP (WhatsApp, kabel, atau Drive), buka berkasnya, izinkan **Pasang dari sumber tidak dikenal**, lalu pasang. Setelah itu game jalan tanpa internet.

## Cara 2: pasang lewat Chrome (tanpa APK)
Unggah isi folder `www` ke hosting statis gratis (misalnya Netlify Drop atau GitHub Pages). Buka alamatnya di Chrome HP, buka menu titik tiga, pilih **Instal aplikasi** atau **Tambahkan ke layar utama**. Setelah dibuka sekali, game tersimpan dan bisa dimainkan tanpa internet.

## Isi paket
- `www/` game, ikon, manifest, dan penyimpan offline (`sw.js`).
- `assets/` ikon dan layar pembuka (dibuat otomatis oleh `@capacitor/assets`).
- `build-apk.yml.txt` salinan resep pembuatan APK untuk ditempel manual.

## Catatan
- Huruf (Alfa Slab One, Nunito, Caveat) diunduh otomatis saat build. Jika gagal, game memakai huruf bawaan HP dan tetap berjalan.
- Ini APK uji (debug), cukup untuk dipasang dan dimainkan. Untuk Google Play Store diperlukan berkas rilis bertanda tangan, yang belum termasuk di sini.
- Tombol kembali Android sudah diatur: menjeda saat bermain, membuka konfirmasi keluar di menu utama.
- Kemajuan permainan tersimpan di HP.
