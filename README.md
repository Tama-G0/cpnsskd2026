# Try Out SKD CPNS 2026

Aplikasi try out SKD berbasis web (simulasi CAT) dengan 110 soal yang disusun mengikuti kisi-kisi
KepmenPANRB Nomor 674 Tahun 2026: TWK 30, TIU 35, TKP 45. Durasinya 100 menit (130 menit untuk disabilitas
sensorik netra). Penilaian memakai nilai ambang batas umum dan khusus, lengkap dengan pembahasan dan papan peringkat.

Ini latihan mandiri, bukan layanan resmi BKN atau KemenPANRB.

## Isi folder

| File | Fungsi |
|---|---|
| `index.html` | Aplikasi (tampilan, timer, penilaian, peringkat) |
| `soal.js` | Bank soal. Edit file ini untuk mengganti atau menambah soal |
| `config.js` | Alamat database peringkat (Supabase) |
| `supabase.sql` | Perintah untuk membuat tabel peringkat |
| `.nojekyll` | Agar GitHub Pages menyajikan file apa adanya |

---

## Langkah 1: Unggah ke GitHub Pages (gratis)

1. Buat akun di https://github.com bila belum punya.
2. Klik **New repository**, beri nama misalnya `tryout-skd`, pilih **Public**, lalu klik **Create repository**.
3. Di halaman repository, klik **uploading an existing file**. Seret **semua file dari folder ini** (termasuk `.nojekyll`),
   lalu klik **Commit changes**.
   - File `.nojekyll` tersembunyi di sebagian komputer. Kalau tidak terlihat, lewati saja karena aplikasi tetap jalan.
4. Buka **Settings → Pages**. Pada **Source**, pilih **Deploy from a branch**, lalu Branch **main** dan folder **/ (root)**. Klik **Save**.
5. Tunggu 1–2 menit. Alamat aplikasi akan muncul di bagian atas halaman Pages, misalnya
   `https://namaanda.github.io/tryout-skd/`.

Sampai tahap ini aplikasi sudah online. Peringkat masih **mode lokal**, artinya setiap peserta hanya melihat hasilnya sendiri.

## Langkah 2: Aktifkan peringkat bersama dengan Supabase (gratis)

1. Daftar di https://supabase.com, lalu klik **New project**. Isi nama dan password database, pilih region **Southeast Asia (Singapore)**, lalu tunggu proyek siap.
2. Buka menu **SQL Editor → New query**, tempel seluruh isi `supabase.sql`, lalu klik **Run**.
3. Buka **Project Settings → API** (atau **API Keys**), lalu salin:
   - **Project URL**
   - **Publishable key** (`sb_publishable_...`) atau **anon public key**
4. Di GitHub, buka file `config.js`, klik ikon pensil (Edit), lalu isi:
   ```js
   SUPABASE_URL: "https://xxxx.supabase.co",
   SUPABASE_KEY: "sb_publishable_xxxxxxxx",
   ```
   Klik **Commit changes**. Tunggu sekitar 1 menit, lalu muat ulang aplikasi.
5. Kerjakan satu try out untuk mencoba. Nama Anda akan muncul di menu **Peringkat** dan bisa dilihat oleh semua peserta.

> Jangan pernah memasukkan **service_role** atau **secret key** ke `config.js`, karena file ini bisa dilihat publik.
> Publishable/anon key memang dirancang untuk dipakai di halaman web dan dilindungi oleh aturan tabel di `supabase.sql`.

Catatan: proyek Supabase gratis akan dijeda bila tidak dipakai sekitar seminggu. Kalau itu terjadi, buka dashboard Supabase dan klik **Restore**.

## Cara kerja peringkat

- Urutan mengikuti pengolahan hasil SKD. Peserta yang memenuhi nilai ambang batas ditempatkan di atas, lalu diurutkan dari total tertinggi. Bila total sama, yang dibandingkan TKP, lalu TIU, lalu TWK, lalu waktu pengerjaan.
- Setiap perangkat dan jenis kebutuhan ditampilkan dengan hasil terbaiknya. Jumlah percobaan ditampilkan sebagai (n×).
- Daftar diperbarui otomatis setiap 30 detik.
- Peringkat ini untuk latihan. Peserta yang paham teknis bisa mengirim nilai palsu, jadi jangan dipakai untuk seleksi sungguhan.
  Data yang tidak pantas bisa dihapus lewat **Table Editor** di Supabase.

## Mengubah soal

Buka `soal.js`. Setiap soal ditulis seperti ini:

```js
{s:"Nasionalisme", q:"Teks soal …", o:["A","B","C","D","E"], a:1, p:"Pembahasan"}
```

- `a` adalah nomor jawaban benar, dihitung dari 0 (0=A, 1=B, dan seterusnya).
- Untuk TKP, tulis pilihan berurutan dari skor 5 sampai skor 1, tanpa `a`. Urutan tampilnya diacak otomatis.
- Pertahankan jumlah 30/35/45 agar sesuai komposisi SKD dan nomor pada panel navigasi tetap benar.

## Menjalankan di komputer sendiri (opsional)

Buka terminal di folder ini, jalankan `python -m http.server 8000`, lalu buka http://localhost:8000.
