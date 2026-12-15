-- ============================================================
-- Seed NutriCare 2.0 untuk Supabase CLOUD (data presentasi).
-- Hanya MENAMBAH data, tidak menghapus apa pun. Berhenti kalau
-- seed ini sudah pernah dijalankan (cek akun raka@demo.local).
-- Beda dengan seed.sql (lokal): role akun ada di raw_app_meta_data
-- karena handle_new_user di cloud membaca dari sana.
-- Kata sandi semua akun demo: demo-nutricare-123
--   raka  11111111-... mahasiswa    lain  22222222-... mahasiswa
--   sari  33333333-... ahli gizi    dimas 44444444-... ahli gizi
-- foto_url diisi dari bucket Storage (lihat scripts/upload_storage_cloud.ps1).
-- ============================================================

do $$
begin
  if exists (select 1 from auth.users where email = 'raka@demo.local') then
    raise exception 'Seed cloud sudah pernah dijalankan (raka@demo.local ada).';
  end if;
end $$;

create extension if not exists pgcrypto with schema extensions;

-- 1. Akun -------------------------------------------------------
insert into auth.users (
  instance_id, id, aud, role, email, encrypted_password,
  email_confirmed_at, created_at, updated_at,
  raw_app_meta_data, raw_user_meta_data,
  confirmation_token, recovery_token, email_change_token_new, email_change
) values
  ('00000000-0000-0000-0000-000000000000', '11111111-1111-1111-1111-111111111111',
   'authenticated', 'authenticated', 'raka@demo.local',
   extensions.crypt('demo-nutricare-123', extensions.gen_salt('bf')),
   now(), now() - interval '30 days', now(),
   '{"provider":"email","providers":["email"],"role":"mahasiswa"}',
   '{"nama_lengkap":"Raka Adiputra","nrp":"5026241001"}', '', '', '', ''),
  ('00000000-0000-0000-0000-000000000000', '22222222-2222-2222-2222-222222222222',
   'authenticated', 'authenticated', 'lain@demo.local',
   extensions.crypt('demo-nutricare-123', extensions.gen_salt('bf')),
   now(), now() - interval '28 days', now(),
   '{"provider":"email","providers":["email"],"role":"mahasiswa"}',
   '{"nama_lengkap":"Nadia Rahma","nrp":"5026241002"}', '', '', '', ''),
  ('00000000-0000-0000-0000-000000000000', '33333333-3333-3333-3333-333333333333',
   'authenticated', 'authenticated', 'sari@demo.local',
   extensions.crypt('demo-nutricare-123', extensions.gen_salt('bf')),
   now(), now() - interval '90 days', now(),
   '{"provider":"email","providers":["email"],"role":"ahli_gizi"}',
   '{"nama_lengkap":"dr. Sari Wulandari"}', '', '', '', ''),
  ('00000000-0000-0000-0000-000000000000', '44444444-4444-4444-4444-444444444444',
   'authenticated', 'authenticated', 'dimas@demo.local',
   extensions.crypt('demo-nutricare-123', extensions.gen_salt('bf')),
   now(), now() - interval '80 days', now(),
   '{"provider":"email","providers":["email"],"role":"ahli_gizi"}',
   '{"nama_lengkap":"Dimas Pratama"}', '', '', '', '');

insert into auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
select gen_random_uuid(), u.id, u.id::text,
       jsonb_build_object('sub', u.id::text, 'email', u.email, 'email_verified', true, 'phone_verified', false),
       'email', now(), now(), now()
from auth.users u
where u.email in ('raka@demo.local','lain@demo.local','sari@demo.local','dimas@demo.local');

-- 2. Profil -----------------------------------------------------
update public.mahasiswa set
  prodi = 'S1 Sistem Informasi', angkatan = 2024, tanggal_lahir = date '2005-04-12',
  jenis_kelamin = 'L', tinggi_cm = 172.0, berat_kg = 65.0,
  tingkat_aktivitas = 'sedang', faktor_aktivitas = 1.375,
  target_kalori = 2300, target_karbo_g = 316, target_protein_g = 86, target_lemak_g = 77,
  persetujuan_data_at = now() - interval '30 days', data_tubuh_updated_at = now() - interval '3 days'
where id = '11111111-1111-1111-1111-111111111111';

update public.mahasiswa set
  prodi = 'S1 Teknik Informatika', angkatan = 2024, tanggal_lahir = date '2005-09-21',
  jenis_kelamin = 'P', tinggi_cm = 160.0, berat_kg = 52.0,
  tingkat_aktivitas = 'ringan', faktor_aktivitas = 1.2,
  target_kalori = 2000, target_karbo_g = 275, target_protein_g = 75, target_lemak_g = 67,
  persetujuan_data_at = now() - interval '28 days', data_tubuh_updated_at = now() - interval '10 days'
where id = '22222222-2222-2222-2222-222222222222';

update public.ahli_gizi set
  gelar = 'Sp.GK', bidang_utama = 'Klinis & dietetik',
  instansi = 'RS Pendidikan Unair / Mitra gizi ITS',
  no_sip = 'SIP-5083-ITS-2024', sip_terverifikasi = true, pengalaman_tahun = 8, rating = 4.9
where id = '33333333-3333-3333-3333-333333333333';

update public.ahli_gizi set
  gelar = 'S.Gz, M.Gizi', bidang_utama = 'Gizi olahraga & alergi',
  instansi = 'Mitra gizi ITS',
  no_sip = 'SIP-5122-ITS-2025', sip_terverifikasi = true, pengalaman_tahun = 5, rating = 4.8
where id = '44444444-4444-4444-4444-444444444444';

update public.profiles set foto_url = 'https://wcftlyslgkyqhmdbijfu.supabase.co/storage/v1/object/public/ahli-gizi-foto/ahli_sari.jpg'
where id = '33333333-3333-3333-3333-333333333333';
update public.profiles set foto_url = 'https://wcftlyslgkyqhmdbijfu.supabase.co/storage/v1/object/public/ahli-gizi-foto/ahli_dimas.jpg'
where id = '44444444-4444-4444-4444-444444444444';

insert into public.keahlian_ahli_gizi (ahli_gizi_id, nama) values
  ('33333333-3333-3333-3333-333333333333', 'Gizi klinik'),
  ('33333333-3333-3333-3333-333333333333', 'Manajemen alergi'),
  ('33333333-3333-3333-3333-333333333333', 'Diet seimbang mahasiswa'),
  ('44444444-4444-4444-4444-444444444444', 'Gizi olahraga'),
  ('44444444-4444-4444-4444-444444444444', 'Manajemen berat badan'),
  ('44444444-4444-4444-4444-444444444444', 'Alergi makanan');

-- 3. Alergen & preferensi ---------------------------------------
insert into public.alergen (nama, tampil_di_biodata) values
  ('Kacang tanah', true), ('Kacang pohon (mete)', true), ('Susu / laktosa', true),
  ('Seafood', true), ('Gluten', true), ('Telur', true)
on conflict (nama) do nothing;

insert into public.user_alergi (mahasiswa_id, alergen_id)
select '11111111-1111-1111-1111-111111111111', a.id from public.alergen a where a.nama = 'Kacang tanah';
insert into public.user_alergi (mahasiswa_id, alergen_id)
select '22222222-2222-2222-2222-222222222222', a.id from public.alergen a where a.nama in ('Susu / laktosa','Seafood');

insert into public.pengingat_gizi (mahasiswa_id, jenis, judul, jam, is_aktif) values
  ('11111111-1111-1111-1111-111111111111', 'sarapan', 'Sarapan & energi pagi', '07:30', true),
  ('11111111-1111-1111-1111-111111111111', 'makan_siang', 'Jangan lewat makan siang', '12:30', true),
  ('11111111-1111-1111-1111-111111111111', 'evaluasi_malam', 'Evaluasi makan hari ini', '20:00', false);

-- 4. Stan & menu ------------------------------------------------
insert into public.stan (nama, nama_penjual, lokasi_kantin, blok, nomor_stan, jam_buka, jam_tutup, grade_higienitas, tanggal_audit) values
  ('Depot Bu Nanik', 'Bu Nanik', 'Kantin Pusat', 'Blok A', '12', '07:00', '16:00', 'A', current_date - 40),
  ('Depot Bu Siti', 'Bu Siti', 'Kantin Pusat', 'Blok A', '14', '07:00', '15:00', 'A', current_date - 40),
  ('Warung Cak Har', 'Cak Har', 'Kantin Elektro', 'Blok B', '03', '07:30', '15:00', 'B', current_date - 55),
  ('Depot Bu Tin', 'Bu Tin', 'Kantin Informatika', 'Blok C', '07', '06:30', '14:00', 'A', current_date - 25),
  ('Depot Mantap', 'Bang Mantap', 'Kantin Pusat', 'Blok B', '21', '07:00', '15:00', 'B', current_date - 60);

with m(stan, nama, deskripsi, kategori, harga, kalori, karbo, protein, lemak, serat, komposisi, foto) as (values
  ('Depot Bu Siti','Ayam Bakar Madu Bu Siti','Ayam bakar bumbu madu dengan nasi hangat dan lalapan.','makan_siang',18000,480,45,32,14,3.0,E'Nasi putih\nAyam bakar bumbu madu\nLalapan timun & kubis','ayam_bakar.jpg'),
  ('Depot Bu Siti','Nasi Telur Dadar Sayur Bening','Telur dadar tebal dengan sayur bening dan nasi.','sarapan',10000,390,50,16,13,3.5,E'Nasi putih\nTelur dadar\nSayur bening bayam','telur_dadar.jpg'),
  ('Warung Cak Har','Soto Ayam Lamongan Cak Har','Soto ayam kuah bening dengan koya, telur, dan nasi.','makan_siang',16000,380,35,24,12,2.5,E'Nasi putih\nSoto ayam kuah bening\nTelur rebus\nKoya','soto.jpg'),
  ('Warung Cak Har','Bubur Ayam Komplit','Bubur ayam suwir dengan cakwe, kerupuk, dan telur puyuh.','sarapan',12000,340,52,15,8,1.5,E'Bubur nasi\nAyam suwir\nCakwe\nTelur puyuh','bubur_ayam.jpg'),
  ('Depot Bu Tin','Nasi Pecel Madiun Bu Tin','Nasi pecel sayur dengan sambal kacang kental.','semua',12000,460,62,14,16,5.0,E'Nasi putih\nSayur pecel\nSambal kacang\nRempeyek','pecel.jpg'),
  ('Depot Bu Tin','Pepes Tahu Tempe','Pepes tahu dan tempe bumbu kemangi, rendah lemak jenuh.','makan_siang',9000,260,22,18,10,4.0,E'Tahu\nTempe\nDaun kemangi\nBumbu pepes','pepes_tahu.jpg'),
  ('Depot Mantap','Bandeng Sambal Matah','Ikan bandeng goreng dengan sambal matah dan nasi.','makan_malam',20000,410,30,28,16,2.0,E'Nasi putih\nIkan bandeng goreng\nSambal matah','bandeng.jpg'),
  ('Depot Mantap','Gado-Gado Telur & Tahu Mantap','Gado-gado dengan telur, tahu, dan saus kacang.','semua',13000,385,42,18,16,6.2,E'Lontong\nSayur rebus\nTelur rebus\nTahu\nSaus kacang','gado_gado.jpg'),
  ('Depot Bu Nanik','Rawon Daging Bu Nanik','Rawon daging sapi kuah kluwek dengan tauge dan nasi.','makan_siang',22000,520,48,34,20,2.5,E'Nasi putih\nDaging sapi\nKuah kluwek\nTauge','rawon.jpg'),
  ('Depot Bu Nanik','Tempe Penyet Sayur Asem','Tempe penyet sambal dengan sayur asem segar.','makan_malam',11000,330,44,14,11,6.0,E'Nasi putih\nTempe penyet\nSayur asem','tempe_penyet.jpg')
)
insert into public.menus (stan_id, nama, deskripsi, kategori, harga, porsi, kalori, karbo_g, protein_g, lemak_g, serat_g, komposisi, foto_url, created_by)
select s.id, m.nama, m.deskripsi, m.kategori, m.harga, 'Porsi normal', m.kalori, m.karbo, m.protein, m.lemak, m.serat, m.komposisi,
       'https://wcftlyslgkyqhmdbijfu.supabase.co/storage/v1/object/public/menu-foto/' || m.foto,
       '33333333-3333-3333-3333-333333333333'
from m join public.stan s on s.nama = m.stan;

insert into public.menu_alergen (menu_id, alergen_id, keterangan)
select m.id, a.id, v.ket
from (values
  ('Nasi Pecel Madiun Bu Tin','Kacang tanah','Bumbu sambal kacang kental'),
  ('Gado-Gado Telur & Tahu Mantap','Kacang tanah','Saus kacang'),
  ('Gado-Gado Telur & Tahu Mantap','Telur','Telur rebus'),
  ('Bandeng Sambal Matah','Seafood','Ikan bandeng'),
  ('Nasi Telur Dadar Sayur Bening','Telur','Telur dadar'),
  ('Bubur Ayam Komplit','Telur','Telur puyuh'),
  ('Bubur Ayam Komplit','Gluten','Cakwe')
) v(menu, alergen, ket)
join public.menus m on m.nama = v.menu
join public.alergen a on a.nama = v.alergen;

insert into public.menu_opsi_pesan (menu_id, label, alergen_id)
select m.id, v.label, a.id
from (values
  ('Gado-Gado Telur & Tahu Mantap','Saus Kacang Dipisah Sendiri','Kacang tanah'),
  ('Gado-Gado Telur & Tahu Mantap','Tanpa Telur','Telur'),
  ('Gado-Gado Telur & Tahu Mantap','Kuah Bening Dipisah',null),
  ('Nasi Pecel Madiun Bu Tin','Sambal Kacang Dipisah Sendiri','Kacang tanah'),
  ('Soto Ayam Lamongan Cak Har','Tanpa Koya',null)
) v(menu, label, alergen)
join public.menus m on m.nama = v.menu
left join public.alergen a on a.nama = v.alergen;

insert into public.menu_ratings (menu_id, mahasiswa_id, rating, ulasan)
select m.id, u.id::uuid, v.rating, v.ulasan
from (values
  ('Ayam Bakar Madu Bu Siti','22222222-2222-2222-2222-222222222222',4,'Ayamnya empuk, bumbu meresap.'),
  ('Ayam Bakar Madu Bu Siti','11111111-1111-1111-1111-111111111111',5,'Porsi pas, lalapan segar.'),
  ('Soto Ayam Lamongan Cak Har','11111111-1111-1111-1111-111111111111',5,'Kuahnya bener, porsi pas.'),
  ('Soto Ayam Lamongan Cak Har','22222222-2222-2222-2222-222222222222',4,'Enak, koyanya bisa dipisah.'),
  ('Nasi Pecel Madiun Bu Tin','22222222-2222-2222-2222-222222222222',4,'Sayurnya banyak dan murah.'),
  ('Bandeng Sambal Matah','11111111-1111-1111-1111-111111111111',4,'Sambal matahnya segar.'),
  ('Rawon Daging Bu Nanik','11111111-1111-1111-1111-111111111111',5,'Dagingnya banyak, kuah pekat.')
) v(menu, mhs, rating, ulasan)
join public.menus m on m.nama = v.menu
join (select id::text id from public.mahasiswa) u on u.id = v.mhs;

-- 5. Food diary (hari ini + 3 hari ke belakang) ------------------
insert into public.food_diary (mahasiswa_id, tanggal, jam, waktu_makan, sumber, menu_id, nama_makanan, porsi, kalori, karbo_g, protein_g, lemak_g, catatan)
values
  ('11111111-1111-1111-1111-111111111111', current_date, '07:30', 'sarapan', 'manual', null, 'Oatmeal susu', 1, 320, 48, 12, 8, null),
  ('11111111-1111-1111-1111-111111111111', current_date - 1, '07:45', 'sarapan', 'manual', null, 'Roti telur', 1, 350, 38, 16, 14, null),
  ('11111111-1111-1111-1111-111111111111', current_date - 1, '19:30', 'makan_malam', 'manual', null, 'Nasi goreng ayam', 1, 560, 70, 22, 20, 'Porsi besar'),
  ('11111111-1111-1111-1111-111111111111', current_date - 2, '12:20', 'makan_siang', 'manual', null, 'Mie ayam bakso', 1, 610, 78, 24, 22, null);

insert into public.food_diary (mahasiswa_id, tanggal, jam, waktu_makan, sumber, menu_id, nama_makanan, porsi, kalori, karbo_g, protein_g, lemak_g, catatan)
select '11111111-1111-1111-1111-111111111111', current_date, '12:15', 'makan_siang', 'nutriplate', m.id, m.nama, 1, m.kalori, m.karbo_g, m.protein_g, m.lemak_g, 'Tanpa koya'
from public.menus m where m.nama = 'Soto Ayam Lamongan Cak Har';
insert into public.food_diary (mahasiswa_id, tanggal, jam, waktu_makan, sumber, menu_id, nama_makanan, porsi, kalori, karbo_g, protein_g, lemak_g)
select '11111111-1111-1111-1111-111111111111', current_date - 2, '07:40', 'sarapan', 'nutriplate', m.id, m.nama, 1, m.kalori, m.karbo_g, m.protein_g, m.lemak_g
from public.menus m where m.nama = 'Nasi Telur Dadar Sayur Bening';

-- 6. Jadwal ahli gizi -------------------------------------------
insert into public.jadwal_ahli_gizi (ahli_gizi_id, tanggal, sesi, jam_mulai, jam_selesai, platform)
select ag.a, current_date + g.d0, sl.s, sl.js, sl.je, sl.p
from (values ('33333333-3333-3333-3333-333333333333'::uuid), ('44444444-4444-4444-4444-444444444444'::uuid)) ag(a),
     generate_series(0, 6) g(d0),
     (values (1::smallint,'09:00'::time,'09:45'::time,'google_meet'),
             (2::smallint,'13:00'::time,'13:45'::time,'google_meet'),
             (3::smallint,'16:00'::time,'16:45'::time,'zoom')) sl(s, js, je, p);

-- riwayat (untuk resume)
insert into public.jadwal_ahli_gizi (ahli_gizi_id, tanggal, sesi, jam_mulai, jam_selesai, platform) values
  ('33333333-3333-3333-3333-333333333333', current_date - 7, 1, '09:00', '09:45', 'google_meet'),
  ('33333333-3333-3333-3333-333333333333', current_date - 1, 2, '13:00', '13:45', 'google_meet');

-- 7. Reservasi ----------------------------------------------------
insert into public.reservasi (mahasiswa_id, jadwal_id, status, topik, link_meeting)
select '22222222-2222-2222-2222-222222222222', j.id, 'terkonfirmasi',
       'Kontrol pola makan & alergi', 'https://meet.google.com/nutricare-demo'
from public.jadwal_ahli_gizi j
where j.ahli_gizi_id = '33333333-3333-3333-3333-333333333333' and j.tanggal = current_date + 1 and j.sesi = 2;

insert into public.reservasi (mahasiswa_id, jadwal_id, status, topik)
select '11111111-1111-1111-1111-111111111111', j.id, 'menunggu', 'Konsultasi program diet protein'
from public.jadwal_ahli_gizi j
where j.ahli_gizi_id = '44444444-4444-4444-4444-444444444444' and j.tanggal = current_date + 2 and j.sesi = 1;

insert into public.reservasi (mahasiswa_id, jadwal_id, status, topik, link_meeting, mulai_at, selesai_at)
select '11111111-1111-1111-1111-111111111111', j.id, 'selesai',
       v.topik, 'https://meet.google.com/nutricare-demo',
       (j.tanggal + j.jam_mulai) at time zone 'Asia/Jakarta',
       (j.tanggal + j.jam_selesai) at time zone 'Asia/Jakarta'
from public.jadwal_ahli_gizi j
join (values (-7, 1, 'Evaluasi defisit protein & alergi kacang'),
             (-1, 2, 'Evaluasi pola makan mingguan')) v(off, sesi, topik)
  on j.tanggal = current_date + v.off and j.sesi = v.sesi
where j.ahli_gizi_id = '33333333-3333-3333-3333-333333333333';

-- 8. Resume --------------------------------------------------------
insert into public.resume_konsultasi (reservasi_id, evaluasi_food_diary, rencana_diet, target_air_ml, evaluasi_lanjutan_hari, status, pdf_url, terbit_at)
select r.id,
  E'Asupan protein rata-rata 52 g/hari (target 86 g). Sarapan rendah protein, makan siang sudah baik. Tidak ada reaksi alergi berat, tetapi makanan berbahan kacang tetap dihindari.',
  E'Tambah 1 telur atau tempe di sarapan. Pilih lauk protein hewani 1 porsi di makan malam. Air minimal 2,2 L/hari. Evaluasi lanjutan 14 hari.',
  2200, 14, 'terbit',
  'https://wcftlyslgkyqhmdbijfu.supabase.co/storage/v1/object/public/resume-konsultasi/Resume-Diet-Raka-Nov26.pdf',
  now() - interval '6 days'
from public.reservasi r join public.jadwal_ahli_gizi j on j.id = r.jadwal_id
where r.mahasiswa_id = '11111111-1111-1111-1111-111111111111' and j.tanggal = current_date - 7 and j.sesi = 1;

insert into public.resume_konsultasi (reservasi_id, evaluasi_food_diary, rencana_diet, target_air_ml, evaluasi_lanjutan_hari, status)
select r.id,
  E'Draf evaluasi: pola makan mingguan membaik, protein masih di bawah target.',
  E'Draf rencana: tambah porsi protein nabati, kurangi gorengan.', 2000, 7, 'draf'
from public.reservasi r join public.jadwal_ahli_gizi j on j.id = r.jadwal_id
where r.mahasiswa_id = '11111111-1111-1111-1111-111111111111' and j.tanggal = current_date - 1 and j.sesi = 2;

-- 9. Notifikasi & klaim e-book ----------------------------------
insert into public.notifikasi (user_id, jenis, judul, pesan, reservasi_id, is_read)
select '11111111-1111-1111-1111-111111111111', 'resume_terbit', 'Resume konsultasi terbit',
       'dr. Sari Wulandari telah menerbitkan resume konsultasimu.', r.id, false
from public.reservasi r join public.jadwal_ahli_gizi j on j.id = r.jadwal_id
where r.mahasiswa_id = '11111111-1111-1111-1111-111111111111' and j.tanggal = current_date - 7;

insert into public.notifikasi (user_id, jenis, judul, pesan, reservasi_id, is_read)
select '33333333-3333-3333-3333-333333333333', 'reservasi_baru', 'Reservasi baru',
       'Nadia Rahma memesan sesi "Kontrol pola makan & alergi".', r.id, false
from public.reservasi r where r.mahasiswa_id = '22222222-2222-2222-2222-222222222222';

insert into public.notifikasi (user_id, jenis, judul, pesan, reservasi_id, is_read)
select '44444444-4444-4444-4444-444444444444', 'reservasi_baru', 'Reservasi baru',
       'Raka Adiputra memesan sesi "Konsultasi program diet protein".', r.id, false
from public.reservasi r where r.status = 'menunggu' and r.mahasiswa_id = '11111111-1111-1111-1111-111111111111';

insert into public.notifikasi (user_id, jenis, judul, pesan, artikel_id, is_read)
select '11111111-1111-1111-1111-111111111111', 'artikel_baru', 'Artikel baru',
       a.judul, a.id, true
from public.artikel a where a.is_unggulan limit 1;

insert into public.notifikasi (user_id, jenis, judul, pesan) values
  ('11111111-1111-1111-1111-111111111111', 'pengingat_makan', 'Waktunya makan siang', 'Jangan lewat makan siang, catat di Nutri Track ya.'),
  ('22222222-2222-2222-2222-222222222222', 'status_konsultasi', 'Reservasi terkonfirmasi', 'Sesi konsultasimu besok sudah dikonfirmasi.');

insert into public.klaim_ebook (mahasiswa_id, promo_id, status, aktif_at)
select '11111111-1111-1111-1111-111111111111', p.id, 'aktif', now() - interval '5 days'
from public.promo p order by p.id limit 1;

-- 10. Perbaiki artikel yang sudah ada & hubungkan ke menu --------
update public.artikel set
  penulis_id = '33333333-3333-3333-3333-333333333333',
  peninjau_id = '33333333-3333-3333-3333-333333333333'
where penulis_id = '4e65e161-c7cf-4b43-8b1a-0eef7cc0097f';

update public.artikel set gambar_url = 'https://wcftlyslgkyqhmdbijfu.supabase.co/storage/v1/object/public/artikel-gambar/' ||
  regexp_replace(gambar_url, '^.*/', '')
where gambar_url like 'assets/images/nutrisight/%';

update public.ebook set
  jumlah_halaman = 6,
  cover_url = 'https://wcftlyslgkyqhmdbijfu.supabase.co/storage/v1/object/public/ebook/ebook_cover.jpg',
  file_url = 'https://wcftlyslgkyqhmdbijfu.supabase.co/storage/v1/object/public/ebook/panduan-makan-sehat-kantin-its.pdf'
where id = 1;

insert into public.artikel_menu (artikel_id, menu_id, urutan)
select a.id, m.id, v.urutan
from (values
  (1,'Pepes Tahu Tempe',1),(1,'Soto Ayam Lamongan Cak Har',2),(1,'Ayam Bakar Madu Bu Siti',3),
  (2,'Nasi Pecel Madiun Bu Tin',1),(2,'Gado-Gado Telur & Tahu Mantap',2),
  (4,'Nasi Telur Dadar Sayur Bening',1),(4,'Ayam Bakar Madu Bu Siti',2)
) v(artikel, menu, urutan)
join public.artikel a on a.id = v.artikel
join public.menus m on m.nama = v.menu;

-- Menu tanpa foto lokal: kosongkan foto_url (aplikasi memakai placeholder).
update public.menus set foto_url = null
where nama in ('Nasi Telur Dadar Sayur Bening','Bubur Ayam Komplit','Pepes Tahu Tempe','Rawon Daging Bu Nanik','Tempe Penyet Sayur Asem');
