# Pengujian manual

Jalankan tiap baris, centang kalau hasilnya sesuai. Pakai dua browser (atau satu biasa dan satu jendela incognito) supaya bisa jadi dua pengguna: **A** dan **B**.

## Akun

| No | Langkah | Hasil yang diharapkan | OK |
|----|---------|-----------------------|----|
| 1 | Daftar dengan semua kolom benar | Masuk ke aplikasi, muncul pilihan avatar | |
| 2 | Daftar dengan ID `ab` (2 huruf) | Pesan "ID ... 3-20 karakter", kolom ID disorot, tidak ada request ke server | |
| 3 | Daftar dengan password 5 huruf | Pesan "Password 8 sampai 72 karakter" | |
| 4 | Daftar dengan email tanpa `@` | Pesan format email | |
| 5 | Daftar dengan ID yang sudah dipakai | Pesan "ID itu sudah dipakai" | |
| 6 | Login dengan password salah 5 kali | Percobaan ke-6 ditolak "Terlalu banyak percobaan" | |
| 7 | Login benar, tutup tab, buka lagi | Masih login | |
| 8 | Profil, tekan Keluar | Kembali ke layar login | |

## Teman dan minat

| No | Langkah | Hasil yang diharapkan | OK |
|----|---------|-----------------------|----|
| 9 | A buka Teman, ketik ID B | B muncul di hasil | |
| 10 | A tekan Tambah pada B | Tombol jadi Batalkan | |
| 11 | B buka Teman | Ada di Permintaan masuk, tekan Terima | |
| 12 | Kedua sisi | Saling muncul di Teman kamu | |
| 13 | A pilih filter Fakultas di bawah kotak cari | Hasil tersaring sesuai fakultas, rekomendasi turun di bawah hasil | |
| 14 | Profil, pilih 6 minat lalu Simpan | Pesan "Pilih maksimal 5 minat" | |
| 15 | Pilih 3 minat, Simpan | Tersimpan, muncul di kartu orang lain | |
| 16 | Minat yang sama dengan akunmu | Chip minat itu berwarna hijau muda | |

## Chat dan grup

| No | Langkah | Hasil yang diharapkan | OK |
|----|---------|-----------------------|----|
| 17 | A buka chat dengan B yang masih kosong | Muncul 2-3 kalimat pembuka | |
| 18 | Klik salah satu pembuka | Kolom pesan terisi, belum terkirim | |
| 19 | Kirim pesan | Muncul di A, di B muncul dalam beberapa detik | |
| 20 | A buat grup, undang B | Grup muncul di daftar B | |
| 21 | Salin kode grup, pengguna C memakai Gabung | C masuk grup | |
| 22 | C keluar dari grup | Ada pesan sistem "C keluar" | |
| 23 | Kirim pesan 1000+ karakter | Dibatasi 1000 | |

## Rencana ketemu (CRUD)

| No | Langkah | Hasil yang diharapkan | OK |
|----|---------|-----------------------|----|
| 24 | Create: buat rencana dengan tanggal besok | Kartu rencana muncul di chat dan di tab Rencana mendatang (ikon jadwal) | |
| 25 | Create: tanggal kemarin | Ditolak "Waktunya sudah lewat" | |
| 26 | Create: judul kosong | Pesan wajib isi judul | |
| 27 | Read: B buka ikon jadwal di chat, tab Rencana mendatang | Rencana dari A terlihat | |
| 28 | RSVP: B tekan Ikut | Angka Ikut bertambah, nama B tampil | |
| 29 | Update: A ubah judul rencana | Judul berubah di kedua sisi | |
| 30 | Update: B coba ubah rencana A | Tombol ubah tidak ada, server menolak kalau dipaksa | |
| 31 | Delete: A hapus rencana, konfirmasi | Hilang dari chat dan daftar rencana | |

## Ruang 3D

| No | Langkah | Hasil yang diharapkan | OK |
|----|---------|-----------------------|----|
| 32 | Buka ikon ruang di chat grup | Ruang kecil grup muncul, avatar bisa digerakkan | |
| 33 | B juga membuka ruang yang sama | Avatar B terlihat di layar A | |
| 34 | Tekan Esc | Ruang tertutup | |

## Badge dan saran

| No | Langkah | Hasil yang diharapkan | OK |
|----|---------|-----------------------|----|
| 35 | Buka Profil tanpa teman | Badge: "Belum ada badge" | |
| 36 | Punya teman dari 1 fakultas lain | Badge: "Kenalan Baru", ada petunjuk badge berikutnya | |
| 37 | Buka Teman, lihat Disarankan buatmu | Orang dengan minat sama di urutan atas, teman lama tidak muncul | |
| 38 | Tekan Tambah pada satu saran | Orang itu hilang dari daftar saran | |
| 39 | Buka ruang 3D dari chat | Menu Map terbuka: kampus UPNVJ dengan gedung, kantin, perpustakaan, lapangan, taman | |

## Tampilan dan keamanan

| No | Langkah | Hasil yang diharapkan | OK |
|----|---------|-----------------------|----|
| 40 | Buka di lebar HP (390 px) | Menu pindah ke bawah, tidak ada scroll samping | |
| 41 | Tekan Tab berulang | Fokus selalu terlihat | |
| 42 | Kirim pesan `<b>halo</b>` | Tampil sebagai teks apa adanya, tidak menebalkan | |
| 43 | Buka `http://localhost:8000/backend/api/lib/core.php` | 404, isi kode tidak terbaca | |
| 44 | Buka `.../backend/api/index.php?action=me` di address bar | Balasan "Metode tidak diizinkan" | |

## Revisi tim frontend (Desember)

| No | Langkah | Hasil yang diharapkan | OK |
|----|---------|-----------------------|----|
| 45 | Daftar dengan UKM, KSM, dan Ormawa terisi | Tersimpan, tampil di profil | |
| 46 | Daftar dengan kolom organisasi dikosongkan | Tetap berhasil (opsional) | |
| 47 | Chat: ketik nama teman di kotak cari | Hanya teman yang cocok yang tampil; klik membuka chat pribadi | |
| 48 | Chat: ketik nama orang yang belum jadi teman | Tidak muncul | |
| 49 | Klik nama teman atau nama grup di atas chat | Info muncul (profil atau daftar anggota dan kode) | |
| 50 | Klik ikon jadwal di chat, tab Buat rencana | Form rencana sama seperti sebelumnya | |
| 51 | Teman: ketik nama, pilih filter angkatan dan minat | Hasil tampil di bawah kotak cari, rekomendasi turun | |
| 52 | Teman: filter UKM dengan sebagian nama | Hanya yang UKM-nya mengandung kata itu | |
| 53 | Teman: kosongkan semua kolom | Rekomendasi tampil kembali | |
| 54 | B kirim permintaan teman ke A | Lonceng A berangka 1, dropdown berisi permintaan dengan tombol Terima dan Tolak | |
| 55 | A terima, lalu buka lonceng B | Ada aktivitas "menerima permintaan pertemananmu" | |
| 56 | Klik Selengkapnya di dropdown lonceng | Laman notifikasi penuh terbuka, angka lonceng hilang | |
| 57 | Klik Lihat Teman | Laman daftar teman terbuka, isinya hanya yang sudah berteman | |
| 58 | Profil: klik ikon edit, ubah bio, Simpan | Kolom terbuka hanya setelah klik edit, tersimpan setelah Simpan | |
| 59 | Profil: klik edit lalu Batal | Isian kembali seperti semula | |
| 60 | Map: masuk, jalan ke area kantin, tekan tombol aktivitas | Avatar makan; pengguna lain melihatnya | |
| 61 | Map: dua akun masuk bersamaan | Kedua avatar terlihat satu sama lain, ketuk avatar membuka profil | |
| 62 | Map: pindah ke tab Chat lalu kembali | Avatar tidak dobel, tidak ada error di Console | |
| 63 | Buka Teman di HP lebar 360 px dan klik lonceng | Dropdown selebar layar, tidak terpotong, tombol Terima dan Tolak terlihat | |
| 64 | Di halaman Teman, lihat samping lonceng | Tombol Lihat Teman ada di samping lonceng, berisi jumlah teman | |
| 65 | Buka Lihat Teman atau Notifikasi | Tombol kembali ada di kiri atas | |
| 66 | A terima permintaan B, B tetap di halaman Teman | Dalam sekitar 9 detik B dapat pesan "menerima permintaan pertemananmu", angka Lihat Teman bertambah | |
| 67 | Kartu teman yang punya teman beda fakultas | Ada chip badge (mis. Kenalan Baru) | |
| 68 | Editor avatar, daftar pilihan Rambut | Tidak ada pilihan Hijab | |
| 69 | Ruang grup di HP, ketuk kolom ketik hingga keyboard muncul | Kolom ketik dan tombol kirim tetap terlihat, pesan terkirim dan muncul di atas avatar | |
| 70 | Map: jalan ke sudut paling jauh | Lantai tetap tergambar sampai tepi | |
| 71 | Map: A ketik pesan di kolom bawah | Pesan muncul di atas avatar A dan di log B | |
| 72 | Map: kirim dua pesan dalam satu detik | Muncul pesan "Pelan-pelan" | |
| 73 | Daftar atau edit profil dengan UKM "Paduan Suara, Futsal" | Tersimpan dua item, tampil sebagai dua chip di profil | |
| 74 | A terima permintaan B | Nama B langsung muncul di daftar chat A, dan nama A di daftar chat B tanpa perlu cari | |
| 75 | Buka profil orang lain | Kotak badge tampil (walau "Belum ada badge") dengan tiga tingkatan | |
| 76 | Map: jalan di atas jalur paving dan lapangan | Avatar tidak tenggelam atau tertutup | |
| 77 | Kartu rencana di chat grup, di HP 360 px | Header berwarna, judul, waktu, tempat, tombol Ikut dan Ga bisa rapi, tidak terpotong | |
| 78 | Ruang grup: lihat tengah gedung | Pintu cokelat di tengah dinding kelihatan, tidak tertutup dinding | |
| 79 | Profil sendiri dan profil orang lain | Kartu badge: medali, nama badge, bar kemajuan (profil sendiri), tiga medali tingkatan yang belum dicapai abu-abu | |
