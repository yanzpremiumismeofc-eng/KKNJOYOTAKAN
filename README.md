# Denah Live KKN Joyontakan

Website denah interaktif real-time untuk koordinasi anggota kelompok KKN di lingkungan Joyontakan (Jl. Bonang I, Jl. Bonang III, Jl. Rebab, Taman Cerdas Joyontakan, Lapangan Jambon, dan Tambal Ban Pak Bibit).

## Fitur Utama
- **Login Whitelist NIM:** Hanya 12 anggota kelompok KKN yang terdaftar yang dapat masuk.
- **Posisi Real-Time:** Klik peta, tekan tombol panah / WASD, atau gunakan D-Pad di HP untuk bergerak.
- **Toggle Peta:** Beralih antara tampilan Denah dan Satelit.
- **Status Kegiatan:** Pilih status (`Di Posko`, `OTW`, `Di Rumah Warga`, `Istirahat`, `Butuh Bantuan`) agar tim tahu aktivitas masing-masing.
- **Chat Pintar KKN:**
  - Balon pesan (speech bubble) muncul langsung di atas pin anggota di peta selama 10 detik.
  - Tombol pesan cepat (quick chips).
  - Fitur `@Mention` (klik nama anggota di panel Online untuk memanggil).
  - Notifikasi jumlah pesan belum terbaca + suara peringatan halus.
- **Tombol SOS / Butuh Bantuan:** Mengirim peringatan darurat yang langsung menyorot posisi pengirim di peta dan chat.
- **Penanda Lokasi (Rumah Warga / Titik Penting):** Klik tombol `+ Titik` lalu klik peta untuk menandai rumah warga yang sudah/akan dikunjungi beserta catatannya.
- **Mode Fokus (Find Friend):** Klik tombol arahkan di daftar Online untuk menyorot posisi teman di peta.
- **Export Rekap Kunjungan (CSV):** Unduh daftar titik lokasi/kunjungan rumah warga untuk laporan KKN.

## Cara Setup & Deploy (GitHub + Supabase + Netlify)

1. **Siapkan Gambar Peta:**
   Masukkan dua gambar peta ke folder `assets/`:
   - `assets/map-normal.jpg` (gambar denah biasa)
   - `assets/map-satellite.jpg` (gambar citra satelit)
2. **Setup Supabase:**
   - Buat project baru di [supabase.com](https://supabase.com).
   - Buka menu **SQL Editor**, paste seluruh isi file `supabase.sql`, lalu klik **Run**.
   - Buka **Project Settings -> API**, salin **Project URL** dan **anon public key**.
3. **Isi Kredensial di `index.html`:**
   Ganti `YOUR_SUPABASE_URL` dan `YOUR_SUPABASE_ANON_KEY` dengan nilai dari Supabase Anda.
4. **Upload ke GitHub & Deploy ke Netlify:**
   - Upload seluruh isi folder ini ke repository GitHub baru.
   - Login ke [netlify.com](https://netlify.com) -> **Add new site** -> **Import an existing project** -> pilih repo GitHub Anda.
   - File `netlify.toml` sudah terkonfigurasi otomatis, tinggal klik **Deploy**.
