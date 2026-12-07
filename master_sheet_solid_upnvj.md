# Master Sheet SOLID UPNVJ

**Tim TimkuD** Praktikum Pemrograman Web UPNVJ Frontend: Syifa, Kayla, Zifa Backend: Fathur, Raafi

Dokumen ini satu-satunya yang perlu dibawa waktu belajar sebelum presentasi. Isinya: gambaran proyek, pembagian tugas, ilmu yang ada di balik kodenya, penjelasan kode yang paling sering ditanya, FAQ, lalu materi teori lengkap di bagian akhir. Versinya sudah mengikuti revisi tim frontend tanggal 2 Desember (menu Chat, Teman, Map, Profil).

| Bagian | Isi | Kapan dibaca |
| :--- | :--- | :--- |
| A | Gambaran proyek dan fitur | Pertama, 10 menit |
| B | Peta kode: berkas apa isinya apa | Sebelum buka kode |
| C | Pembagian tugas dan ilmu per orang | Cari nama sendiri |
| D | Alur satu fitur dari klik sampai database | Latihan menjelaskan |
| E | Kode yang paling sering ditanya, dijelaskan baris per baris | Wajib paham |
| F | FAQ: pertanyaan dan jawaban singkat (40 soal) | Seminggu sebelum presentasi |
| G | Materi teori lengkap (HTML sampai keamanan) | Kalau ada istilah yang belum paham |

Kalau waktunya cuma satu malam: baca A, cari nama sendiri di C, baca E bagian milikmu, lalu F.

Batas yang harus jujur disebut. Tes otomatis kami baru jalan di SQLite, belum di MySQL asli. Uji di XAMPP dulu sebelum kumpul. Tes tampilan otomatis yang lama belum disesuaikan dengan menu baru, jadi pengecekan tampilan masih manual lewat 79 uji di `docs/pengujian-manual.md`.

---

## BAGIAN A. Gambaran proyek

### A.1 Apa itu SOLID
SOLID singkatan dari **Social Online Link for Inter-Department**. Aplikasi web untuk mahasiswa UPNVJ supaya gampang kenal orang dari fakultas lain: cari, berteman, chat, bikin rencana ketemu, dan ketemu di peta kampus 3D. Makin banyak teman dari fakultas berbeda, makin tinggi badge di profil.

Masalah yang dijawab: mahasiswa jarang kenal orang di luar fakultasnya, dan kalaupun kenal lewat media sosial, ngobrolnya jarang lanjut ke ketemuan.

### A.2 Tiga MVP
MVP artinya fitur inti yang harus jadi. Ada tiga.

| MVP | Isinya |
| :--- | :--- |
| **Finding people** | Cari lewat nama atau ID, filter (fakultas, angkatan, minat, UKM, KSM), rekomendasi teman, kirim dan terima permintaan |
| **Chat** | Chat pribadi dan grup, cari teman di daftar chat, kode undangan grup |
| **Badge on profile** | Badge dari jumlah fakultas lain di daftar teman. 1 fakultas = Kenalan Baru, $3=$ Penjelajah, $6=$ Satu UPN |

Fitur pelengkap: rencana ketemu (CRUD lengkap, ini yang dipakai untuk rubrik backend), Map kampus 3D, dan notifikasi (lonceng).

Yang sengaja tidak dibuat: Find My (pelacakan lokasi teman, karena data lokasi itu pribadi), ruang 2D (diganti satu versi 3D), dan jelajah fakultas (diganti filter).

### A.3 Menu dan layar
Menu samping: Chat, Teman, Map, Profil. Di HP, menu pindah ke bawah.

| Layar | Isi | Hasil revisi FE |
| :--- | :--- | :--- |
| **Chat** | Daftar percakapan di kiri, pesan di kanan. Kotak cari di atas daftar. Nama grup atau teman di atas pesan bisa diklik untuk info. Ikon jadwal membuka form rencana dan daftar rencana mendatang | Kotak cari hanya mencari teman. Ikon info dihapus |
| **Teman** | Kotak cari, lima filter, hasil di bawahnya, rekomendasi di bawah hasil. Lonceng di pojok. Tombol Lihat Teman | Jelajah fakultas dihapus |
| **Map** | Kampus 3D yang bisa dimasuki semua orang. Tombol aktivitas (makan, baca, main, joget) | Baru |
| **Profil** | Info akun, minat, UKM, KSM, Ormawa, badge. Ikon edit | Mode edit baru |

Lonceng: angka merah kalau ada yang belum dilihat. Klik, muncul dropdown berisi permintaan pertemanan (dengan tombol Terima dan Tolak) dan log aktivitas. Tombol Selengkapnya membuka laman notifikasi penuh.

### A.4 Teknologi dan alasannya

| Teknologi | Dipakai untuk | Alasan |
| :--- | :--- | :--- |
| **HTML5, CSS, JavaScript biasa** | Seluruh tampilan | Sesuai materi praktikum, tidak butuh install apa pun |
| **PHP 8** | Server | Sesuai materi, jalan di XAMPP |
| **MySQL lewat PDO** | Database | Relasi antar tabel, prepared statement |
| **Canvas 2D dengan proyeksi sendiri** | Map dan ruang 3D | Tanpa library 3D, jadi semua kodenya bisa dijelaskan |
| **Polling (fetch berulang)** | Pesan baru, posisi di Map | Lebih sederhana dari WebSocket dan jalan di hosting biasa |

### A.5 Angka yang perlu diingat

| Hal | Angka |
| :--- | :--- |
| Aksi API | 33 |
| Tabel database | 12 |
| Uji manual | 79 |
| Polling | chat 3,5 detik, overview 9 detik, Map 1,1 detik |
| Batas login | 5 gagal per 10 menit |
| Batas pesan | 1000 karakter |
| Batas minat | 5 |
| Peserta Map per balasan | 60, dan dianggap keluar bila 12 detik tidak memperbarui posisi |

---

## BAGIAN B. Peta kode

```text
router.php, jalankan.sh / jalankan.bat  server lokal
frontend/
  index.html                             aplikasi (kerangka kosong, diisi app.js)
  landing.html                           halaman depan
  assets/css/app.css                     seluruh gaya
  assets/js/api.js                       pembungkus fetch (34 baris)
  assets/js/app.js                       semua layar (sekitar 2000 baris)
  assets/js/avatar.js                    menggambar avatar SVG
  assets/js/places.js                    daftar tempat untuk rencana
  assets/js/room3d.js                    mesin 3D di canvas (sekitar 1000 baris)
backend/
  api/index.php                          pintu masuk dan tabel rute
  api/lib/core.php                       fungsi dasar: database, input, sesi, notify
  api/lib/users.php                      akun, profil, cari, pertemanan
  api/lib/chat.php                       DM, grup, pesan, ruang grup
  api/lib/plans.php                      CRUD rencana dan RSVP
  api/lib/map.php                        badge dan saran teman
  api/lib/world.php                      notifikasi dan Map kampus
database/schema.sql                      12 tabel
docs/                                    pengujian manual dan PDF
```

### B.1 Fungsi penting di app.js

| Fungsi | Tugasnya |
| :--- | :--- |
| `esc()` | Mengubah `<` dan `>` jadi teks biasa supaya tidak jadi tag (anti XSS) |
| `need(ok, pesan, elemen)` | Cek isian. Kalau salah: tampilkan pesan, tandai aria-invalid, fokus ke kolom |
| `modal()`, `confirmBox()`, `toast()` | Dialog, konfirmasi, pesan singkat |
| `renderAuth()` | Layar daftar dan login |
| `setTab()` | Pindah menu. Memanggil `leaveWorld()` supaya posisi di Map dihapus |
| `renderChatTab()`, `paintConvList()`, `renderChatPane()`, `paintMsgs()` | Layar chat |
| `openSchedule()`, `planForm()`, `paintPlanList()`, `rsvp()` | Rencana ketemu dari ikon jadwal |
| `renderFriendsTab()`, `runSearch()`, `loadSuggest()` | Layar Teman, pencarian, rekomendasi |
| `paintBell()`, `toggleBell()`, `renderNotifTab()` | Lonceng dan notifikasi |
| `renderMyFriendsTab()` | Laman daftar teman (Lihat Teman) |
| `renderProfileTab()` | Profil dengan mode edit |
| `renderMapTab()`, `leaveWorld()` | Map kampus |
| `startPolling()`, `stopPolling()`, `onVisible()` | Polling berhenti kalau tab browser disembunyikan |

### B.2 Fungsi penting di backend

| Berkas | Fungsi | Tugasnya |
| :--- | :--- | :--- |
| `core.php` | `run`, `rows`, `row`, `scalar`, `insert` | Pembungkus PDO, semua query lewat sini |
| `core.php` | `text($in, 'kunci', maks)` | Ambil teks dari input: buang karakter kontrol, trim, potong |
| `core.php` | `me()` | Ambil pengguna dari sesi, kalau tidak ada balas AUTH |
| `core.php` | `notify()` | Catat satu baris di tabel notifications |
| `users.php` | `h_register`, `h_login`, `h_profile_update` | Akun dan profil |
| `users.php` | `h_search_users` | Pencarian dengan filter |
| `users.php` | `h_friend_request`, `h_friend_respond`, `h_friend_remove`, `h_friends_list` | Pertemanan |
| `chat.php` | `h_dm_open`, `h_group_*`, `h_msg_list`, `h_msg_send`, `h_overview` | Chat |
| `chat.php` | `h_room_sync`, `h_room_leave` | Ruang kecil per grup |
| `plans.php` | `h_plan_create/update/delete/list/rsvp`, `own_plan()` | CRUD rencana |
| `map.php` | `badge_for`, `next_badge`, `h_suggest_users` | Badge dan saran |
| `world.php` | `h_notif_list`, `h_notif_seen` | Lonceng |
| `world.php` | `h_world_sync`, `h_world_leave` | Map kampus |

Nama `h_...` artinya handler: fungsi yang melayani satu aksi API.

### B.3 Database (12 tabel)

| Tabel | Isi | Hal yang ditanya |
| :--- | :--- | :--- |
| `users` | Akun, profil, minat, ukm, ksm, ormawa | UNIQUE username dan email |
| `friendships` | Pasangan teman dan statusnya (pending atau accepted) | user_a selalu id yang lebih kecil, jadi A-B dan B-A satu baris |
| `conversations` | DM atau grup | dm_key UNIQUE: dua orang hanya punya satu DM |
| `conversation_members` | Siapa ada di percakapan mana | Primary key gabungan `(conv_id, user_id)` |
| `messages` | Pesan | Indeks `(conv_id, id)` untuk ambil pesan terbaru cepat |
| `plans` | Rencana ketemu | creator_id menentukan siapa boleh ubah |
| `plan_rsvps` | Siapa ikut atau tidak | Primary key gabungan `(plan_id, user_id)` |
| `login_attempts` | Catatan gagal login | Untuk pembatas 5 gagal |
| `room_presence` | Posisi di ruang grup | Dianggap keluar bila 12 detik tak diperbarui |
| `notifications` | Log lonceng | actor_id SET NULL: kalau pelaku hapus akun, log tetap ada |
| `world_presence` | Posisi di Map | Satu baris per pengguna |
| `world_chat` | Pesan di Map | Maks 120 karakter, satu per detik per orang, dihapus setelah 10 menit |

---

## BAGIAN C. Pembagian tugas dan ilmu per orang

Aturan di tim: tiap orang harus bisa menjelaskan bagiannya baris per baris tanpa lihat catatan. Dosen bisa menanyakan siapa saja soal bagian siapa saja, tapi pertanyaan paling dalam akan ke pemilik bagian.

Beban kerja kira-kira sama, 55 jam per orang. Frontend berkode lebih banyak, backend punya tugas pendukung lebih banyak (ERD, tes API, instalasi, dokumentasi).

| Peran | Nama | Bagian | Rubrik utama |
| :--- | :--- | :--- | :--- |
| **FE1** | Syifa | Kerangka, daftar, login, HTML semantik | Frontend 40% |
| **FE2** | Kayla | Chat, teman, filter, lonceng, jadwal | Frontend 40% |
| **FE3** | Zifa | Profil, badge, avatar, Map 3D, responsif | Frontend 40% |
| **BE1** | Fathur | Database, akun, pertemanan, filter, notifikasi, keamanan | Backend 25% |
| **BE2** | Raafi | Chat, grup, CRUD rencana, Map server, pengujian | Backend 25% |

Semua orang ikut analisis (10%) dan integrasi, pengujian, presentasi (25%).

### C.1 Syifa (FE1): kerangka, daftar, login, semantik
**Yang dikerjakan.** Kerangka halaman, fungsi bantu (`modal`, `toast`, `need()`), form daftar dan login (termasuk isian UKM, KSM, Ormawa yang opsional), HTML semantik, CSS dasar, sidebar.

**Ilmu yang harus dikuasai**

| Ilmu | Artinya buat proyek ini | Materi |
| :--- | :--- | :--- |
| **HTML semantik** | `main`, `nav`, `section`, `aside`, `dialog`, `time` dipakai sesuai fungsi, bukan div semua | 2.3 |
| **Form dan label** | Tiap input punya label atau aria-label | 2.4 |
| **Validasi klien** | `need()` cek isian sebelum kirim, tandai aria-invalid | 4.5 |
| **fetch dan async/await** | `API.call` | 4.4 |
| **Box model, variabel CSS** | Warna dipusatkan di variabel | 3.3, 3.5 |
| **Responsif** | Breakpoint 899 px: menu pindah ke bawah | 3.6 |

**Berkas:** `api.js`, `index.html`, `landing.html`, bagian auth dan helper di `app.js`, bagian dasar `app.css`.

**Kalau ditanya**
1. **Apa yang terjadi saat tombol Masuk ditekan?** Validasi klien dengan `need()`, lalu `API.call('login', {...})` kirim POST JSON ke `index.php?action=login`, server cek password, balas `{ok:true, data}`, JS menampilkan aplikasi.
2. **Kenapa ada validasi di klien kalau server sudah cek?** Klien untuk kenyamanan (pesan langsung, tanpa request). Server untuk keamanan, karena klien bisa dilewati.
3. **Apa bedanya div dan section?** Keduanya kotak. `section` memberi makna bagian bermakna dan membantu pembaca layar dan SEO.
4. **Kenapa kolom UKM, KSM, Ormawa opsional?** Tidak semua mahasiswa ikut organisasi. Keputusan tim FE. Server memakai `text()` yang menghasilkan string kosong kalau tidak diisi.

### C.2 Kayla (FE2): chat, teman, filter, lonceng, jadwal
**Yang dikerjakan.** Layar Chat (daftar, pesan, grup, kotak cari teman, klik nama untuk info), layar Teman (cari, lima filter, rekomendasi, Lihat Teman), lonceng dan laman notifikasi, form dan daftar rencana lewat ikon jadwal.

**Ilmu yang harus dikuasai**

| Ilmu | Artinya buat proyek ini | Materi |
| :--- | :--- | :--- |
| **DOM dan event** | Layar digambar ulang dengan `innerHTML`, tombol dipasang `addEventListener` | 4.2, 4.3 |
| **Polling** | Chat 3,5 detik, overview 9 detik, berhenti saat tab disembunyikan | 4.6 |
| **Race condition kecil** | `S.search.seq` supaya hasil cari lama tidak menimpa yang baru | 4.4 |
| **XSS** | Semua teks pengguna lewat `esc()` | 8.2 |
| **Event delegation, stopPropagation** | Lonceng tertutup lewat klik luar tanpa menutup dirinya sendiri | 4.3 |
| **CRUD dari sisi klien** | Form buat, ubah, hapus dengan konfirmasi | 7.3 |

**Berkas:** `app.js` bagian chat, teman, lonceng, jadwal; `places.js`.

**Kalau ditanya**
1. **Kenapa polling, bukan WebSocket?** Lebih sederhana, jalan di XAMPP dan hosting biasa tanpa server tambahan. Kekurangannya boros request dan ada jeda.
2. **Bagaimana hasil pencarian tidak tertimpa?** Tiap pencarian membawa nomor `seq`. Saat balasan datang, kalau nomornya bukan yang terbaru, dibuang.
3. **Kotak cari di Chat mencari apa?** Hanya teman. Yang belum punya chat tampil "Teman, belum ada chat"; klik langsung membuka DM.
4. **Bagaimana lonceng tahu ada yang baru?** `overview` yang di-polling tiap 9 detik membawa `notif_unseen`. Saat dropdown dibuka, `notif_seen` dipanggil dan angka jadi nol.

### C.3 Zifa (FE3): profil, badge, avatar, Map 3D, responsif
**Yang dikerjakan.** Profil dengan mode edit (klik ikon edit, ubah, simpan), badge, editor avatar, Map kampus 3D dan ruang kecil grup, responsif, gaya desain.

**Ilmu yang harus dikuasai**

| Ilmu | Artinya buat proyek ini | Materi |
| :--- | :--- | :--- |
| **SVG** | Avatar digambar sebagai SVG dari objek konfigurasi | 2.2 |
| **Canvas 2D** | Dunia 3D digambar di `<canvas>` | 4.2 |
| **Proyeksi 3D sederhana** | Titik `(x, y, z)` dihitung jadi titik layar | E.7 |
| **Painter's algorithm** | Benda terjauh digambar dulu, yang dekat menimpa | E.7 |
| **requestAnimationFrame** | Perulangan gambar tiap frame | E.7 |
| **CSS responsif, prefers-reduced-motion** | Tampilan HP dan pengguna yang tidak nyaman animasi | 3.6, 3.7 |
| **Disabled fieldset** | Mode edit profil: `<fieldset disabled>` mengunci semua kolom sekaligus | 2.4 |

**Berkas:** `avatar.js`, `room3d.js`, `app.js` bagian profil dan map, `app.css`.

**Kalau ditanya**
1. **Kenapa tidak pakai Three.js?** Supaya semua kode bisa dijelaskan dan tidak ada ketergantungan. Konsekuensinya fitur 3D terbatas (tidak ada pencahayaan nyata).
2. **Bagaimana benda 3D tidak saling tembus gambar?** Painter's algorithm: urutkan berdasarkan jarak dari kamera, gambar dari yang terjauh.
3. **Bagaimana avatar orang lain muncul di Map?** Tiap 1,1 detik `world_sync` mengirim posisi sendiri dan menerima daftar peserta lain; `room3d.js` menambah, menggeser, atau menghapus avatar sesuai daftar itu.
4. **Apa yang terjadi saat pindah dari Map ke Chat?** `setTab()` memanggil `leaveWorld()`: hentikan polling, panggil `world_leave`, bersihkan canvas. Tanpa itu avatar dobel saat kembali.
5. **Kenapa edit profil pakai tombol edit dulu?** Revisi tim FE: supaya orang tidak tidak sengaja mengubah data. Kolom terkunci (`disabled`) sampai ikon edit ditekan.

### C.4 Fathur (BE1): database, akun, pertemanan, filter, notifikasi, keamanan
**Yang dikerjakan.** Skema database, router, daftar dan login, profil (termasuk ukm, ksm, ormawa), pencarian dengan filter, pertemanan, badge dan saran, notifikasi, uji keamanan dasar, README.

**Ilmu yang harus dikuasai**

| Ilmu | Artinya buat proyek ini | Materi |
| :--- | :--- | :--- |
| **Tipe data dan kunci** | PRIMARY KEY, UNIQUE, FOREIGN KEY, indeks | 6.2, 6.3 |
| **Relasi dan ERD** | Satu ke banyak, banyak ke banyak lewat tabel penghubung | 6.6 |
| **Prepared statement (PDO)** | Semua query memakai `?` | 7.2 |
| **Hash password** | `password_hash` dan `password_verify` | 8.3 |
| **Sesi** | Cookie HttpOnly, SameSite, `session_regenerate_id` | 5.4 |
| **Pembatas login** | Hitung gagal 10 menit terakhir di `login_attempts` | 7.5 |
| **LIKE, COUNT(DISTINCT), CASE WHEN** | Pencarian, badge, daftar teman | 6.5 |
| **Injeksi SQL, XSS, IDOR** | Cara menguji dan menolaknya | 8.1 |

**Berkas:** `schema.sql`, `index.php`, `core.php`, `users.php`, `map.php`, `world.php` bagian notifikasi.

**Kalau ditanya**
1. **Bagaimana mencegah SQL injection?** Prepared statement. Nilai dikirim terpisah dari SQL, jadi `OR 1=1` hanya dianggap teks.
2. **Kenapa user_a selalu id yang lebih kecil?** Supaya pasangan A-B dan B-A jadi satu baris dan UNIQUE bekerja.
3. **Bagaimana badge dihitung?** `COUNT(DISTINCT faculty)` dari teman yang fakultasnya beda dengan fakultas sendiri, lalu dicocokkan ambang 1, 3, 6. Tidak ada tabel badge.
4. **Bagaimana filter minat bekerja padahal minat disimpan satu kolom dipisah koma?** Dicari empat bentuk: sama persis, di awal (`x,%`), di akhir (`%,x`), di tengah (`%,x,%`). Kode minat divalidasi dulu dari daftar putih. Kompromi ini bikin kolom belum 1NF; kalau dikembangkan, dibuat tabel `user_interests`.
5. **Bagaimana notifikasi dicatat?** Fungsi `notify()` dipanggil di tempat kejadian: kirim permintaan teman, terima, tambah ke grup, buat rencana. Satu baris per penerima.

### C.5 Raafi (BE2): chat, grup, CRUD rencana, Map server, pengujian
**Yang dikerjakan.** DM dan grup, pesan, CRUD rencana dan RSVP, ruang grup (`room_sync`), Map (`world_sync`), dokumentasi API, pengujian manual.

**Ilmu yang harus dikuasai**

| Ilmu | Artinya buat proyek ini | Materi |
| :--- | :--- | :--- |
| **CRUD lengkap** | Create, Read, Update, Delete rencana | 7.3 |
| **Hak akses** | `need_member()` dan `own_plan()` di server | 8.5 |
| **Transaksi** | Hapus rencana beserta pesan dan RSVP dalam satu paket | 6.8 |
| **JOIN** | Gabung tabel untuk daftar anggota dan peserta | 6.5 |
| **Validasi server** | `plan_fields()`: judul, tempat, tanggal tidak boleh lewat | 8.4 |
| **Pengujian black box** | Dua akun, kasus salah, kasus batas | 11 |
| **Whitelist** | Emote hanya yang ada di daftar, posisi dibatasi | 8.4 |

**Berkas:** `chat.php`, `plans.php`, `world.php` bagian Map, `docs/pengujian-manual.md`.

**Kalau ditanya**
1. **Mana CRUD kalian dan bagaimana alurnya?** Rencana. Create `plan_create`, Read `plan_list`, Update `plan_update`, Delete `plan_delete`. Alur lengkapnya di D.5.
2. **Bagaimana server tahu hanya pembuat yang boleh ubah?** `own_plan()` mengambil rencana, memastikan pemanggil anggota percakapan, lalu membandingkan `creator_id` dengan id sesi. Beda: balas `403 FORBIDDEN`. Tombol ubah yang disembunyikan di klien hanya kenyamanan.
3. **Kenapa hapus rencana pakai transaksi?** Ada tiga hal yang harus hilang bersama: rencana, RSVP, dan pesan kartu rencana di chat. Kalau berhenti di tengah jalan, data jadi yatim. Transaksi menjamin semua berhasil atau tidak sama sekali.
4. **Apa yang dicek server di world_sync?** Posisi dipotong ke $\pm 16$, emote dicocokkan dengan daftar putih, hanya peserta yang memperbarui dalam 12 detik terakhir dikirim balik, maksimal 60.
5. **Kenapa tidak bisa kirim pesan ke bekas teman?** `msg_send` cek `are_friends()` untuk DM. Kalau pertemanan dihapus, chat ditutup.

### C.6 Tugas bersama

| Tugas | Siapa |
| :--- | :--- |
| Laporan: pendahuluan | Syifa |
| Laporan: analisis dan ERD | Fathur |
| Laporan: implementasi frontend | Kayla dan Zifa |
| Laporan: implementasi backend dan pengujian | Raafi |
| Slide dan demo | Semua, ketua demo Kayla |
| Latihan tanya silang | Semua, tiap minggu |

---

## BAGIAN D. Alur satu fitur dari klik sampai database

Pola yang sama di semua fitur:
```text
klik -> JS validasi -> API.call -> index.php -> fungsi h_... -> SQL -> JSON -> JS menggambar ulang
```

### D.1 Masuk (login)
1. Pengguna mengisi ID dan password lalu menekan Masuk.
2. `need()` memastikan tidak kosong. Tombol dikunci supaya tidak terkirim dua kali.
3. `API.call('login', {id, password})` mengirim POST dengan header `X-Requested-With: solid`.
4. `index.php` memeriksa metode POST dan header itu, lalu menjalankan `h_login`.
5. `h_login` menghapus catatan gagal yang lebih dari 10 menit, menghitung gagal sisanya. Kalau sudah 5, balas `429 THROTTLE`.
6. Cari pengguna lewat username atau email, `password_verify` cocokkan hash.
7. Cocok: `session_regenerate_id(true)`, simpan `$_SESSION['uid']`. Tidak cocok: catat di `login_attempts`, balas `BADLOGIN`.
8. JS menerima `{ok:true,data:{user}}` dan menampilkan aplikasi.

### D.2 Cari teman dengan filter
1. Pengguna mengetik di kotak cari atau memilih filter. `runSearch()` membuat payload `{q, faculty, angkatan, interest, ukm, ksm}`.
2. `S.search.seq` ditambah. Balasan lama dibuang bila nomornya tertinggal.
3. Server `h_search_users` menyusun WHERE bertahap. Tiap filter yang terisi menambah satu syarat dan satu parameter.
4. Kalau tidak ada kata cari dan tidak ada filter, yang dikembalikan hanya orang yang belum berteman (tampilan awal). Kalau ada filter, semua yang cocok.
5. Tiap hasil diberi status hubungan (`none`, `sent`, `received`, `friends`) lewat `relation_map()`, jadi tombolnya benar: Tambah, Batalkan, Terima, atau Teman.
6. Rekomendasi (`suggest_users`) tampil di bawah hasil, atau satu-satunya yang tampil kalau belum mencari.

### D.3 Kirim pesan
1. Ketik, tekan Kirim. Klien menolak pesan kosong.
2. `msg_send` dengan `conv_id` dan `body`.
3. Server: `need_member()` (harus anggota), potong 1000 karakter, kalau DM cek masih berteman, `add_message()` menyimpan.
4. Pesan sendiri langsung tampil. Anggota lain menerima lewat polling `msg_list` tiap 3,5 detik, meminta hanya pesan dengan id lebih besar dari yang terakhir dimiliki.

### D.4 Permintaan teman sampai lonceng
1. B menekan Tambah pada A: `friend_request`.
2. Server membuat baris `friendships` status `pending`, `requester_id = B`, lalu `notify(A, B, 'friend_request', ...)`.
3. Dalam 9 detik, `overview` milik A membawa `notif_unseen = 1`. Angka muncul di lonceng.
4. A membuka lonceng: `notif_list` mengambil log aktivitas (selain permintaan teman) dan daftar permintaan masuk dari tabel `friendships`. Permintaan diambil dari sana supaya selalu sinkron dengan kenyataan, bukan dari salinan log.
5. A menekan Terima: `friend_respond` mengubah status jadi `accepted` dan `notify(B, A, 'friend_accept', ...)`.
6. Dropdown ditutup atau Selengkapnya dibuka. `notif_seen` menandai semua dibaca.

### D.5 CRUD rencana ketemu

| Huruf | Aksi | Alur |
| :--- | :--- | :--- |
| **C** | `plan_create` | Form di tab Buat rencana. Klien cek judul, tempat, tanggal. Server `plan_fields()` cek ulang (tanggal tidak boleh lewat, panjang dibatasi), transaksi: simpan rencana, RSVP pembuat otomatis "ikut", pesan kartu rencana di chat. Anggota lain dapat notifikasi |
| **R** | `plan_list` | Tab Rencana mendatang. Server hanya mengembalikan rencana dari percakapan yang pemanggil ikuti, mulai 3 jam terakhir, urut waktu |
| **U** | `plan_update` | `own_plan()` memastikan pembuat. Field diperiksa ulang lewat `plan_fields()` |
| **D** | `plan_delete` | `own_plan()`, lalu transaksi hapus RSVP, pesan kartu, rencana |

RSVP (`plan_rsvp`) bukan bagian CRUD rencana tapi bagian dari fitur: tiap anggota punya satu status per rencana (ikut atau tidak).

### D.6 Masuk Map
1. Tab Map dibuka: `renderMapTab()` membuat canvas dan menjalankan `R.start` dengan tema kampus.
2. Tiap 1,1 detik `world_sync` mengirim `{x, z, ry, emote}`. Server menyimpan atau memperbarui satu baris di `world_presence`.
3. Balasannya daftar peserta lain yang aktif 12 detik terakhir. `room3d.js` mengatur avatar mereka.
4. Tombol aktivitas muncul kalau avatar berdiri dekat titik kuning (kantin, perpustakaan, lapangan, taman). Menekannya mengirim emote `eat`, `read`, `play`, atau `dance`.
5. Pesan lewat kolom ketik di bawah Map dikirim bersama `world_sync` (`say`). Server menyimpan di `world_chat`, membalas pesan baru sejak `after_id`, dan menolak lebih dari satu pesan per detik (`THROTTLE`). Pesan muncul di atas avatar dan di log kecil di pojok Map.
6. Mengetuk avatar orang lain membuka profilnya, dari situ bisa usul berteman.
7. Pindah menu: `leaveWorld()` memanggil `world_leave` yang menghapus baris posisi.

---

## BAGIAN E. Kode yang paling sering ditanya

### E.1 api.js: satu pintu dari klien
```javascript
async function call(action, payload) {
  let res;
  try {
    res = await fetch('../backend/api/index.php?action=' + encodeURIComponent(action), {
      method: 'POST',
      credentials: 'same-origin',
      headers: { 'Content-Type': 'application/json', 'X-Requested-With': 'solid' },
      body: JSON.stringify(payload || {}),
    });
  } catch (e) {
    throw fail('Koneksi putus. Coba lagi sebentar.', 'NET');
  }
  ...
  if (!j.ok) throw fail(j.error || 'Terjadi kesalahan.', j.code || 'ERR');
  return j.data;
}
```
* `async/await`: fungsi menunggu balasan tanpa membekukan halaman.
* `credentials: 'same-origin'`: cookie sesi ikut terkirim.
* Header `X-Requested-With`: server menolak permintaan tanpa header ini. Form dari situs lain tidak bisa menambahkan header kustom dengan mudah, jadi ini lapisan tambahan terhadap CSRF (selain SameSite).
* Tiga jenis gagal dibedakan: jaringan putus (`NET`), balasan bukan JSON (`SERVER`), dan error dari server (kode dari server).

### E.2 index.php: router satu pintu
```php
$routes = [
    'register' => 'h_register',
    'login'    => 'h_login',
    // ... 33 aksi
];

$action = $_GET['action'] ?? '';
if (!isset($routes[$action])) {
    respond_error('Aksi tidak dikenal.', 404);
}
respond(($routes[$action])(input()));
```
Sebelum ini, file memeriksa: metode harus POST, header `X-Requested-With` harus ada, lalu menyalakan sesi. Pengecekan ditulis sekali, berlaku untuk 33 aksi. Kalau ada error yang tidak tertangkap, `set_exception_handler` mencatat ke log dan membalas pesan umum, jadi detail SQL tidak bocor.

### E.3 text(): pintu masuk semua input
```php
function text(array $in, string $key, int $max): string
{
    $v = $in[$key] ?? '';
    if (!is_string($v) && !is_numeric($v)) {
        return '';
    }
    $v = trim(preg_replace('/[\x00-\x08\x0B\x0C\x0E-\x1F]/u', '', (string) $v) ?? '');
    return mb_substr($v, 0, $max);
}
```
Semua teks dari pengguna lewat sini: kalau bukan teks jadi kosong, karakter kontrol dibuang, spasi pinggir dipotong, panjang dibatasi. `mb_substr` dipakai (bukan `substr`) supaya huruf berbayte banyak seperti emoji tidak terpotong setengah.

### E.4 Pencarian dengan filter
```php
$ang   = (int) ($in['angkatan'] ?? 0);
$int   = text($in, 'interest', 20);
$where = 'id <> ?';
$p     = [$meId];
if ($ang > 0) {
    $where .= ' AND angkatan = ?';
    $p[] = $ang;
}
if ($int !== '' && in_array($int, INTEREST_CODES, true)) {
    $where .= ' AND (interests = ? OR interests LIKE ? OR interests LIKE ? OR interests LIKE ?)';
    array_push($p, $int, "$int,%", "%,$int", "%,$int,%");
}
```
Idenya: WHERE disusun potong demi potong, dan nilainya tidak pernah ditulis langsung ke SQL, selalu lewat `?`. Untuk LIKE, karakter `%` dan `_` dari pengguna di-escape supaya tidak jadi wildcard. Untuk minat, kode dicek dulu ke daftar putih.

### E.5 own_plan(): hak akses di server
```php
function own_plan(array $in, int $meId): array
{
    $p = row('SELECT * FROM plans WHERE id = ?', [(int) ($in['plan_id'] ?? 0)]);
    if (!$p) {
        respond_error('Rencana tidak ditemukan.', 404, 'NOTFOUND');
    }
    need_member((int) $p['conv_id'], $meId);
    if ((int) $p['creator_id'] !== $meId) {
        respond_error('Cuma pembuat rencana yang bisa mengubah atau menghapusnya.', 403, 'FORBIDDEN');
    }
    return $p;
}
```
Tiga lapis: ada tidaknya rencana (404), apakah pemanggil anggota percakapan (kalau bukan ditolak), apakah dia pembuatnya (403). Ini yang mencegah IDOR: mengganti `plan_id` di request untuk mengutak-atik rencana orang lain.

### E.6 Badge dan saran
```sql
$sql = 'SELECT COUNT(DISTINCT faculty) FROM users
        WHERE id IN (...) AND faculty <> ?';
```
Ambil id semua teman, hitung fakultas berbeda di antara mereka yang tidak sama dengan fakultasmu. $1=$ Kenalan Baru, $3=$ Penjelajah, $6=$ Satu UPN.

Saran teman: $\text{skor} = \text{minat sama} \times 2 + (\text{fakultas beda } ? \ 1 : 0)$, urutkan dari tertinggi, ambil 6. Orang yang sudah punya hubungan (teman, permintaan masuk atau keluar) dilewati. Ini aturan sederhana, bukan machine learning, dan harus disebut begitu.

### E.7 Dunia 3D di canvas
Tidak ada library. Ide dasarnya:
1. **Proyeksi.** Titik dunia `(x, y, z)` diputar sesuai arah kamera, lalu dibagi jarak supaya yang jauh tampak kecil: $\text{layar\_x} = x \cdot f / \text{jarak}$.
2. **Painter's algorithm.** Semua benda dikumpulkan, diurutkan dari yang terjauh, digambar berurutan. Yang dekat menimpa yang jauh, seperti pelukis menumpuk cat.
3. **Perulangan gambar.** `requestAnimationFrame` memanggil fungsi gambar sebelum setiap frame layar, sekitar 60 kali per detik.
4. **Tema.** `upnvj` (ruang kecil grup) dan `kampus` (Map, luas $\pm 16$). Tema menentukan benda apa yang ditaruh.
5. **Aktivitas.** Titik kuning di Map. Dekat titik itu, tombol aktivitas muncul; emote `eat`, `read`, `play` bertahan 4 sampai 5 detik.

Kekurangannya, kalau ditanya: tidak ada pencahayaan nyata, tidak ada tabrakan antar benda yang rumit, performa turun kalau bendanya ribuan.

### E.8 Penutup: kenapa polling berhenti saat tab disembunyikan
```javascript
function onVisible() { ... } // dipasang ke event visibilitychange
```
Browser memberi event `visibilitychange`. Saat tab tidak terlihat, polling dihentikan supaya tidak menghabiskan request server dan baterai. Saat kembali terlihat, langsung ambil sekali lalu lanjut.

---

## BAGIAN F. FAQ

Jawaban dibuat singkat supaya bisa diucapkan. Kalau perlu penjelasan lebih dalam, lihat bagian yang ditunjuk.

### F.1 Umum
1. **Aplikasi kalian untuk apa?** Membantu mahasiswa UPNVJ kenal orang lintas fakultas: cari, berteman, chat, rencana ketemu, dan bertemu di peta kampus 3D.
2. **Apa MVP-nya?** Finding people, Chat, Badge on profile. Rencana ketemu, Map, dan notifikasi pelengkap.
3. **Kenapa Find My tidak dibuat?** Data lokasi teman itu pribadi dan melebihi cakupan tugas. Sebagai gantinya ada Map kampus yang sifatnya publik dan bermain, bukan pelacakan.
4. **Kenapa tidak pakai framework (Laravel, React)?** Praktikum menilai pemahaman dasar: HTML, CSS, JS, PHP, SQL. Framework menyembunyikan hal-hal yang justru ditanyakan.
5. **Siapa mengerjakan apa?** Lihat bagian C. Syifa kerangka dan login, Kayla chat dan teman, Zifa profil dan Map, Fathur database dan akun, Raafi chat server dan CRUD.
6. **Apa yang berubah setelah evaluasi tim frontend?** Menu jadi Chat, Teman, Map, Profil. Jadwal dihapus dari menu dan dibuka lewat ikon di chat. Filter ditambah, jelajah fakultas dihapus. Ada lonceng. Ruang 3D jadi Map yang bisa dimasuki semua orang. Profil punya UKM, KSM, Ormawa dan mode edit.

### F.2 Frontend
7. **Apa itu HTML semantik dan mana buktinya?** Tag yang namanya menjelaskan fungsi: `main`, `nav`, `section`, `aside`, `dialog`, `time`. Ada di `index.html` dan di markup yang digambar `app.js`.
8. **Bagaimana CSS kalian responsif?** Media query di lebar 899 px: menu samping pindah ke bawah, daftar chat dan isi chat bergantian. Diuji di lebar 360 px tanpa scroll samping.
9. **Apa itu DOM?** Pohon objek hasil browser membaca HTML. JavaScript mengubah halaman dengan mengubah pohon ini (`innerHTML`, `querySelector`, `addEventListener`).
10. **Kenapa teks pengguna di-esc()?** Kalau ada yang mengirim `<script>`, tanpa escape ia akan jalan di browser orang lain (XSS). `esc()` mengubah `<` dan `>` jadi teks biasa.
11. **Apa bedanya validasi klien dan server?** Klien: cepat dan ramah, tapi bisa dilewati. Server: wajib, karena request bisa dibuat tanpa lewat halaman kita. Kami punya dua-duanya.
12. **Bagaimana pesan baru muncul tanpa refresh?** Polling: `msg_list` dipanggil tiap 3,5 detik dengan id pesan terakhir, server hanya membalas yang lebih baru.
13. **Apa itu async/await?** Cara menulis kode yang menunggu hasil (misalnya `fetch`) tanpa membekukan halaman, dengan bentuk yang terbaca berurutan.
14. **Bagaimana mode edit profil bekerja?** Semua kolom ada di `<fieldset disabled>`. Klik ikon edit melepas `disabled`. Simpan memanggil `profile_update`, Batal mengembalikan isian.
15. **Bagaimana hasil cari tidak tertimpa hasil lama?** Nomor urut `seq` naik tiap pencarian. Balasan yang nomornya bukan terbaru dibuang.
16. **Kenapa Map memanggil world_leave saat pindah menu?** Supaya baris posisimu hilang dan avatarmu tidak tertinggal di layar orang lain, dan supaya polling berhenti.

### F.3 Backend dan database
17. **Apa itu PDO dan prepared statement?** PDO pembungkus akses database di PHP. Prepared statement mengirim SQL dan nilai secara terpisah. `OR 1=1` jadi teks biasa, bukan perintah.
18. **Bagaimana password disimpan?** `password_hash()` menghasilkan hash dengan garam acak, disimpan di `pass_hash`. Login memakai `password_verify()`. Password asli tidak pernah disimpan.
19. **Apa itu sesi?** Server menyimpan data login (`uid`) di sisi server dan memberi browser satu cookie ID sesi. Cookie diberi `HttpOnly` (tidak terbaca JS) dan `SameSite=Lax` (tidak ikut dikirim dari situs lain pada kebanyakan kasus).
20. **Kenapa session_regenerate_id(true) setelah login?** Mencegah session fixation: penyerang tidak bisa memakai ID sesi yang ia tanam sebelum korban login.
21. **Apa bedanya GET dan POST dan kenapa semua kita POST?** GET untuk membaca dan terlihat di alamat. POST membawa data di badan request. Kami memakai POST untuk semua supaya data tidak masuk riwayat dan log alamat, dan supaya satu pola.
22. **Mana CRUD kalian?** Rencana ketemu: `plan_create`, `plan_list`, `plan_update`, `plan_delete`. Lihat D.5.
23. **Bagaimana mencegah orang mengubah rencana orang lain?** `own_plan()` di server membandingkan `creator_id` dengan sesi. Tombol disembunyikan di klien hanya untuk kenyamanan.
24. **Kenapa hapus rencana pakai transaksi?** Rencana, RSVP, dan pesan kartu harus hilang bersamaan. Transaksi menjamin semua atau tidak sama sekali.
25. **Apa itu FOREIGN KEY dan ON DELETE CASCADE?** FOREIGN KEY memastikan sebuah kolom menunjuk baris yang ada. CASCADE: kalau baris induk dihapus, anaknya ikut. SET NULL pada `actor_id` di `notifications`: log tetap ada walau pelakunya hilang.
26. **Kenapa ada tabel conversation_members?** Hubungan banyak-ke-banyak: satu pengguna di banyak percakapan, satu percakapan punya banyak pengguna. Perlu tabel penghubung.
27. **Kenapa tabel friendships simpan user_a yang lebih kecil?** Supaya pasangan A-B dan B-A tidak jadi dua baris. `UNIQUE (user_a, user_b)` cukup.
28. **Apa itu indeks, dan di mana kalian memakainya?** Struktur bantu supaya pencarian cepat. Contoh: `(conv_id, id)` di `messages` untuk pesan terbaru, `(user_id, id)` di `notifications`.
29. **Apakah database kalian ternormalisasi?** Hampir. Kekurangan yang kami sadari: `interests` disimpan satu kolom dipisah koma, jadi belum 1NF. Alasannya sederhana dan jumlahnya maksimal 5. Perbaikannya tabel `user_interests`.
30. **Apa itu IDOR dan bagaimana mencegahnya?** Mengakses data orang lain dengan menukar ID di request. Dicegah dengan cek hak akses di server tiap aksi: `need_member()` dan `own_plan()`.

### F.4 Keamanan, pengujian, dan penutup
31. **Ancaman apa saja yang sudah ditangani?** SQL injection (prepared statement), XSS (`esc()`), password bocor (hash), brute force (5 gagal per 10 menit), IDOR (cek hak akses), CSRF (SameSite dan header kustom), kebocoran kode (`/backend/` selain `index.php` ditolak router, 404).
32. **Apa yang belum ditangani?** HTTPS (kita lokal), rate limit selain login, upload file, audit kontras Map, dan uji beban.
33. **Bagaimana kalian menguji?** 79 uji manual dengan dua akun di dua browser, termasuk kasus salah (input kosong, terlalu panjang, `<script>`, layar 360 px). Uji API otomatis jalan di SQLite.
34. **Apa keterbatasan pengujian?** Belum dijalankan di MySQL asli, belum uji beban, belum uji dua orang menekan tombol bersamaan. Skrip UI otomatis lama belum disesuaikan dengan menu baru.
35. **Kenapa Map pakai polling dan apa dampaknya?** Sederhana dan tidak butuh server khusus. Dampak: tiap pengguna mengirim satu request per 1,1 detik, jadi tidak cocok untuk ratusan orang. Pengembangan: WebSocket.
36. **Apa saja pengembangan selanjutnya?** WebSocket, upload foto profil, hosting online, tabel minat terpisah, notifikasi dorong, tes otomatis di MySQL.
37. **Apa yang kamu pelajari paling banyak?** Jawab dari pengalaman sendiri. Contoh: bahwa validasi klien tidak cukup dan server harus memeriksa ulang, atau cara kerja sesi dan cookie.
38. **Kalau database kosong tapi aplikasi error, apa yang dicek pertama?** `config.php` (host, nama database, user, password), apakah `schema.sql` sudah diimpor, dan log error PHP. Pesan di klien "Server balas dengan format yang salah" biasanya artinya PHP error sebelum sempat membalas JSON.
39. **Kenapa tidak ada admin?** Cakupan tugas: satu peran, mahasiswa. Admin akan butuh peran di tabel `users` dan layar baru.
* **40e. Kenapa pintu gedung 3D sempat tidak kelihatan?** Pintu dan jendela adalah kotak tipis yang menempel di dinding. Urutan gambar memakai jarak pusat sisi, dan pusat sisi dinding yang besar kadang lebih dekat ke kamera, jadi dinding digambar belakangan dan menutup pintu. Kotak tipis di gedung sekarang diberi dorongan jarak (`decal`) supaya selalu digambar setelah dinding.
* **40a. Bagaimana UKM atau KSM bisa lebih dari satu?** Satu kolom teks dipisah koma. `list_text()` di server memecah, membuang yang kembar, membatasi 5 item dan 40 karakter per item, lalu menyimpannya rapi. Di profil tiap item jadi chip. Pencarian LIKE tetap cocok ke salah satu item. Kalau mau lebih rapi, dibuat tabel terpisah seperti usulan untuk minat.
* **40b. Kenapa teman baru langsung muncul di daftar chat?** Saat permintaan diterima, server memanggil `ensure_dm()` yang membuat chat pribadi kedua orang itu (kalau belum ada). Jadi overview kedua pihak langsung memuatnya.
* **40c. Kenapa avatar sempat tenggelam di jalan Map?** Alas tipis (jalan, lapangan) ikut diurutkan bersama benda lain berdasarkan jarak pusat sisi, jadi kadang digambar setelah avatar dan menutupinya. Sekarang alas ditandai `ground` dan selalu digambar paling dulu.
* **40d. Aplikasi error setelah update, padahal kode sudah benar?** Cek database. Versi baru butuh tabel `notifications`, `world_presence`, `world_chat` dan kolom `ukm`, `ksm`, `ormawa`. Database lama jalankan `migrasi-desember.sql`, jangan impor ulang `schema.sql` karena akan menghapus data.
40. **Mana kode yang ditulis orang lain?** Jawab jujur sesuai README. Kode dari sumber luar wajib diberi atribusi. Kalau tidak ada, katakan semuanya ditulis tim.

---

## BAGIAN G. Materi teori lengkap

Bagian ini berisi teori dari dasar sampai keamanan, dengan contoh yang diambil dari proyek. Kalau ada istilah di bagian A sampai F yang belum paham, cari di sini. Nomor di kolom "Materi" tabel C menunjuk ke subbab di bawah.

### 1. Cara kerja web

#### 1.1 Client dan server
Web memakai model client-server. Client (browser) meminta sesuatu, server membalas.
1. Kamu mengetik alamat atau menekan tombol.
2. Browser mengirim HTTP request ke server.
3. Server menjalankan program (di proyek ini PHP), bisa membaca atau menulis database.
4. Server mengirim HTTP response: bisa HTML, JSON, gambar, dan lain-lain.
5. Browser menampilkan hasilnya.

Dua sisi pengerjaan:

| | Frontend | Backend |
| :--- | :--- | :--- |
| **Jalan di** | Browser pengguna | Server |
| **Bahasa di proyek** | HTML, CSS, JavaScript | PHP, SQL |
| **Tugas** | Tampilan, interaksi, validasi cepat | Aturan bisnis, keamanan, simpan data |
| **Boleh dipercaya?** | Tidak, pengguna bisa mengubahnya | Ya, ini yang menjaga data |

#### 1.2 HTTP
Request berisi method, URL, header, dan kadang body.

| Method | Dipakai untuk | Contoh |
| :--- | :--- | :--- |
| **GET** | Mengambil data, tidak mengubah apa pun | Membuka halaman |
| **POST** | Mengirim data baru atau perintah | Daftar, kirim pesan |
| **PUT atau PATCH** | Mengubah data | Ubah profil |
| **DELETE** | Menghapus data | Hapus rencana |

Di proyek kami semua panggilan API memakai POST dengan body JSON, dan jenis perintahnya ditulis di parameter `action`. Ini pilihan sederhana supaya satu pintu (`index.php`) mengurus semuanya.

Status code yang sering muncul:

| Kode | Arti |
| :--- | :--- |
| **200** | Berhasil |
| **400** | Permintaan salah (input tidak valid) |
| **401** | Belum login atau login salah |
| **403** | Tidak punya hak |
| **404** | Tidak ditemukan |
| **409** | Bentrok, misal username sudah dipakai |
| **429** | Terlalu banyak percobaan |
| **500** | Server error |

#### 1.3 JSON dan API
JSON adalah format teks untuk bertukar data, mudah dibaca manusia dan mesin.
```json
{ "ok": true, "data": { "id": 7, "title": "Makan siang" } }
```
API (Application Programming Interface) di sini artinya pintu yang disediakan backend supaya frontend bisa meminta data tanpa tahu isi database. Kontrak API proyek kami: balasan selalu `{ok: true, data}` atau `{ok:false, error, code}`.

#### 1.4 Cookie dan sesi
HTTP tidak mengingat siapa kamu. Sesi menyelesaikannya: setelah login, server menyimpan identitasmu di sisi server dan memberi browser sebuah ID sesi lewat cookie. Setiap request berikutnya membawa cookie itu, jadi server tahu siapa yang meminta.

### 2. HTML5

#### 2.1 Struktur dasar
```html
<!DOCTYPE html>
<html lang="id">
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>SOLID UPNVJ</title>
</head>
<body>
  <h1>Halo</h1>
</body>
</html>
```
* `<!DOCTYPE html>` memberi tahu browser ini HTML5.
* `lang="id"` membantu pembaca layar dan mesin pencari.
* `viewport` wajib agar tampilan responsif di HP.
* `head` berisi info halaman, `body` berisi yang tampil.

#### 2.2 Tag yang sering dipakai

| Kelompok | Tag |
| :--- | :--- |
| **Teks** | `h1` sampai `h6`, `p`, `strong`, `em`, `br`, `blockquote` |
| **Daftar** | `ul`, `ol`, `li` |
| **Link dan media** | `a`, `img` (wajib alt), `video`, `audio` |
| **Tabel** | `table`, `thead`, `tbody`, `tr`, `th`, `td` |
| **Form** | `form`, `label`, `input`, `select`, `textarea`, `button`, `fieldset`, `legend` |

#### 2.3 HTML semantik
Tag semantik menjelaskan arti isi, bukan hanya tampilan. Rubrik tugas meminta ini.

| Tag | Arti | Contoh pemakaian di SOLID |
| :--- | :--- | :--- |
| `header` | Kepala halaman atau bagian | Judul halaman |
| `nav` | Navigasi utama | Menu Chat, Teman, Map, Profil |
| `main` | Isi utama, satu per halaman | Area konten |
| `section` | Bagian bertema dengan judul | Daftar rencana |
| `article` | Konten yang berdiri sendiri | Kartu rencana |
| `aside` | Pelengkap | Panel samping |
| `footer` | Kaki halaman | Info hak cipta |
| `time` | Tanggal atau jam | `<time datetime="2026-12-01T13:00">` |
| `dialog` | Jendela modal | Form buat rencana |

Kenapa penting: (1) pembaca layar bisa melompat antar bagian, (2) mesin pencari memahami struktur, (3) kode lebih mudah dibaca, (4) lebih sedikit `div` tanpa makna.

`div` dan `span` tidak punya arti, dipakai kalau tidak ada tag semantik yang cocok.

#### 2.4 Form dan jenis input
```html
<form id="regForm" novalidate>
  <label for="email">Email kampus</label>
  <input id="email" name="email" type="email" required autocomplete="email">

  <label for="angkatan">Angkatan</label>
  <input id="angkatan" name="angkatan" type="number" min="2000" max="2030">

  <label for="fak">Fakultas</label>
  <select id="fak" name="faculty" required>
    <option value="">Pilih fakultas</option>
    <option value="FIK">FIK</option>
  </select>

  <button type="submit">Daftar</button>
</form>
```

| Atribut | Fungsi |
| :--- | :--- |
| `name` | Nama kunci data yang dikirim |
| `required` | Wajib diisi |
| `type` | `text`, `email`, `password`, `number`, `date`, `time`, `checkbox`, `radio` |
| `min`, `max`, `minlength`, `maxlength`, `pattern` | Batas validasi bawaan |
| `placeholder` | Petunjuk di dalam kotak, bukan pengganti label |
| `autocomplete` | Membantu browser mengisi otomatis |

`label for="id"` menghubungkan teks ke inputnya, jadi mengetuk label ikut memilih input dan pembaca layar membacakannya.

#### 2.5 Aksesibilitas dasar
* Semua gambar bermakna punya `alt`.
* Semua input punya `label`.
* Kontras warna teks cukup (kami memeriksanya).
* `aria-label`, `aria-live` (untuk pesan yang berubah, seperti toast), `aria-invalid` (untuk input salah).
* Semua bisa dipakai lewat keyboard (Tab, Enter).

### 3. CSS

#### 3.1 Cara memasang
1. **Eksternal** (dipakai di proyek): `<link rel="stylesheet" href="assets/css/app.css">`. Paling rapi.
2. **Internal**: tag `<style>` di head.
3. **Inline**: atribut `style`. Hindari kecuali terpaksa.

#### 3.2 Selector dan specificity

| Selector | Contoh | Memilih |
| :--- | :--- | :--- |
| **Tag** | `p` | Semua `p` |
| **Class** | `.card` | Elemen ber-class `card` |
| **ID** | `#content` | Satu elemen ber-id |
| **Turunan** | `.card p` | `p` di dalam `.card` |
| **Anak langsung** | `ul > li` | `li` yang langsung di bawah `ul` |
| **Pseudo-class** | `a:hover`, `input:focus` | Keadaan tertentu |
| **Atribut** | `[data-tab="chat"]` | Berdasarkan atribut |

Specificity menentukan aturan mana yang menang kalau bentrok: `inline > ID > class/atribut/pseudo-class > tag`. Kalau setara, yang ditulis terakhir menang. Itu sebabnya urutan penulisan di `app.css` penting.

#### 3.3 Box model
Setiap elemen adalah kotak berlapis: content, padding, border, margin (dari dalam ke luar).
```css
* { box-sizing: border-box; } /* lebar sudah termasuk padding dan border */
.card { padding: 16px; border: 1px solid #ddd; margin-bottom: 12px; }
```

#### 3.4 Layout: flexbox dan grid
**Flexbox:** satu dimensi (baris atau kolom).
```css
.row { display: flex; gap: 12px; align-items: center; justify-content: space-between; }
```
**Grid:** dua dimensi (baris dan kolom).
```css
.ugrid { display: grid; grid-template-columns: repeat(auto-fill, minmax(240px, 1fr)); gap: 12px; }
```
Aturan praktis: isi satu baris atau kolom pakai flex, tata letak halaman atau kartu berpetak pakai grid.

#### 3.5 Variabel CSS
```css
:root { --accent: #8fd3b5; --ink: #2b2a27; }
.btn { background: var(--accent); color: var(--ink); }
```
Ganti warna di satu tempat, seluruh aplikasi ikut berubah. Warna tema kami (hijau sage, krem) semuanya lewat variabel.

#### 3.6 Responsif
Rancang untuk layar kecil dulu, lalu tambah aturan untuk layar lebih lebar, atau sebaliknya dengan `max-width`. Kami memakai:
```css
@media (max-width: 899px) {
  .rail { position: fixed; bottom: 0; width: 100%; flex-direction: row; } /* menu pindah ke bawah di HP */
}
```
Alat bantu: satuan relatif (`%`, `rem`, `vw`, `fr`), `max-width`, gambar `max-width: 100%`, dan tag `viewport`. Uji dengan DevTools mode HP (Ctrl+Shift+M).

#### 3.7 Efek modern yang dipakai
* Border tebal dan bayangan keras (gaya desain proyek): `border: 2px solid` dan `box-shadow: 0 4px 0` tanpa blur.
* `transition` untuk perubahan halus, `@keyframes` untuk animasi.
* Untuk pengguna yang tidak nyaman dengan animasi, ada `prefers-reduced-motion` yang mematikannya.

#### 3.8 Latihan cepat
Buat kartu yang jadi satu kolom di HP dan tiga kolom di layar lebar:
```css
.cards { display: grid; gap: 12px; grid-template-columns: 1fr; }
@media (min-width: 900px) { .cards { grid-template-columns: repeat(3, 1fr); } }
```

### 4. JavaScript dan DOM

#### 4.1 Dasar
```javascript
const nama = 'Ayu';                                // tidak bisa diisi ulang
let umur = 19;                                     // bisa diubah
const minat = ['ngoding', 'kopi'];                 // array
const user = { id: 1, nama: 'Ayu', fak: 'FIK' };   // objek

function sapa(n) {
  return 'Halo, ' + n;
}
const sapa2 = (n) => `Halo, ${n}`;                 // arrow function dan template literal
```
Tipe data: string, number, boolean, null, undefined, object, array. `==` membandingkan dengan konversi tipe, `===` tanpa konversi; pakai `===`.

Perulangan dan array:
```javascript
minat.forEach((m) => console.log(m));
const besar = minat.map((m) => m.toUpperCase());
const panjang = minat.filter((m) => m.length > 4);
```

#### 4.2 DOM
DOM (Document Object Model) adalah representasi halaman sebagai pohon objek yang bisa dibaca dan diubah JavaScript.
```javascript
const el = document.querySelector('#content');     // ambil satu
const semua = document.querySelectorAll('.card');  // ambil banyak

el.textContent = 'Halo';                           // isi teks (aman)
el.innerHTML = '<b>Halo</b>';                      // isi HTML (hati-hati)
el.classList.add('aktif');
el.setAttribute('aria-invalid', 'true');

const baru = document.createElement('li');
baru.textContent = 'Item';
document.querySelector('ul').appendChild(baru);
```
Beda `textContent` dan `innerHTML`: `textContent` menaruh teks apa adanya, `innerHTML` menafsirkan HTML. Kalau isinya dari pengguna dan tidak di-escape, `innerHTML` membuka celah XSS. Di proyek kami semua teks pengguna lewat fungsi `esc()`.

#### 4.3 Event
```javascript
tombol.addEventListener('click', () => {
  console.log('diklik');
});

form.addEventListener('submit', (e) => {
  e.preventDefault(); // cegah halaman reload
  // proses sendiri
});
```
Event yang sering: `click`, `submit`, `input`, `change`, `keydown`. Event delegation: pasang satu listener di induk, cek `e.target.closest(...)`, berguna untuk daftar yang isinya sering berubah.

#### 4.4 Asynchronous: fetch, Promise, async/await
JavaScript tidak menunggu pekerjaan lambat (jaringan) sambil mengunci halaman. Hasilnya datang nanti lewat Promise.
```javascript
async function kirim(payload) {
  const res = await fetch('../backend/api/index.php?action=msg_send', {
    method: 'POST',
    headers: { 'Content-Type': 'application/json', 'X-Requested-With': 'solid' },
    body: JSON.stringify(payload),
  });
  const j = await res.json();
  if (!j.ok) throw new Error(j.error);
  return j.data;
}
```
`await` menunggu Promise selesai di dalam fungsi `async`. Error ditangkap dengan `try/catch`.

#### 4.5 Validasi di klien
Dari proyek kami, fungsi `need()` memeriksa kondisi dan melempar pesan:
```javascript
function need(ok, msg, el) {
  if (ok) return;
  if (el) { el.setAttribute('aria-invalid', 'true'); el.focus(); }
  throw new Error(msg);
}
// dipakai:
need(username.length >= 3, 'Username minimal 3 karakter.', usernameInput);
```
Validasi klien untuk kenyamanan (cepat, tanpa menunggu server). Validasi server untuk keamanan. Keduanya wajib.

#### 4.6 Polling
Browser bertanya ke server tiap beberapa detik:
```javascript
setInterval(async () => {
  const r = await API.call('msg_list', { conv_id, after_id: lastId });
  // tambahkan pesan baru ke layar
}, 3500);
```
Mudah dibuat, tapi boros permintaan dan ada jeda. Alternatif yang lebih efisien: WebSocket atau Server-Sent Events (butuh server khusus).

#### 4.7 Cara melihat error
DevTools (F12): tab **Console** untuk error JavaScript, tab **Network** untuk melihat request dan balasan server, tab **Elements** untuk melihat DOM dan CSS.

### 5. PHP

PHP berjalan di server dan menghasilkan balasan (HTML atau JSON). Kode PHP diawali `<?php`.

#### 5.1 Dasar
```php
<?php
declare(strict_types=1);

$nama = 'Ayu';                                  // variabel pakai $
$umur = 19;
$minat = ['ngoding', 'kopi'];                   // array biasa
$user = ['id' => 1, 'nama' => 'Ayu'];           // array asosiatif

function sapa(string $n): string
{
    return 'Halo, ' . $n;                       // titik untuk menyambung string
}

foreach ($minat as $m) {
    echo $m . "\n";
}
```
* `==` membandingkan dengan konversi tipe, `===` ketat. Pakai `===`.
* `isset()` memeriksa variabel ada dan bukan null, `empty()` memeriksa kosong.
* Operator `??` memberi nilai cadangan: `$x = $in['nama'] ?? '';`.

#### 5.2 Superglobal

| Variabel | Isi |
| :--- | :--- |
| `$_GET` | Parameter di URL |
| `$_POST` | Data form biasa |
| `$_SERVER` | Info server dan request (`REMOTE_ADDR`, `REQUEST_METHOD`) |
| `$_SESSION` | Data sesi pengguna |
| `$_COOKIE` | Cookie dari browser |

Karena kami mengirim JSON, body dibaca begini:
```php
$in = json_decode(file_get_contents('php://input'), true) ?: [];
```

#### 5.3 Mengirim JSON
```php
header('Content-Type: application/json; charset=utf-8');
echo json_encode(['ok' => true, 'data' => $data], JSON_UNESCAPED_UNICODE);
```

#### 5.4 Sesi
```php
session_start();
$_SESSION['uid'] = 5;                           // saat login
$uid = $_SESSION['uid'] ?? null;                // di request berikutnya
session_regenerate_id(true);                    // ganti ID sesi setelah login (cegah session fixation)
session_destroy();                              // logout
```

#### 5.5 Include dan fungsi
`require __DIR__ . '/lib/core.php';` memasukkan file lain. Kami membagi kode per file: `core.php` (alat dasar), `users.php`, `chat.php`, `plans.php`, `map.php`.

#### 5.6 Penanganan error
```php
try {
    // kode berisiko
} catch (PDOException $e) {
    // catat error, balas pesan umum ke pengguna
}
```
Pesan error teknis tidak boleh bocor ke pengguna (bisa membuka informasi database). Catat di log, tampilkan pesan umum.

### 6. MySQL dan SQL

#### 6.1 Konsep basis data
Database berisi banyak tabel. Tabel punya kolom (atribut) dan baris (record).
* **Primary key** mengidentifikasi baris secara unik. Biasanya `id` yang naik otomatis.
* **Foreign key** adalah kolom yang menunjuk primary key tabel lain, menjaga hubungan data.
* **UNIQUE** mencegah dua baris punya nilai sama di kolom itu.
* **Index** mempercepat pencarian, tapi memperlambat tulis sedikit.

#### 6.2 Tipe data umum

| Tipe | Untuk |
| :--- | :--- |
| `INT` | Bilangan bulat, id |
| `VARCHAR(n)` | Teks pendek dengan batas |
| `TEXT` | Teks panjang |
| `DATETIME` | Tanggal dan jam |
| `TINYINT(1)` | Boolean |
| `ENUM(...)` | Pilihan tetap |

#### 6.3 Membuat tabel
Tabel `plans` dari proyek:
```sql
CREATE TABLE plans (
  id INT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
  conv_id INT UNSIGNED NOT NULL,
  creator_id INT UNSIGNED NOT NULL,
  title VARCHAR(60) NOT NULL,
  place_name VARCHAR(60) NOT NULL,
  starts_at DATETIME NOT NULL,
  note VARCHAR(120) NOT NULL DEFAULT '',
  created_at DATETIME NOT NULL,
  KEY idx_start (starts_at),
  CONSTRAINT fk_pl_c FOREIGN KEY (conv_id) REFERENCES conversations(id) ON DELETE CASCADE,
  CONSTRAINT fk_pl_u FOREIGN KEY (creator_id) REFERENCES users(id) ON DELETE CASCADE
) ENGINE=InnoDB;
```
`ON DELETE CASCADE`: kalau baris induk dihapus, baris yang menunjuknya ikut terhapus, jadi tidak ada data yatim. `InnoDB` mendukung foreign key dan transaksi.

#### 6.4 Perintah CRUD di SQL

| Operasi | SQL |
| :--- | :--- |
| **Create** | `INSERT INTO plans (conv_id, creator_id, title, place_name, starts_at, created_at) VALUES (?, ?, ?, ?, ?, ?)` |
| **Read** | `SELECT * FROM plans WHERE conv_id = ? ORDER BY starts_at` |
| **Update** | `UPDATE plans SET title = ?, place_name = ? WHERE id = ?` |
| **Delete** | `DELETE FROM plans WHERE id = ?` |

Selalu pakai `WHERE` di `UPDATE` dan `DELETE`, kalau tidak semua baris kena.

#### 6.5 Query yang sering ditanya
**JOIN: ambil rencana beserta nama pembuat**
```sql
SELECT p.title, u.name
FROM plans p
JOIN users u ON u.id = p.creator_id;
```
**Agregat: jumlah orang per fakultas**
```sql
SELECT faculty, COUNT(*) AS jumlah
FROM users
GROUP BY faculty;
```
**Badge: jumlah fakultas berbeda dari teman**
```sql
SELECT COUNT(DISTINCT faculty) FROM users WHERE id IN (2, 3, 4) AND faculty <> 'FIK';
```
Jenis JOIN: `INNER JOIN` hanya baris yang cocok di kedua tabel, `LEFT JOIN` semua baris tabel kiri walau tak ada pasangan.

#### 6.6 Relasi dan ERD

| Relasi | Contoh |
| :--- | :--- |
| **Satu ke banyak** | Satu percakapan punya banyak pesan |
| **Banyak ke banyak** | Pengguna dan percakapan: dipecah jadi tabel penghubung `conversation_members` |

ERD (Entity Relationship Diagram) menggambar tabel dan garis relasinya. Dua tabel dengan relasi banyak-ke-banyak selalu butuh tabel penghubung.

#### 6.7 Normalisasi singkat
* **1NF**: tiap sel satu nilai (tidak ada daftar dalam satu kolom).
* **2NF**: tidak ada kolom yang bergantung hanya pada sebagian primary key gabungan.
* **3NF**: tidak ada kolom yang bergantung pada kolom non-kunci lain.

Contoh di proyek: anggota percakapan dipisah ke `conversation_members`, bukan disimpan sebagai daftar di satu kolom. Kompromi yang kami sadari: kolom `interests` berisi kode dipisah koma supaya sederhana, jadi itu belum 1NF murni.

#### 6.8 Transaksi
Beberapa perintah yang harus berhasil semuanya atau gagal semuanya:
```sql
START TRANSACTION;
DELETE FROM messages WHERE plan_id = 5;
DELETE FROM plans WHERE id = 5;
COMMIT;
-- atau ROLLBACK jika ada yang gagal
```

### 7. PHP dengan database (PDO) dan CRUD

#### 7.1 Koneksi dengan PDO
PDO adalah cara PHP bicara ke database dengan satu antarmuka. Kami membuat satu koneksi dan memakainya ulang:
```php
function db(): PDO
{
    static $pdo = null;
    if ($pdo === null) {
        $pdo = new PDO(cfg('db_dsn'), cfg('db_user'), cfg('db_pass'), [
            PDO::ATTR_ERRMODE => PDO::ERRMODE_EXCEPTION,
            PDO::ATTR_DEFAULT_FETCH_MODE => PDO::FETCH_ASSOC,
            PDO::ATTR_EMULATE_PREPARES => false,
        ]);
    }
    return $pdo;
}
```
`ERRMODE_EXCEPTION` membuat error SQL jadi exception yang bisa ditangkap. `EMULATE_PREPARES => false` memakai prepared statement asli dari MySQL.

#### 7.2 Prepared statement
```php
function run(string $sql, array $params = []): PDOStatement
{
    $st = db()->prepare($sql);
    $st->execute($params);
    return $st;
}
```
Tanda `?` adalah tempat kosong. Nilainya dikirim terpisah dari perintah SQL, jadi database tidak pernah menganggap input pengguna sebagai perintah. Inilah pertahanan utama terhadap SQL injection.

**Salah (rentan):**
```php
$sql = "SELECT * FROM users WHERE username = '$u'"; // $u = "' OR '1'='1" membobol
```
**Benar:**
```php
$row = row('SELECT * FROM users WHERE username = ?', [$u]);
```

#### 7.3 CRUD lengkap: rencana ketemu
Tabel `plans`, file `plans.php`. Tiap fungsi punya pola yang sama: cek login, validasi input, cek hak akses, jalankan query, kembalikan hasil.

**Create**
```php
function h_plan_create(array $in): array
{
    $u = me();                                      // 1. harus login
    $conv = need_member((int) $in['conv_id']);      // 2. harus anggota percakapan
    $f = plan_fields($in);                          // 3. validasi input
    $id = insert('plans', [                         // 4. simpan
        'conv_id' => $conv['id'],
        'creator_id' => $u['id'],
        'title' => $f['title'],
        'place_name' => $f['place_name'],
        'starts_at' => $f['starts_at'],
        'created_at' => now(),
    ]);
    return plan_out($id);
}
```
**Validasi di server**
```php
function plan_fields(array $in): array
{
    $title = text($in, 'title', 60);
    if (mb_strlen($title) < 2) {
        respond_error('Judul rencana minimal 2 huruf.');
    }
    // ... cek tempat, cek format tanggal, cek waktu tidak lewat
}
```
**Read:** `plan_list` mengambil rencana dari percakapan yang diikuti pengguna, diurutkan dari yang terdekat.

**Update:** `plan_update` memanggil `own_plan()` (pastikan anggota percakapan dan pembuat rencana), lalu `UPDATE WHERE id = ?`.

**Delete:** dalam satu transaksi.
```php
function h_plan_delete(array $in): array
{
    $p = own_plan($in, (int) me()['id']);           // hanya pembuat yang boleh
    db()->beginTransaction();
    run('DELETE FROM messages WHERE plan_id = ?', [$p['id']]);
    run('DELETE FROM plans WHERE id = ?', [$p['id']]);
    db()->commit();
    return ['deleted' => (int) $p['id']];
}
```

#### 7.4 Alur CRUD dari layar sampai database
1. Pengguna mengisi form, klik Simpan.
2. JavaScript memeriksa isian (`need()`), lalu `API.call('plan_create', {...})`.
3. `index.php` mencari `plan_create` di tabel rute, memanggil `h_plan_create`.
4. PHP: cek sesi, validasi, hak akses, INSERT dengan prepared statement.
5. Balasan JSON. Jika ok, JavaScript memperbarui daftar di layar; jika gagal, tampil pesan error.

#### 7.5 Registrasi dan login
**Daftar:** validasi semua kolom, cek username belum dipakai, simpan password dengan `password_hash`.
```php
$hash = password_hash($password, PASSWORD_DEFAULT);
insert('users', [/* ... */ 'pass_hash' => $hash]);
```
**Login:** cek pembatas percobaan, ambil user, cocokkan dengan `password_verify`.
```php
if (!$u || !password_verify($password, $u['pass_hash'])) {
    insert('login_attempts', ['ident' => $ident, 'ip' => $ip, 'created_at' => now()]);
    respond_error('ID atau password salah.', 401, 'BADLOGIN');
}
session_regenerate_id(true);
$_SESSION['uid'] = (int) $u['id'];
```
Pesan error sengaja sama untuk "user tidak ada" dan "password salah", supaya penyerang tidak bisa menebak username yang terdaftar.

### 8. Keamanan

#### 8.1 Daftar ancaman dan pertahanannya

| Ancaman | Penjelasan | Pertahanan di proyek |
| :--- | :--- | :--- |
| **SQL injection** | Input berisi perintah SQL yang ikut dijalankan | Prepared statement PDO |
| **XSS** | Penyerang menyisipkan script lewat teks yang tampil di halaman | Escape teks pengguna (`esc()`), pakai `textContent` |
| **CSRF** | Situs lain memaksa browser yang sedang login mengirim request | Cookie `SameSite=Lax` dan header wajib `X-Requested-With` |
| **Brute force** | Menebak password berulang | Tabel `login_attempts`: 5 gagal per 10 menit |
| **Password bocor** | Database dibobol, password terbaca | `password_hash` (bcrypt), tidak disimpan mentah |
| **Session hijacking** | Cookie sesi dicuri | `HttpOnly`, `session_regenerate_id` setelah login |
| **IDOR (akses data orang lain)** | Mengganti id di request untuk melihat data orang lain | Cek hak akses di server tiap request |
| **Kebocoran error** | Pesan error teknis terlihat pengguna | Pesan umum ke pengguna, detail ke log |

#### 8.2 XSS lebih rinci
Jika ada pengguna mengirim pesan `<script>alert(1)</script>` dan aplikasi memasukkannya lewat `innerHTML` tanpa escape, script itu jalan di browser semua orang yang membuka chat.

Pencegahannya: ubah karakter khusus jadi entitas (`<` jadi `&lt;`) atau pakai `textContent`.
```javascript
const esc = (s) => String(s).replace(/[&<>"']/g, (c) =>
  ({ '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;', "'": '&#39;' }[c]));
```

#### 8.3 Hash itu apa
Hash adalah fungsi satu arah: dari password bisa dibuat hash, tapi dari hash tidak bisa kembali ke password. Saat login, password yang diketik di-hash lalu dibandingkan. `password_hash` otomatis menambahkan salt acak sehingga dua pengguna dengan password sama punya hash berbeda.

#### 8.4 Kenapa validasi server wajib
Siapa pun bisa mengirim request langsung ke API tanpa lewat halaman kita (lewat DevTools, Postman, atau skrip). Validasi JavaScript bisa dilewati. Yang tidak bisa dilewati hanya aturan yang dijalankan di server.

#### 8.5 Hak akses
Contoh di proyek: `own_plan()` memastikan pengguna anggota percakapan dan pembuat rencana sebelum boleh mengubah atau menghapus. Pesan hanya bisa dibaca oleh anggota percakapan. Tombol yang disembunyikan di layar bukan keamanan, pengecekannya harus di server.

#### 8.6 Privasi
Kami tidak membuat fitur pelacakan lokasi (Find My) karena lokasi adalah data pribadi yang butuh izin dan penyimpanan yang aman, dan di luar cakupan tugas.

### 9. Arsitektur proyek SOLID

#### 9.1 Struktur
```text
frontend/              halaman dan skrip yang jalan di browser
  index.html, landing.html, assets/css, assets/js
backend/               server
  api/index.php        pintu masuk, tabel rute
  api/lib/*.php        core, users, chat, plans, map, world
database/schema.sql    12 tabel
```
Frontend tidak menyentuh database. Semua lewat API, jadi kedua sisi bisa dikerjakan terpisah asal sepakat soal kontrak API.

#### 9.2 Router satu pintu
```php
$routes = [
    'register'    => 'h_register',
    'login'       => 'h_login',
    'plan_create' => 'h_plan_create',
    // ... total 33 action
];
$fn = $routes[$_GET['action'] ?? ''] ?? null;
if (!$fn) { respond_error('Aksi tidak dikenal.', 404); }
respond_ok($fn($in));
```
Keuntungan: pengecekan header, penanganan error, dan format balasan ditulis sekali.

#### 9.3 Kontrak API
Semua balasan: `{ok:true, data}` atau `{ok:false, error, code}`. Kode: `AUTH`, `BADLOGIN`, `FORBIDDEN`, `NOTFOUND`, `DUP`, `THROTTLE`, `ERR`.

#### 9.4 Database 12 tabel
`users`, `friendships`, `conversations`, `conversation_members`, `messages`, `plans`, `plan_rsvps`, `login_attempts`, `room_presence`, `notifications`, `world_presence`, `world_chat`.

* `friendships`: `user_a` selalu id yang lebih kecil, sehingga pasangan A-B dan B-A tidak jadi dua baris.
* `conversations.dm_key` bernilai UNIQUE, jadi dua orang hanya punya satu chat pribadi.
* Indeks `(conv_id, id)` pada `messages` mempercepat pengambilan pesan terbaru.

#### 9.5 Fitur MVP dan cara kerjanya

| MVP | Cara kerja |
| :--- | :--- |
| **Finding people** | Cari lewat `search_users` dengan filter fakultas, angkatan, minat, UKM, KSM; saran lewat `suggest_users`; permintaan teman dan aktivitas lewat lonceng (`notif_list`) |
| **Chat** | DM dan grup; pesan baru diambil dengan polling tiap 3,5 detik |
| **Badge on profile** | `badge_for()` menghitung jumlah fakultas berbeda di daftar teman |

Saran teman: pengguna yang belum punya hubungan diberi nilai: tiap minat yang sama 2 poin, fakultas berbeda 1 poin, lalu diambil enam teratas.

Badge: 1 fakultas lain "Kenalan Baru", 3 "Penjelajah", 6 "Satu UPN". Dihitung saat profil dibuka dengan `COUNT(DISTINCT faculty)`, jadi tidak butuh tabel tambahan.

#### 9.6 Ruang 3D
Ruang digambar di `<canvas>` memakai JavaScript biasa (proyeksi 3D sederhana, tanpa library). Ada dua dunia: ruang kecil per grup (`room_sync`, tabel `room_presence`) dan Map kampus untuk semua pengguna (`world_sync`, tabel `world_presence`). Posisi dikirim sekitar sekali per detik dan posisi orang lain diterima balik. Server menganggap yang tidak memperbarui 12 detik sudah keluar. Chat Map ikut dibawa `world_sync` (tabel `world_chat`).

### 10. Git dan kerja tim

#### 10.1 Konsep
* **Repository:** folder proyek yang dilacak Git.
* **Commit:** foto kondisi kode pada satu waktu, dengan pesan.
* **Branch:** cabang kerja terpisah.
* **Merge atau Pull Request:** menggabungkan cabang ke `main`.
* **Clone, pull, push:** ambil repo, ambil pembaruan, kirim perubahan ke GitHub.

#### 10.2 Alur harian
```bash
git pull
git checkout -b fitur/rencana-ubah
# kerjakan, uji
git add .
git commit -m "rencana: tambah form ubah"
git push -u origin fitur/rencana-ubah
# buka Pull Request di GitHub, minta satu orang melihat
```

#### 10.3 Aturan
1. Jangan commit langsung ke `main`.
2. Satu cabang untuk satu pekerjaan.
3. Pesan commit menjelaskan perubahan, bukan "update".
4. Jangan commit `config.php` (isinya password), sudah ada di `.gitignore`.
5. Konflik: buka file, cari tanda `<<<<<<<`, pilih yang benar bersama orangnya.

Riwayat commit membuktikan kontribusi tiap anggota.

### 11. Pengujian

#### 11.1 Jenis

| Jenis | Isi | Di proyek |
| :--- | :--- | :--- |
| **Uji unit** | Satu fungsi | Belum ada otomatis |
| **Uji integrasi** | Beberapa bagian bekerja sama (frontend, API, database) | Semua alur diuji lewat dua akun |
| **Black box** | Menguji dari luar tanpa melihat kode | Checklist 72 uji manual |
| **White box** | Menguji dengan melihat kode | Menelusuri jalur kondisi di PHP |
| **Uji penerimaan** | Pengguna menilai | Demo ke dosen dan teman |

#### 11.2 Contoh kasus uji

| No | Langkah | Hasil diharapkan |
| :--- | :--- | :--- |
| 1 | Daftar dengan username 2 huruf | Pesan error, tidak tersimpan |
| 2 | Daftar dengan username yang sudah ada | Pesan "sudah dipakai" |
| 3 | Login salah 6 kali | Ditolak dengan pesan tunggu 10 menit |
| 4 | Ubah rencana milik akun lain lewat Console | Ditolak (FORBIDDEN) |
| 5 | Kirim pesan `<script>alert(1)</script>` | Tampil sebagai teks, tidak dijalankan |
| 6 | Buka halaman di lebar 360px | Tidak ada scroll horizontal |

#### 11.3 Batas pengujian kami
Pengujian masih manual dan otomatis hanya pada SQLite sebagai pengganti MySQL. Belum ada uji beban, dan belum ada uji dua pengguna yang menekan tombol persis bersamaan. Jujur menyebut ini lebih baik daripada mengklaim berlebihan.

### 12. 30 pertanyaan dosen dan jawabannya

Jawab dengan kata-katamu sendiri. Contoh di bawah ringkas supaya mudah dihafal alurnya. Tanda `(lihat X)` menunjuk bagian teori.

#### A. Umum dan konsep
1. **Jelaskan perbedaan frontend dan backend, dan bagian mana yang kamu kerjakan.** Frontend jalan di browser dan mengurus tampilan, interaksi, dan validasi cepat. Backend jalan di server dan mengurus aturan, keamanan, dan database. Sebutkan file bagianmu, lalu ceritakan satu alur lengkap. (lihat 1.1)
2. **Apa yang terjadi saat tombol Kirim di chat ditekan sampai pesan tersimpan?** JavaScript membaca isi pesan, memeriksanya, lalu `API.call('msg_send')` mengirim POST JSON ke `index.php`. Router memanggil `h_msg_send`, PHP mengecek sesi dan keanggotaan, memvalidasi isi, lalu INSERT ke tabel `messages` dengan prepared statement. Server membalas JSON, dan JavaScript menggambar ulang daftar pesan. (lihat 7.4)
3. **Apa itu API dan kenapa dipakai?** Pintu yang disediakan backend agar frontend bisa meminta atau mengirim data tanpa tahu isi database. Dengan kontrak yang jelas, frontend dan backend bisa dikerjakan terpisah. (lihat 1.3)
4. **Apa beda GET dan POST?** GET mengambil data dan tidak mengubah apa pun, data ada di URL. POST mengirim data di body untuk membuat atau mengubah sesuatu. Kami memakai POST untuk semua panggilan API supaya data tidak muncul di URL dan satu pintu cukup. (lihat 1.2)
5. **Kenapa tidak pakai framework seperti Laravel?** Tugas dan praktikum memakai PHP dan MySQL dasar, dan tanpa framework kami bisa menjelaskan tiap baris. Kekurangannya kode lebih panjang dan tidak ada fitur otomatis, tapi untuk tujuan belajar itu yang kami mau.

#### B. HTML dan CSS
6. **Apa itu HTML semantik dan buktinya di proyek?** Tag yang menjelaskan arti isi, bukan hanya tampilan. Kami memakai `main`, `nav`, `aside`, `section`, `dialog`, dan `time` dengan atribut `datetime`. Manfaatnya: pembaca layar, mesin pencari, dan keterbacaan. (lihat 2.3)
7. **Apa beda div dan section?** `div` tidak punya makna dan dipakai untuk pengelompokan gaya. `section` mewakili bagian bertema yang sebaiknya punya judul. (lihat 2.3)
8. **Beda flex dan grid, dan kapan dipakai?** Flex satu dimensi (satu baris atau satu kolom), cocok untuk baris tombol atau menu. Grid dua dimensi, cocok untuk kartu berpetak. (lihat 3.4)
9. **Bagaimana halaman dibuat responsif?** Tag `viewport`, tata letak flex dan grid yang fleksibel, satuan relatif, dan `@media` untuk lebar kecil. Contohnya menu pindah ke bawah di HP. Diuji dengan mode HP di DevTools. (lihat 3.6)
10. **Jelaskan box model dan specificity.** Box model: content, padding, border, margin. Specificity menentukan aturan CSS mana yang menang: inline, lalu ID, lalu class, lalu tag; kalau setara, yang terakhir menang. (lihat 3.2, 3.3)

#### C. JavaScript
11. **Apa itu DOM dan beda innerHTML dengan textContent?** DOM adalah pohon objek halaman yang bisa diubah JavaScript. `textContent` memasukkan teks apa adanya, `innerHTML` menafsirkan HTML sehingga berisiko XSS kalau isinya dari pengguna. (lihat 4.2)
12. **Bagaimana validasi di sisi klien bekerja?** Fungsi `need()` memeriksa isian sebelum dikirim, menandai input yang salah dengan `aria-invalid`, memfokuskannya, lalu menampilkan pesan. Tujuannya respons cepat, bukan keamanan. (lihat 4.5)
13. **Kalau sudah ada validasi klien, kenapa server tetap memvalidasi?** Karena klien bisa dilewati lewat DevTools atau dengan mengirim request langsung ke API. Hanya aturan di server yang tidak bisa dilewati. (lihat 8.4)
14. **Apa itu fetch dan async/await?** `fetch` meminta data ke server dan mengembalikan Promise. `await` menunggu hasilnya di dalam fungsi `async` tanpa mengunci halaman. Error ditangkap dengan `try/catch`. (lihat 4.4)
15. **Apa itu polling dan kenapa bukan WebSocket?** Browser bertanya ke server tiap beberapa detik (chat 3,5 detik). Dipilih karena sederhana dan jalan di PHP biasa. Kelemahannya boros request dan ada jeda; WebSocket lebih efisien tapi butuh server khusus. (lihat 4.6)

#### D. PHP dan database
16. **Apa itu SQL injection dan bagaimana mencegahnya?** Penyerang menyisipkan perintah SQL lewat input. Kami memakai prepared statement PDO sehingga input dikirim sebagai data terpisah dari perintah dan tidak pernah dijalankan sebagai SQL. (lihat 7.2, 8.1)
17. **Bagaimana password disimpan dan dicek?** Disimpan dengan `password_hash` (algoritma bcrypt dengan salt acak), dicek dengan `password_verify`. Hash satu arah, jadi password asli tidak bisa dilihat siapa pun, termasuk admin. (lihat 8.3)
18. **Apa itu sesi dan cookie?** Setelah login, server menyimpan identitas di sisi server dan memberi browser ID sesi lewat cookie. Tiap request membawa cookie itu sehingga server tahu pengguna siapa. Cookie kami `HttpOnly` agar tidak bisa dibaca JavaScript, dan ID sesi diganti setelah login. (lihat 1.4, 5.4)
19. **Jelaskan CRUD di proyek kalian.** Tabel `plans` (rencana ketemu): Create `plan_create`, Read `plan_list`, Update `plan_update`, Delete `plan_delete`. Setiap fungsi mengecek login, memvalidasi input, mengecek hak akses, lalu menjalankan query dengan prepared statement. (lihat 7.3)
20. **Bagaimana hak akses dicek? Apa itu IDOR?** Server mengambil data rencana, memastikan pengguna anggota percakapan, lalu membandingkan pembuat rencana dengan ID sesi. IDOR adalah mengganti `id` di request untuk mengakses data orang lain; dicegah dengan pengecekan di server tiap request, bukan dengan menyembunyikan tombol. (lihat 8.5)
21. **Apa gunanya foreign key dan ON DELETE CASCADE?** Foreign key menjaga hubungan antar tabel agar data tidak menunjuk ke baris yang tidak ada. `ON DELETE CASCADE` menghapus baris turunan otomatis ketika induknya dihapus, jadi tidak ada data yatim. (lihat 6.3)
22. **Kenapa conversations.dm_key UNIQUE dan user_a selalu id yang lebih kecil?** Supaya dua orang hanya punya satu chat pribadi dan satu pasang pertemanan hanya satu baris, walau keduanya menekan tombol bersamaan. Database yang menjaganya, bukan hanya kode. (lihat 9.4)
23. **Apa gunanya index? Contoh di proyek?** Mempercepat pencarian dengan mengorbankan sedikit kecepatan tulis. Indeks `(conv_id, id)` di `messages` membuat pengambilan pesan terbaru satu percakapan cepat tanpa membaca seluruh tabel. (lihat 6.1, 9.4)
24. **Apa itu normalisasi? Apakah tabel kalian normal?** Memecah data agar tidak berulang dan tidak ambigu (1NF, 2NF, 3NF). Contoh yang normal: anggota percakapan di tabel `conversation_members`. Kompromi yang kami sadari: kolom `interests` berisi kode dipisah koma demi sederhana, jadi itu belum 1NF murni. (lihat 6.7)
25. **Kapan memakai transaksi? Contoh di proyek?** Saat beberapa perintah harus berhasil semua atau batal semua. Contoh: hapus rencana, di mana pesan terkait dan rencananya dihapus dalam satu transaksi agar tidak ada yang setengah terhapus. (lihat 6.8, 7.3)

#### E. Keamanan, tim, dan pengujian
26. **Apa itu XSS dan bagaimana mencegahnya?** Penyisipan script lewat teks pengguna yang lalu dijalankan di browser orang lain. Dicegah dengan meng-escape teks pengguna dan memakai `textContent`. (lihat 8.2)
27. **Bagaimana mencegah brute force login?** Tabel `login_attempts` mencatat percobaan gagal. Lebih dari 5 kali dalam 10 menit untuk kombinasi akun dan IP yang sama, login ditolak dengan kode `THROTTLE`. Pesan error juga sengaja sama untuk user tidak ada dan password salah. (lihat 7.5, 8.1)
28. **Bagaimana kalian membagi kerja dan buktinya?** Tiga orang frontend dan dua backend dengan file yang jelas per orang, dikerjakan di cabang Git terpisah lalu digabung lewat Pull Request. Riwayat commit membuktikan kontribusi tiap anggota. (lihat 10)
29. **Bagaimana kalian menguji, dan apa keterbatasannya?** Checklist 72 uji manual (black box) memakai dua akun di dua browser, termasuk kasus batas seperti input `<script>` dan layar 360px. Keterbatasan: belum ada uji otomatis di MySQL asli, belum ada uji beban, dan belum ada uji tekan bersamaan. (lihat 11)
30. **Apa kekurangan aplikasi ini dan rencana pengembangan?** Kekurangan: polling boros dan ada jeda, belum ada upload foto, ruang 3D masih sederhana, belum di-hosting online, pengujian masih manual. Pengembangan: WebSocket, notifikasi, verifikasi email kampus, hosting, dan uji otomatis. Fitur Find My sengaja tidak dibuat demi privasi.

#### Pertanyaan jebakan yang sering muncul
* **"Coba ubah warna tombol ini sekarang."** Cari selector di `app.css`, ubah variabel warna atau nilai `background`, simpan, refresh. Latih di laptop sendiri sebelum hari presentasi.
* **"Tambah satu kolom di rencana, misal biaya."** Urutannya: tambah kolom di tabel (`ALTER TABLE plans ADD cost INT`), validasi di `plan_fields()`, masukkan ke INSERT dan UPDATE, tambah input di form dan `need()`, lalu tampilkan di kartu rencana. Hafalkan urutan ini, karena inilah yang diuji.
* **"Kalau database dipindah ke server lain, apa yang diubah?"** Hanya `config.php` (DSN, user, password).

### 13. Latihan kode dan kunci jawaban

Kerjakan sendiri dulu sebelum melihat kunci.

**Soal 1 (HTML).** Buat form login dengan dua field (ID dan password), pakai label yang benar, dan tombol.

**Kunci:**
```html
<form id="loginForm" novalidate>
  <label for="id">ID atau email</label>
  <input id="id" name="id" type="text" required autocomplete="username">
  <label for="pw">Password</label>
  <input id="pw" name="password" type="password" required autocomplete="current-password">
  <button type="submit">Masuk</button>
</form>
```

**Soal 2 (CSS).** Buat tiga kartu sejajar di layar lebar dan menumpuk di HP.

**Kunci:** lihat 3.8 (grid dengan `@media`).

**Soal 3 (JavaScript).** Saat form submit, tolak jika password kurang dari 8 karakter dan tampilkan pesan.

**Kunci:**
```javascript
form.addEventListener('submit', (e) => {
  e.preventDefault();
  const pw = form.querySelector('#pw');
  if (pw.value.length < 8) {
    pesan.textContent = 'Password minimal 8 karakter.';
    pw.focus();
    return;
  }
  // lanjut kirim
});
```

**Soal 4 (fetch).** Kirim `{title: 'Makan', place_name: 'Kantin'}` ke action `plan_create` dan tampilkan error bila gagal.

**Kunci:** lihat 4.4. Tambahkan `try { ... } catch (e) { pesan.textContent = e.message; }`.

**Soal 5 (SQL).** Tampilkan jumlah pesan per percakapan, urut dari yang terbanyak.

**Kunci:**
```sql
SELECT conv_id, COUNT(*) AS jumlah
FROM messages
GROUP BY conv_id
ORDER BY jumlah DESC;
```

**Soal 6 (SQL JOIN).** Tampilkan judul rencana beserta nama pembuatnya.

**Kunci:** lihat 6.5.

**Soal 7 (PHP).** Tulis fungsi yang mengembalikan true jika username hanya huruf kecil, angka, underscore dan panjang 3 sampai 20.

**Kunci:**
```php
function username_valid(string $u): bool
{
    return (bool) preg_match('/^[a-z0-9_]{3,20}$/', $u);
}
```

**Soal 8 (PDO).** Ambil satu pengguna berdasarkan username dengan aman.

**Kunci:**
```php
$u = row('SELECT id, name FROM users WHERE username = ?', [$username]);
if (!$u) {
    respond_error('Pengguna tidak ditemukan.', 404, 'NOTFOUND');
}
```

**Soal 9 (keamanan).** Apa yang salah dari kode ini?
```php
$sql = "DELETE FROM plans WHERE id = " . $_POST['id'];
run($sql);
```
**Kunci:** (1) rentan SQL injection karena input ditempel ke SQL, seharusnya `run('DELETE FROM plans WHERE id = ?', [$id]);` (2) tidak ada cek login; (3) tidak ada cek bahwa pengguna pembuat rencana (IDOR).

**Soal 10 (tambah fitur).** Tambahkan kolom "biaya" ke rencana. Sebutkan langkah dan file yang berubah.

**Kunci:** `schema.sql` atau `ALTER TABLE`, `plans.php` (`plan_fields`, INSERT, UPDATE), `app.js` (form, `need()`, kartu), uji, perbarui dokumentasi.

### 14. Contekan cepat dan jadwal belajar

#### 14.1 Contekan

| Topik | Intinya |
| :--- | :--- |
| **Frontend vs backend** | Browser vs server, backend yang menjaga keamanan |
| **Semantik** | `main`, `nav`, `section`, `aside`, `time`, `dialog` |
| **Flex vs grid** | Satu dimensi vs dua dimensi |
| **Responsif** | `viewport`, `@media`, satuan relatif |
| **DOM** | `querySelector`, `textContent`, `addEventListener` |
| **Async** | `fetch`, `await`, `try/catch` |
| **Validasi** | Klien untuk kenyamanan, server untuk keamanan |
| **PDO** | `prepare` dan `execute` dengan `?` |
| **Password** | `password_hash` dan `password_verify` |
| **Sesi** | Cookie berisi ID sesi, `session_regenerate_id` |
| **SQLi** | Cegah dengan prepared statement |
| **XSS** | Cegah dengan escape dan `textContent` |
| **CSRF** | `SameSite` dan header wajib |
| **CRUD** | Login, validasi, hak akses, query, balasan |
| **FK** | Menjaga relasi, `CASCADE` hapus turunan |
| **Index** | Cepat baca, sedikit lebih lambat tulis |
| **Transaksi** | Semua berhasil atau batal semua |

#### 14.2 Jadwal belajar 7 hari

| Hari | Fokus |
| :--- | :--- |
| **1** | Bagian 1 sampai 3, praktik buat form dan kartu responsif |
| **2** | Bagian 4, praktik soal 3 dan 4 |
| **3** | Bagian 5 dan 6, praktik soal 5 sampai 7 |
| **4** | Bagian 7, telusuri satu alur CRUD dari klik sampai database, praktik soal 8 |
| **5** | Bagian 8, praktik soal 9, coba serangan sederhana di laptop sendiri |
| **6** | Bagian 9 sampai 11, baca ulang bagian kodemu sendiri |
| **7** | Latihan 30 pertanyaan: saling bertanya antar anggota tim, dan latih menjelaskan bagian orang lain |

**Kunci kelulusan tanya jawab:** bukan menghafal jawaban di atas, tapi bisa menelusuri satu alur lengkap dari klik sampai database dan balik lagi, dengan kata-katamu sendiri.