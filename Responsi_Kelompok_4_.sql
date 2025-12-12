USE HOTEL;

DROP TABLE IF EXISTS akun;
DROP TABLE IF EXISTS cek_in_out;
DROP TABLE IF EXISTS kebersihan;
DROP TABLE IF EXISTS transaksi_restoran;
DROP TABLE IF EXISTS transaksi_layanan;
DROP TABLE IF EXISTS layanan;
DROP TABLE IF EXISTS kategori_layanan;
DROP TABLE IF EXISTS pembayaran;
DROP TABLE IF EXISTS detail_reservasi;
DROP TABLE IF EXISTS reservasi;
DROP TABLE IF EXISTS kamar;
DROP TABLE IF EXISTS tipe_kamar;
DROP TABLE IF EXISTS karyawan;
DROP TABLE IF EXISTS hadiah_redemption;
DROP TABLE IF EXISTS tamu_voucher;
DROP TABLE IF EXISTS poin_history;
DROP TABLE IF EXISTS hadiah;
DROP TABLE IF EXISTS voucher;
DROP TABLE IF EXISTS tamu;

-- Tabel tamu
CREATE TABLE tamu (
    id_tamu INT IDENTITY(1,1) PRIMARY KEY,
    nama_tamu VARCHAR(100) NOT NULL,
    jenis_kelamin CHAR(1) CHECK (jenis_kelamin IN ('L','P')),
    tanggal_lahir DATE,
    no_telepon VARCHAR(20),
    email VARCHAR(100),
    alamat TEXT,
    nomor_identitas VARCHAR(50),
    tipe_identitas VARCHAR(30),
    keterangan TEXT,
    poin_saldo INT DEFAULT 0
);

-- Tabel karyawan
CREATE TABLE karyawan (
    id_karyawan INT IDENTITY(1,1) PRIMARY KEY,
    nama_karyawan VARCHAR(100) NOT NULL,
    jabatan VARCHAR(50),
    no_telepon VARCHAR(20),
    email VARCHAR(100),
    username_login VARCHAR(50) UNIQUE,
    password_hash VARCHAR(255),
    status_aktif BIT DEFAULT 1
);

-- Tabel akun
CREATE TABLE akun (
    id_akun INT IDENTITY(1,1) PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    role VARCHAR(20) CHECK (role IN ('admin','resepsionis','manajer','housekeeping','kasir')),
    id_karyawan INT NULL,
    CONSTRAINT fk_akun_karyawan FOREIGN KEY (id_karyawan) REFERENCES karyawan(id_karyawan)
);

-- Tabel tipe_kamar
CREATE TABLE tipe_kamar (
    id_tipe_kamar INT IDENTITY(1,1) PRIMARY KEY,
    nama_tipe_kamar VARCHAR(50) NOT NULL,
    deskripsi TEXT,
    kapasitas_orang INT,
    harga_per_malam DECIMAL(10,2),
    luas_kamar_m2 DECIMAL(5,2),
    tersedia_sarapan BIT DEFAULT 0
);

-- Tabel kamar
CREATE TABLE kamar (
    id_kamar INT IDENTITY(1,1) PRIMARY KEY,
    id_tipe_kamar INT NOT NULL,
    nomor_kamar VARCHAR(20) NOT NULL,
    lantai INT,
    status_kamar VARCHAR(20) CHECK (status_kamar IN ('tersedia','ditempati','dibersihkan','perawatan')),
    deskripsi TEXT,
    CONSTRAINT fk_kamar_tipe FOREIGN KEY (id_tipe_kamar) REFERENCES tipe_kamar(id_tipe_kamar)
);

-- Tabel reservasi
CREATE TABLE reservasi (
    id_reservasi INT IDENTITY(1,1) PRIMARY KEY,
    kode_reservasi VARCHAR(30) UNIQUE,
    id_tamu INT NOT NULL,
    id_karyawan_input INT NULL,
    tanggal_reservasi DATETIME DEFAULT GETDATE(),
    tanggal_check_in DATE,
    tanggal_check_out DATE,
    jumlah_tamu INT,
    sumber_reservasi VARCHAR(50),
    status_reservasi VARCHAR(20) CHECK (status_reservasi IN ('menunggu','terkonfirmasi','check_in','check_out','dibatalkan')),
    CONSTRAINT fk_reservasi_tamu FOREIGN KEY (id_tamu) REFERENCES tamu(id_tamu),
    CONSTRAINT fk_reservasi_karyawan FOREIGN KEY (id_karyawan_input) REFERENCES karyawan(id_karyawan)
);

-- Tabel detail_reservasi
CREATE TABLE detail_reservasi (
    id_detail_reservasi INT IDENTITY(1,1) PRIMARY KEY,
    id_reservasi INT NOT NULL,
    id_kamar INT NOT NULL,
    harga_per_malam DECIMAL(10,2),
    jumlah_malam INT,
    subtotal DECIMAL(12,2),
    CONSTRAINT fk_detail_reservasi_reservasi FOREIGN KEY (id_reservasi) REFERENCES reservasi(id_reservasi),
    CONSTRAINT fk_detail_reservasi_kamar FOREIGN KEY (id_kamar) REFERENCES kamar(id_kamar)
);

-- Tabel pembayaran
CREATE TABLE pembayaran (
    id_pembayaran INT IDENTITY(1,1) PRIMARY KEY,
    id_reservasi INT NOT NULL,
    tanggal_pembayaran DATETIME DEFAULT GETDATE(),
    jumlah_pembayaran DECIMAL(12,2),
    metode_pembayaran VARCHAR(30),
    status_pembayaran VARCHAR(20) CHECK (status_pembayaran IN ('menunggu','lunas','refund')),
    nomor_referensi VARCHAR(50),
    keterangan TEXT,
    CONSTRAINT fk_pembayaran_reservasi FOREIGN KEY (id_reservasi) REFERENCES reservasi(id_reservasi)
);

-- Kategori layanan
CREATE TABLE kategori_layanan (
    id_kategori_layanan INT IDENTITY(1,1) PRIMARY KEY,
    nama_kategori VARCHAR(50) NOT NULL,
    deskripsi TEXT
);

-- Layanan
CREATE TABLE layanan (
    id_layanan INT IDENTITY(1,1) PRIMARY KEY,
    id_kategori_layanan INT NULL,
    nama_layanan VARCHAR(100) NOT NULL,
    satuan VARCHAR(30),
    harga_satuan DECIMAL(12,2),
    deskripsi TEXT,
    status_aktif BIT DEFAULT 1,
    CONSTRAINT fk_layanan_kategori FOREIGN KEY (id_kategori_layanan) REFERENCES kategori_layanan(id_kategori_layanan)
);

-- Transaksi layanan
CREATE TABLE transaksi_layanan (
    id_transaksi_layanan INT IDENTITY(1,1) PRIMARY KEY,
    id_layanan INT NOT NULL,
    id_reservasi INT NOT NULL,
    id_kamar INT NULL,
    tanggal_waktu DATETIME DEFAULT GETDATE(),
    jumlah_satuan INT,
    harga_satuan DECIMAL(12,2),
    total_harga DECIMAL(14,2),
    id_karyawan_input INT NULL,
    keterangan TEXT,
    CONSTRAINT fk_transaksi_layanan_layanan FOREIGN KEY (id_layanan) REFERENCES layanan(id_layanan),
    CONSTRAINT fk_transaksi_layanan_reservasi FOREIGN KEY (id_reservasi) REFERENCES reservasi(id_reservasi),
    CONSTRAINT fk_transaksi_layanan_kamar FOREIGN KEY (id_kamar) REFERENCES kamar(id_kamar),
    CONSTRAINT fk_transaksi_layanan_karyawan FOREIGN KEY (id_karyawan_input) REFERENCES karyawan(id_karyawan)
);

-- Transaksi restoran
CREATE TABLE transaksi_restoran (
    id_transaksi_restoran INT IDENTITY(1,1) PRIMARY KEY,
    id_reservasi INT NULL,
    nomor_meja VARCHAR(20),
    tanggal_waktu DATETIME DEFAULT GETDATE(),
    total_tagihan DECIMAL(14,2),
    metode_pembayaran VARCHAR(30),
    status_pembayaran VARCHAR(20) CHECK (status_pembayaran IN ('menunggu','lunas','dibatalkan')),
    keterangan TEXT,
    CONSTRAINT fk_restoran_reservasi FOREIGN KEY (id_reservasi) REFERENCES reservasi(id_reservasi)
);

-- Voucher (sebelum hadiah, agar hadiah bisa refer ke voucher template)
CREATE TABLE voucher (
    id_voucher INT IDENTITY(1,1) PRIMARY KEY,
    kode_voucher VARCHAR(50) UNIQUE,
    tipe_diskon VARCHAR(20) CHECK (tipe_diskon IN ('persen','nominal')),
    nilai_diskon DECIMAL(12,2),
    tanggal_mulai DATE,
    tanggal_selesai DATE,
    syarat_ketentuan TEXT,
    status_aktif BIT DEFAULT 1,
    maksimal_penggunaan INT NULL,
    jumlah_penggunaan INT DEFAULT 0,
    minimal_total DECIMAL(12,2) NULL
);

-- Hadiah / loyalty (link ke voucher template, jika hadiah berupa voucher)
CREATE TABLE hadiah (
    id_hadiah INT IDENTITY(1,1) PRIMARY KEY,
    nama_hadiah VARCHAR(100),
    poin_yang_diperlukan INT,
    deskripsi TEXT,
    status_aktif BIT DEFAULT 1,
    id_voucher_template INT NULL,
    CONSTRAINT fk_hadiah_voucher_template FOREIGN KEY (id_voucher_template) REFERENCES voucher(id_voucher)
);

-- Kebersihan
CREATE TABLE kebersihan (
    id_kebersihan INT IDENTITY(1,1) PRIMARY KEY,
    id_kamar INT NOT NULL,
    id_karyawan INT NULL,
    tanggal DATE,
    status_kebersihan VARCHAR(20) CHECK (status_kebersihan IN ('dijadwalkan','proses','selesai')),
    catatan TEXT,
    CONSTRAINT fk_kebersihan_kamar FOREIGN KEY (id_kamar) REFERENCES kamar(id_kamar),
    CONSTRAINT fk_kebersihan_karyawan FOREIGN KEY (id_karyawan) REFERENCES karyawan(id_karyawan)
);

-- Cek in / out
CREATE TABLE cek_in_out (
    id_cek INT IDENTITY(1,1) PRIMARY KEY,
    id_reservasi INT NOT NULL,
    waktu_checkin DATETIME NULL,
    waktu_checkout DATETIME NULL,
    status VARCHAR(20) CHECK (status IN ('check_in','check_out','tidak_hadir')),
    catatan TEXT,
    CONSTRAINT fk_cek_reservasi FOREIGN KEY (id_reservasi) REFERENCES reservasi(id_reservasi)
);

-- Loyalty: riwayat poin
CREATE TABLE poin_history (
    id_poin_history INT IDENTITY(1,1) PRIMARY KEY,
    id_tamu INT NOT NULL,
    tanggal DATETIME DEFAULT GETDATE(),
    jenis VARCHAR(20) CHECK (jenis IN ('ditambahkan','digunakan','kedaluwarsa')),
    jumlah INT,
    keterangan TEXT,
    CONSTRAINT fk_ph_tamu FOREIGN KEY (id_tamu) REFERENCES tamu(id_tamu)
);

-- Redemption hadiah: catatan penukaran poin -> hadiah (bisa menghasilkan voucher)
CREATE TABLE hadiah_redemption (
    id_redemption INT IDENTITY(1,1) PRIMARY KEY,
    id_tamu INT NOT NULL,
    id_hadiah INT NOT NULL,
    id_voucher_dihasilkan INT NULL,
    tanggal_redem DATETIME DEFAULT GETDATE(),
    status VARCHAR(20) CHECK (status IN ('menunggu','selesai','dibatalkan')),
    CONSTRAINT fk_hr_tamu FOREIGN KEY (id_tamu) REFERENCES tamu(id_tamu),
    CONSTRAINT fk_hr_hadiah FOREIGN KEY (id_hadiah) REFERENCES hadiah(id_hadiah),
    CONSTRAINT fk_hr_voucher FOREIGN KEY (id_voucher_dihasilkan) REFERENCES voucher(id_voucher)
);

-- Assign voucher ke tamu (bila voucher diberikan langsung / khusus tamu)
CREATE TABLE tamu_voucher (
    id_tamu_voucher INT IDENTITY(1,1) PRIMARY KEY,
    id_tamu INT NOT NULL,
    id_voucher INT NOT NULL,
    kode_unik VARCHAR(100), -- dapat diisi jika voucher khusus per-tamu
    tanggal_diberikan DATETIME DEFAULT GETDATE(),
    tanggal_digunakan DATETIME NULL,
    status VARCHAR(20) CHECK (status IN ('belum_digunakan','digunakan','kedaluwarsa')),
    CONSTRAINT fk_tamu_voucher_tamu FOREIGN KEY (id_tamu) REFERENCES tamu(id_tamu),
    CONSTRAINT fk_tamu_voucher_voucher FOREIGN KEY (id_voucher) REFERENCES voucher(id_voucher)
);

-- Index tambahan
CREATE INDEX idx_reservasi_kode ON reservasi(kode_reservasi);
CREATE INDEX idx_voucher_kode ON voucher(kode_voucher);
CREATE INDEX idx_tamu_email ON tamu(email);

/*
Catatan implementasi loyalty & voucher:
- Saat tamu menukar hadiah yang menghasilkan voucher:
  1) Cek tamu.poin_saldo >= hadiah.poin_yang_diperlukan.
  2) Kurangi poin_saldo di tabel tamu.
  3) INSERT ke poin_history (jenis = 'digunakan').
  4) Jika hadiah menghasilkan voucher:
       - Buat baris baru di voucher (kode_voucher unik, tanggal_mulai/selesai, dll).
       - Simpan id_voucher_dihasilkan di hadiah_redemption.
       - Opsional: juga INSERT ke tamu_voucher dengan status = 'belum_digunakan'.
  5) Set hadiah_redemption.status = 'selesai'.

- Untuk penggunaan voucher:
  - Validasi:
      * tanggal sekarang di antara tanggal_mulai dan tanggal_selesai
      * is_active = 1
      * (jika pakai max_uses) pastikan uses_count < max_uses
      * (jika pakai tamu_voucher) pastikan status = 'belum_digunakan'
  - Setelah dipakai:
      * Update uses_count di voucher.
      * Update status di tamu_voucher menjadi 'digunakan' dan isi tanggal_digunakan.
*/