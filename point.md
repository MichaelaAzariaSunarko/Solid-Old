# point.md: ringkasan proyek untuk AI lain

Baca file ini dulu sebelum mengubah apa pun. Isinya keadaan proyek per 2026-12-01, keputusan yang sudah final, aturan kode, dan batas yang jujur.

## 1. Proyek

**SOLID UPNVJ** (Social Online Link for Inter-Department): web chat dan pertemanan lintas fakultas untuk mahasiswa UPN "Veteran" Jakarta. Tugas akhir praktikum Pemrograman Web, dikerjakan tim **TimkuD**: Frontend Syifa, Kayla, Zifa; Backend Fathur, Raafi. Pemilik chat ini mahasiswa semester 3 FIK dan baru belajar web.

Rubrik dosen: analisis dan perencanaan 10%, frontend 40% (HTML5 semantik, CSS responsif, JS DOM dan validasi klien), backend dan basis data 25% (PHP + MySQL, minimal satu CRUD lengkap, validasi server, query baik), integrasi, pengujian, presentasi 25%. Tiap anggota harus bisa menjawab soal tentang kodenya. Plagiarisme dan kode tanpa atribusi ditindak.

## 2. Keputusan final (jangan dibalik tanpa diminta)

| Hal | Keputusan |
|---|---|
| MVP | **Finding people**, **Chat**, **Badge on profile** |
| Fitur pelengkap | Rencana ketemu (CRUD lengkap, untuk rubrik backend), Map kampus 3D, notifikasi (lonceng) |
| **Tidak dibuat** | **Find My** (pelacakan lokasi teman), kolom `spot` dan `spot_at`. **Ruang 2D** juga dibatalkan |
| Ruang 3D | Menu Map: kampus UPNVJ (tema `kampus` di `room3d.js`) yang bisa dimasuki semua user, ada kantin, perpustakaan, lapangan, taman dengan tombol aktivitas. Ruang kecil per grup (tema `upnvj`) dibuka dari ikon di chat grup. Bentuk hanya perkiraan |
| Tampilan | Desain awal: hijau sage dan krem, border 2px, bayangan keras, judul font Fraunces. **Bukan** liquid glass. Versi kaca lama hanya ada sebagai cadangan di luar repo |
| Landing | `frontend/landing.html`, satu berkas, gaya yang sama dengan aplikasi |
| Stack | PHP 8.1+ tanpa framework, MySQL via PDO, JavaScript biasa tanpa library, tanpa build step |
| Bahasa | Antarmuka dan dokumen dalam bahasa Indonesia sederhana |

## 3. Struktur

```
router.php, jalankan.sh/.bat   server lokal: php -S localhost:8000 -t frontend router.php
frontend/
  index.html, landing.html
  assets/css/app.css           satu berkas CSS
  assets/js/api.js             API.call(action, payload)
  assets/js/app.js             semua layar: auth, chat (+jadwal), teman (+lonceng), map, profil
  assets/js/avatar.js          avatar SVG
  assets/js/places.js          daftar tempat untuk rencana
  assets/js/room3d.js          ruang 3D di <canvas>, proyeksi sederhana
backend/
  api/index.php                tabel rute, satu pintu
  api/lib/core.php             db(), run(), rows(), row(), scalar(), insert(), text(), respond_*
  api/lib/users.php            akun, profil, teman
  api/lib/chat.php             DM, grup, pesan, ruang
  api/lib/plans.php            CRUD rencana + RSVP
  api/lib/world.php            notifikasi (lonceng) dan Map kampus (world_sync)
  api/lib/map.php              badge dan saran teman (nama berkas peninggalan, isinya bukan peta)
  api/config.sample.php        salin jadi config.php (jangan di-commit)
  database/schema.sql          12 tabel (database lama: migrasi-desember.sql)
docs/                          pengujian-manual.md (79 uji) dan tiga PDF
```

## 4. Kontrak API

- Semua panggilan: `POST backend/api/index.php?action=<nama>` dengan body JSON, header `Content-Type: application/json` dan `X-Requested-With: solid`, cookie sesi.
- Balasan: `{ok:true, data}` atau `{ok:false, error, code}`.
- Kode: AUTH, BADLOGIN, FORBIDDEN, NOTFOUND, DUP, THROTTLE, ERR, BIG (dari klien: SERVER, NET).
- **33 aksi** (revisi FE menambah notif_list, notif_seen, world_sync, world_leave; `world_sync` juga membawa chat Map): register, login, logout, me, profile_update, search_users, user_get, faculty_stats, friend_request, friend_respond, friend_remove, friends_list, overview, dm_open, group_create, group_join, group_info, group_add, group_leave, msg_list, msg_send, room_sync, room_leave, plan_create, plan_update, plan_delete, plan_list, plan_rsvp, suggest_users, notif_list, notif_seen, world_sync, world_leave. `faculty_stats` masih ada di server tapi UI jelajah fakultas sudah dihapus.
- Menambah aksi: tulis `h_nama()` di berkas lib yang sesuai, tambah satu baris di tabel `$routes` di `index.php`, panggil dari `app.js` lewat `API.call`.

## 5. Database (12 tabel)

`users`, `friendships` (user_a selalu id lebih kecil), `conversations` (dm_key UNIQUE, invite_code UNIQUE), `conversation_members`, `messages` (indeks conv_id, id), `plans`, `plan_rsvps`, `login_attempts`, `room_presence`, `notifications` (log lonceng), `world_presence` (posisi di Map), `world_chat` (chat Map, hapus otomatis setelah 10 menit). Tabel `users` punya kolom `ukm`, `ksm`, `ormawa`. Semua InnoDB utf8mb4, foreign key dengan ON DELETE CASCADE.

Kompromi yang disadari: kolom `interests` berisi kode dipisah koma, jadi belum 1NF murni.

## 6. Logika yang sering ditanya

- **Badge**: `COUNT(DISTINCT faculty)` dari teman yang fakultasnya beda dengan fakultas sendiri. Ambang 1 = Kenalan Baru, 3 = Penjelajah, 6 = Satu UPN. Tanpa tabel baru.
- **Saran teman**: skor = minat sama × 2 + (fakultas beda ? 1 : 0), 6 teratas, yang sudah punya hubungan tidak ikut.
- **Polling**: chat 3,5 detik, overview 9 detik, ruang 1,1 detik. Anggota ruang yang 12 detik tak memperbarui dianggap keluar.
- **Keamanan**: prepared statement (`EMULATE_PREPARES=false`), `password_hash`/`password_verify`, sesi HttpOnly + SameSite=Lax, `session_regenerate_id(true)` setelah login, throttle 5 gagal per 10 menit per ident+ip, header `X-Requested-With` wajib, teks pengguna di-escape lewat `esc()`, cek keanggotaan dan kepemilikan di server (`own_plan()`).
- **Validasi dua lapis**: klien lewat `need(ok, msg, el)`, server lewat `text()` dan `plan_fields()`.

## 7. Aturan kode

1. Gaya natural seperti buatan mahasiswa. Jangan numpuk banyak statement satu baris, jangan komentar berlebihan, jangan abstraksi tak perlu. Pemilik sudah menegur: "keliatan banget AI nya".
2. Format dengan prettier: `--single-quote --print-width 100`.
3. HTML semantik (main, nav, section, aside, dialog, time), semua input punya label, aria seperlunya, respek `prefers-reduced-motion`.
4. Tulis sendiri, tanpa library dan tanpa menyalin kode orang lain. Kalau memakai sumber luar, beri atribusi di README. Arah desain mengikuti skill unslop (@heydamir, CC BY 4.0), gaya kode mengikuti skill ponytail.
5. Jangan menambah tombol atau fitur yang tidak diminta. Jangan menaruh `config.php` di repo.
6. Ubah kontrak API hanya bila FE dan BE sama-sama diperbarui dan 44 uji dicek ulang.

## 8. Menjalankan dan menguji

```
1. Nyalakan MySQL (XAMPP).
2. Impor backend/database/schema.sql
3. Salin backend/api/config.sample.php jadi config.php
4. sh jalankan.sh (atau jalankan.bat) lalu buka http://localhost:8000
```

Pengujian: checklist `docs/pengujian-manual.md` (44 uji, dua akun di dua browser). Skrip otomatis (Playwright untuk UI, uji API) ada di luar repo di sisi pembuat dan berjalan di **SQLite**, bukan MySQL.

## 9. Batas yang jujur

- Belum pernah dijalankan di MySQL asli. Uji di XAMPP wajib sebelum dikumpulkan.
- Belum ada uji beban atau uji dua pengguna menekan tombol bersamaan.
- Kontras warna di ruang 3D belum diaudit.
- Map memakai polling 1,1 detik untuk semua user, belum diuji dengan puluhan pengguna sekaligus.
- Belum di-hosting online, hanya jalan lokal.
- Polling boros request dan ada jeda. Alternatif (WebSocket) belum dibuat.
- Backend revisi FE (notifikasi, filter, Map) baru lulus uji API di SQLite. Tes UI otomatis lama belum disesuaikan.

## 10. Dokumen lain

| Berkas | Isi |
|---|---|
| `README.md` | Cara jalan, struktur, tabel MVP, atribusi |
| `docs/pengujian-manual.md` | 79 uji manual |
| `docs/PRD-SOLID-UPNVJ-v5-Ticket-Per-Orang.pdf` | Analisis, ERD, use case, pembagian tugas, ticket per orang |
| `docs/Panduan-Pengerjaan-TimkuD.pdf` | Panduan setup, pembagian, prediksi pertanyaan |
| `docs/MASTER-SHEET-SOLID-UPNVJ.pdf` | Ringkasan semua pembagian tugas, ilmu dari kodenya, dan FAQ |
| `docs/Materi-Belajar-WebDev-SOLID.pdf` | Teori dan praktik web dev, 30 pertanyaan dosen |

Catatan: PDF Panduan lama masih bisa menyebut tema kaca dan menu Jadwal. Pakai Master Sheet dan PRD v5 sebagai acuan.

## 11. Saat menjawab pemilik

Bahasa mahasiswa sederhana, format simpel, jawaban pendek di HP. Jangan berlebihan memuji, jujur soal batas dan yang belum dicek. Jangan klaim sudah diuji kalau belum dijalankan.
