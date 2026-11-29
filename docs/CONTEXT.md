# NutriCare — Konteks Proyek (TEKBER FP)

Ringkasan dari grup WhatsApp "TEKBER FP" (2 Nov – 21 Nov 2026). Dokumen ini untuk orientasi cepat anggota & AI agent.

## Ide
**NutriCare**: aplikasi untuk mahasiswa ITS memantau gizi. Fitur inti:
- Tracking asupan nutrisi harian
- Info kandungan gizi makanan di Kantin Pusat ITS
- Konsultasi langsung dengan ahli gizi

Ide dari Azizah. Sudah ada prototipe/PRD yang dipakai kelompok Hilman (minta PRD ke Hilman, lihat Figma). Desain Figma dari kelompok lain (bukan buatan kita) — kita yang mengembangkan jadi aplikasi.

## Tech stack (ketentuan asisten)
- **Flutter** (Dart) — mobile app
- **Supabase** (BaaS, open source) via `supabase_flutter: ^2.0.0`
- Init: `Supabase.initialize(url:, publishableKey: 'sb_publishable_...')` — URL & publishable key harus dicek lagi
- "Engine Tic Ai" (catatan asisten, belum jelas maksudnya — tanyakan ke asisten)
- Verifikasi user: email asli (kode/link). Input user harus email beneran.
- UI = bisa edit data (CRUD). Buat database, ERD, dan konek Dart/Flutter.
- Profil bisa dihapus / diedit.

## Aturan penilaian (dari tugas asisten)
- Logbook spreadsheet (1 sheet untuk week 11–14), semua anggota wajib isi, akses jangan restricted, submit ulang link tiap week.
- Telat submit = −10 poin.
- Presentasi week 12 memakai laporan/proposal; kelompok yang idenya mirip harus menjelaskan pembeda.

## Tim (kelompok 4 / "Kelompok semester 5")
Azizah/"Nana" (ide, PM), Fauzan/"zan", Faruq/"ruq" (user ini, ketua kelompok sebelumnya), Erfan/"Erpan", Gussat, Fairuz, Fabian (+ Dziky sudah keluar grup 21 Nov).

## Pembagian tugas (21 Nov 2026)
| Tugas | PIC | Deadline |
|---|---|---|
| GitHub repository | Fauzan / Faruq | 21 Nov 23:59 |
| Tentukan UI yang akan didevelop (5 halaman berisi CRUD) | Nana, Erpan | 21 Nov 20:00 |
| Develop UI | Fauzan, Fabian | Senin 23 Nov 12:00 |
| Database (Supabase) | Faruq, Erpan | Minggu 22 Nov 23:59 |
| ERD | Nana, Gussat, Fairuz | 21 Nov 23:59 |

## Link
Link Figma, proposal, logbook, PRD, dan catatan asisten ada di chat grup (sengaja tidak dimasukkan ke repo public).

## Catatan lama (bukan FP): proyek OpenCV "Kulkas Kejujuran" (Smart Prevent Theft) — tidak berhubungan dengan NutriCare.
