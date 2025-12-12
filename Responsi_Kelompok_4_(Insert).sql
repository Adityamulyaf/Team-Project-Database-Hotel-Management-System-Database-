USE HOTEL

-- VOUCHER
INSERT INTO voucher (kode_voucher, tipe_diskon, nilai_diskon, tanggal_mulai, tanggal_selesai, syarat_ketentuan, status_aktif, maksimal_penggunaan, jumlah_penggunaan, minimal_total)
VALUES
('WELCOME10','persen',10.00,'2025-01-01','2026-01-01','Diskon 10% untuk pemesanan pertama',1,100,0,500000.00),
('HALFOFF','persen',50.00,'2025-12-01','2026-01-31','Black Friday special',1,50,0,0.00),
('IDR50K','nominal',50000.00,'2025-11-01','2026-02-01','Potongan Rp50.000 untuk total >= 300.000',1,200,0,300000.00);

-- HADIAH
INSERT INTO hadiah (nama_hadiah, poin_yang_diperlukan, deskripsi, status_aktif, id_voucher_template)
VALUES
('Voucher Diskon Rp50k', 500, 'Voucher potongan langsung Rp50.000', 1, 3),
('Diskon 10% Pemesanan', 300, 'Voucher diskon 10% pemesanan berikutnya', 1, 1),
('Teddy Bear Kecil', 200, 'Boneka teddy bear ukuran kecil', 1, NULL);

-- TAMU
INSERT INTO tamu (nama_tamu, jenis_kelamin, tanggal_lahir, no_telepon, email, alamat, nomor_identitas, tipe_identitas, keterangan, poin_saldo)
VALUES
('Fadhilah Hana','L','1999-05-12','081234567890','adi.s@example.com','Jl. Merdeka 1, Jakarta','3201010101010001','KTP','Tamu reguler',800),
('Firizqi Aditya','P','2001-03-02','081298765432','siti.a@example.com','Jl. Mawar 5, Bandung','3602020202020002','KTP','','150'),
('Haliza Hana','L','1995-10-20','082112345678','budi.h@example.com','Perum BTN, Surabaya','3503030303030003','SIM','Member loyalty',1200),
('Jelita Kustyara','P','1992-07-07','081377788899','rina.m@example.com','Jl. Melati 10, Yogyakarta','3404040404040004','KTP','Butuh early check-in',50),
('Dewi Putri','P','1998-11-11','081233344455','dewi.p@example.com','Jl. Kenanga 2, Semarang','3305050505050005','KTP','Vegetarian',0),
('Anton Wirawan','L','1988-09-09','081266677788','anton.w@example.com','Jl. Sudirman 20, Medan','1206060606060006','KTP','Business traveler',250),
('Maya Lestari','P','2000-02-14','081299900011','maya.l@example.com','Kos Melati, Bandung','3607070707070007','KTP','Butuh extra bed',400),
('Riko Pratama','L','1997-12-30','081288877766','riko.p@example.com','Jl. Anggrek 9, Bekasi','3208080808080008','KTP','Check-in malam',30);

-- KARYAWAN
INSERT INTO karyawan (nama_karyawan, jabatan, no_telepon, email, username_login, password_hash, status_aktif)
VALUES
('Iwan Supriatna','Resepsionis','081211122233','iwan.s@hotel.com','iwan.resep','$2y$12$hashdummy1',1),
('Lina Kusuma','Housekeeping','081300011122','lina.k@hotel.com','lina.hk','$2y$12$hashdummy2',1),
('Rudi Hartono','Kasir','081322233344','rudi.kasir@hotel.com','rudi.kasir','$2y$12$hashdummy3',1),
('Maya Putra','Manager','081344455566','maya.mgr@hotel.com','maya.mgr','$2y$12$hashdummy4',1);

-- AKUN
INSERT INTO akun (username, password_hash, role, id_karyawan)
VALUES
('admin','$2y$12$admindummy','admin',NULL),
('iwan','$2y$12$iwanpwd','resepsionis',1),
('lina','$2y$12?linapwd','housekeeping',2),
('rudi','$2y$12?rudipwd','kasir',3);

-- TIPE KAMAR
INSERT INTO tipe_kamar (nama_tipe_kamar, deskripsi, kapasitas_orang, harga_per_malam, luas_kamar_m2, tersedia_sarapan)
VALUES
('Standard','Kamar standar, 1 double bed atau 2 single bed',2,350000.00,18.00,1),
('Deluxe','Kamar deluxe dengan pemandangan kota',2,550000.00,24.00,1),
('Family','Kamar keluarga, kapasitas 4 orang',4,750000.00,35.00,1),
('Suite','Suite eksklusif dengan living area',2,1200000.00,55.00,1);

-- KAMAR
INSERT INTO kamar (id_tipe_kamar, nomor_kamar, lantai, status_kamar, deskripsi)
VALUES
(1,'101',1,'tersedia','Near elevator'),
(1,'102',1,'tersedia','View courtyard'),
(2,'201',2,'tersedia','High floor'),
(2,'202',2,'ditempati','Booked by corporate'),
(3,'301',3,'tersedia','Family room with extra bed option'),
(4,'401',4,'tersedia','Suite with balcony'),
(1,'103',1,'dibersihkan','Needs towel restock'),
(2,'203',2,'perawatan','AC repair');

-- RESERVASI
INSERT INTO reservasi (kode_reservasi, id_tamu, id_karyawan_input, tanggal_reservasi, tanggal_check_in, tanggal_check_out, jumlah_tamu, sumber_reservasi, status_reservasi)
VALUES
('RES20251201001',1,2,'2025-12-01 09:10:00','2025-12-03','2025-12-05',2,'Website','terkonfirmasi'),
('RES20251202002',3,1,'2025-12-02 15:20:00','2025-12-10','2025-12-12',3,'Walk-in','menunggu'),
('RES20251130003',2,1,'2025-11-30 08:00:00','2025-12-01','2025-12-02',1,'Travel Agent','check_in'),
('RES20251204004',4,1,'2025-12-04 10:00:00','2025-12-10','2025-12-14',2,'Website','dibatalkan'),
('RES20251128005',6,3,'2025-11-28 11:11:00','2025-11-28','2025-11-29',1,'Walk-in','check_out'),
('RES20251205006',7,2,'2025-12-05 12:00:00','2025-12-20','2025-12-23',4,'Website','menunggu');

-- DETAIL_RESERVASI
INSERT INTO detail_reservasi (id_reservasi, id_kamar, harga_per_malam, jumlah_malam, subtotal)
VALUES
(1,1,350000.00,2,700000.00),
(1,2,350000.00,2,700000.00),
(2,3,550000.00,2,1100000.00),
(3,2,350000.00,1,350000.00),
(4,4,550000.00,4,2200000.00),
(5,6,1200000.00,1,1200000.00),
(6,5,750000.00,3,2250000.00);

-- PEMBAYARAN dasar (beberapa baris awal)
INSERT INTO pembayaran (id_reservasi, tanggal_pembayaran, jumlah_pembayaran, metode_pembayaran, status_pembayaran, nomor_referensi, keterangan)
VALUES
(1, GETDATE(), 1400000.00, 'Kartu Kredit', 'lunas', 'TRX000111', 'Pembayaran DP dan pelunasan'),
(2, NULL, 0.00, 'Transfer', 'menunggu', NULL, 'Belum membayar'),
(3, '2025-12-01 09:00:00', 350000.00, 'Tunai', 'lunas', 'CASH001', 'Check-in bayar tunai'),
(5, '2025-11-29 10:00:00', 1200000.00, 'OVO', 'lunas', 'OVO123', 'Restaurant + kamar'),
(6, '2025-12-05 13:00:00', 0.00, 'Transfer', 'menunggu', NULL, '');

-- KATEGORI_LAYANAN & LAYANAN
INSERT INTO kategori_layanan (nama_kategori, deskripsi)
VALUES
('Laundry','Layanan laundry untuk tamu'),
('Spa & Wellness','Perawatan spa'),
('Transport','Layanan antar/jemput');

INSERT INTO layanan (id_kategori_layanan, nama_layanan, satuan, harga_satuan, deskripsi, status_aktif)
VALUES
(1,'Laundry Kiloan','kg',15000.00,'Cuci + setrika per kg',1),
(1,'Dry Cleaning','item',35000.00,'Dry cleaning per pakaian',1),
(2,'Pijat 60 menit','session',120000.00,'Traditional massage',1),
(3,'Airport Transfer','trip',200000.00,'Jemput/antar bandara per arah',1);

-- TRANSAKSI_LAYANAN (dasar)
INSERT INTO transaksi_layanan (id_layanan, id_reservasi, id_kamar, tanggal_waktu, jumlah_satuan, harga_satuan, total_harga, id_karyawan_input, keterangan)
VALUES
(1,1,1,GETDATE(),3,15000.00,45000.00,2,'Laundry baju 3kg'),
(3,3,NULL,'2025-12-01 15:00:00',1,120000.00,120000.00,2,'Pijat ruangan 60 menit'),
(4,1,NULL,GETDATE(),1,200000.00,200000.00,1,'Airport pickup');

-- TRANSAKSI_RESTORAN (dasar)
INSERT INTO transaksi_restoran (id_reservasi, nomor_meja, tanggal_waktu, total_tagihan, metode_pembayaran, status_pembayaran, keterangan)
VALUES
(1,'A1',GETDATE(),175000.00,'Tunai','lunas','Makan malam tamu 2 orang'),
(2,'B3','2025-12-02 08:30:00',90000.00,'Tunai','lunas','Sarapan tambahan tamu walk-in'),
(3,'A2','2025-12-01 07:30:00',45000.00,'Tunai','lunas','Breakfast included');

-- KEBERSIHAN
INSERT INTO kebersihan (id_kamar, id_karyawan, tanggal, status_kebersihan, catatan)
VALUES
(1,2,'2025-12-02','dijadwalkan','Regular cleaning'),
(3,2,'2025-12-03','proses','Deep clean requested'),
(7,2,'2025-12-01','selesai','Towel restocked');

-- CEK_IN_OUT
INSERT INTO cek_in_out (id_reservasi, waktu_checkin, waktu_checkout, status, catatan)
VALUES
(3,'2025-12-01 14:00:00',NULL,'check_in','Check-in on time'),
(5,'2025-11-28 13:00:00','2025-11-29 12:00:00','check_out','Checkout normal'),
(1,NULL,NULL,'tidak_hadir','Belum melakukan check-in');

-- POIN_HISTORY
INSERT INTO poin_history (id_tamu, tanggal, jenis, jumlah, keterangan)
VALUES
(1,GETDATE(),'ditambahkan',500,'Bonus welcome + transaksi kamar'),
(3,GETDATE(),'ditambahkan',1000,'Kumpulkan poin program loyalty'),
(1,GETDATE(),'digunakan',200,'Tukar hadiah teddy'),
(7,GETDATE(),'ditambahkan',400,'Promo pendaftaran');

-- Voucher hasil redeem (buat voucher tambahan id=4)
INSERT INTO voucher (kode_voucher, tipe_diskon, nilai_diskon, tanggal_mulai, tanggal_selesai, syarat_ketentuan, status_aktif, maksimal_penggunaan, jumlah_penggunaan, minimal_total)
VALUES
('REDEEM50K-001','nominal',50000.00,'2025-12-05','2026-06-05','Voucher hasil penukaran poin',1,1,0,0.00);

-- HADIAH_REDEMPTION
INSERT INTO hadiah_redemption (id_tamu, id_hadiah, id_voucher_dihasilkan, tanggal_redem, status)
VALUES
(1,1,4,GETDATE(),'selesai');

-- TAMU_VOUCHER
INSERT INTO tamu_voucher (id_tamu, id_voucher, kode_unik, tanggal_diberikan, tanggal_digunakan, status)
VALUES
(1,4,'UNIK-REDEEM-0001',GETDATE(),NULL,'belum_digunakan'),
(2,1,NULL,GETDATE(),NULL,'belum_digunakan');