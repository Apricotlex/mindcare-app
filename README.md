# MindCare

**Aplikasi Mobile Skrining Kesehatan Mental dan Konsultasi Psikolog Berbasis Flutter dan Laravel**

| | |
|---|---|
| **Nama** | Arvy Revaldy Sevptarius Tarigan |
| **NIM** | 24051214227 |
| **Program Studi** | S1 Sistem Informasi, Fakultas Teknik, Universitas Negeri Surabaya |
| **Mata Kuliah** | Pemrograman Aplikasi Bergerak |
| **Jenis Tugas** | Proyek Akhir (pengganti UAS), individu |

## Judul

Rancang Bangun Aplikasi Mobile MindCare untuk Skrining Kesehatan Mental dan Konsultasi Psikolog Berbasis Flutter dan Laravel

## Deskripsi

MindCare adalah aplikasi mobile yang membantu pengguna, khususnya Generasi Z, melakukan skrining kesehatan mental secara mandiri lalu terhubung dengan psikolog profesional. Alur utamanya: pengguna mengisi skrining, melihat skor dan rekomendasi, mencari psikolog, menjadwalkan konsultasi, lalu berkonsultasi lewat chat atau video call dengan batas sesi gratis. Sesi dapat diperpanjang melalui simulasi pembayaran QRIS.

Aplikasi ini memiliki business logic yang tidak sebatas CRUD:

- **Skoring otomatis** di sisi API (rentang 10–50, tiga kategori tingkat keparahan).
- **Manajemen sesi pengguna** yang dinamis di seluruh halaman.
- **Timer sesi gratis** dengan penguncian input saat waktu habis.
- **Perhitungan biaya perpanjangan** dinamis (50% dari harga psikolog).
- **Alur konsultasi end-to-end**: skrining → psikolog → jadwal → chat/video call → perpanjangan.

## Abstrak

Kesehatan mental merupakan aspek penting dalam kehidupan, khususnya bagi Generasi Z yang menghadapi tekanan sosial, akademik, dan lingkungan. Namun, stigma masyarakat, keterbatasan akses layanan, serta kekhawatiran terhadap kerahasiaan informasi pribadi masih menjadi hambatan dalam memperoleh bantuan profesional. Penelitian ini bertujuan merancang dan membangun MindCare, aplikasi mobile skrining kesehatan mental dan konsultasi psikolog berbasis Flutter. Aplikasi menyediakan skrining mandiri tiga kategori (Stres Akademik, Kecemasan, Depresi) dengan masing-masing 10 pertanyaan berskala lima opsi, pencarian psikolog beserta profil (foto, rating, harga, pengalaman), penjadwalan konsultasi, layanan chat dan video call dengan batas sesi gratis, serta perpanjangan berbayar melalui simulasi pembayaran QRIS. Sistem dibangun dengan arsitektur three-tier: Flutter sebagai frontend, Laravel sebagai REST API, dan MySQL sebagai basis data relasional, menggunakan metode Extreme Programming (XP). Hasil pengujian Black Box menunjukkan bahwa logika bisnis skoring otomatis, manajemen sesi pengguna, timer sesi, dan perhitungan biaya perpanjangan berjalan sesuai spesifikasi.

**Kata kunci:** Kesehatan Mental, Skrining, Konsultasi Psikolog, Flutter, Laravel, REST API, Extreme Programming

## Fitur

- Register dan login dengan manajemen sesi pengguna
- Skrining mandiri: Stres Akademik, Kecemasan, Depresi (10 pertanyaan per kategori, 5 opsi jawaban)
- Halaman hasil: skor, analisis, dan rekomendasi tindakan
- Daftar psikolog (foto, spesialisasi, pengalaman, rating, harga)
- Penjadwalan konsultasi (tanggal, jam, metode Chat atau Video Call)
- Chat dengan timer sesi gratis 5 menit
- Video call (simulasi antarmuka) dengan timer sesi gratis
- Perpanjangan sesi melalui simulasi pembayaran QRIS
- Riwayat skrining per pengguna
- Profil pengguna yang dapat diedit

### Kategori hasil skrining

| Skor total | Kategori |
|---|---|
| < 25 | Ringan |
| 25–37 | Sedang |
| ≥ 38 | Berat |

> Skrining ini adalah alat penapisan awal, **bukan alat diagnosis**. Ambang skor ditetapkan oleh peneliti dan belum divalidasi secara klinis.

## Teknologi

| Lapisan | Teknologi |
|---|---|
| Frontend | Flutter (Dart) |
| Backend | Laravel (REST API) |
| Database | MySQL |
| Metode pengembangan | Extreme Programming (XP) |
| Pengujian | Black Box Testing |

Arsitektur **three-tier**: aplikasi mobile tidak mengakses database secara langsung, hanya melalui REST API yang berdiri sendiri.

## Struktur Repositori

```
mindcare-app/
├── frontend/    # Aplikasi Flutter (UI, state, pemanggilan API)
├── api/         # Laravel REST API (routes, controller, business logic)
└── database/    # Skema dan data awal MySQL
```

## Basis Data

Tabel utama pada database `db_mindcare`: `users`, `questions`, `assessments`, `messages`, `bookings`, `schedules`. Diagram arsitektur dan ERD ada di artikel ilmiah.

## Cara Menjalankan

> Sesuaikan perintah dan nama file dengan isi repo kamu.

### 1. Database

```bash
mysql -u root -p -e "CREATE DATABASE db_mindcare;"
mysql -u root -p db_mindcare < database/[nama-file].sql
```

### 2. API (Laravel)

```bash
cd api
composer install
cp .env.example .env        # atur DB_DATABASE=db_mindcare, DB_USERNAME, DB_PASSWORD
php artisan key:generate
php artisan serve           # default: http://127.0.0.1:8000
```

### 3. Frontend (Flutter)

```bash
cd frontend
flutter pub get
flutter run
```

Atur alamat base URL API di aplikasi Flutter (emulator Android memakai `http://10.0.2.2:8000`, bukan `127.0.0.1`).

## Endpoint Utama

| Endpoint | Fungsi |
|---|---|
| `/api/psychologists` | Daftar psikolog |
| [isi endpoint lain] | Autentikasi, skrining, chat, booking, profil |

## Pengujian

Black Box Testing mencakup login, register, skrining (termasuk uji nilai batas skor 24, 25, 37, 38), riwayat, edit profil, chat, timer sesi, dan pembayaran QRIS. Detail ada di artikel ilmiah.

## Keterbatasan

- Video call dan pembayaran QRIS masih berupa simulasi.
- Pengamanan REST API berbasis token (misalnya JWT) direncanakan sebagai pengembangan selanjutnya.
- Instrumen skrining belum divalidasi dengan instrumen baku.

## Artikel dan Video

- Artikel ilmiah (format JEISBI): [tautan]
- Video presentasi: [tautan YouTube]
