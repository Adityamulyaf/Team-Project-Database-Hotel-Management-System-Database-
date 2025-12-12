-- DUMMY TAMBAHAN

USE HOTEL

INSERT INTO transaksi_layanan (id_layanan, id_reservasi, id_kamar, tanggal_waktu, jumlah_satuan, harga_satuan, total_harga, id_karyawan_input, keterangan)
VALUES
(1, 2, 3, '2025-12-10 09:30:00', 2, 15000.00, 30000.00, 2, 'Laundry 2kg saat check-in'),
(3, 2, NULL, '2025-12-11 20:00:00', 1, 120000.00, 120000.00, 2, 'Pijat 60 menit di kamar'),
(1, 6, 5, '2025-12-21 10:00:00', 5, 15000.00, 75000.00, 2, 'Laundry 5kg'),
(4, 6, NULL, '2025-12-20 07:30:00', 1, 200000.00, 200000.00, 1, 'Airport transfer arrival');

INSERT INTO transaksi_restoran (id_reservasi, nomor_meja, tanggal_waktu, total_tagihan, metode_pembayaran, status_pembayaran, keterangan)
VALUES
(2, 'C2', '2025-12-10 19:30:00', 60000.00, 'Tunai', 'lunas', 'Makan malam tamu reservasi 2'),
(6, 'D1', '2025-12-21 08:00:00', 150000.00, 'Tunai', 'lunas', 'Sarapan & makan tamu reservasi 6');

INSERT INTO pembayaran (id_reservasi, tanggal_pembayaran, jumlah_pembayaran, metode_pembayaran, status_pembayaran, nomor_referensi, keterangan)
VALUES
(2, '2025-12-05 11:00:00', 300000.00, 'Transfer', 'menunggu', 'TRX002DEP', 'Deposit sebelum check-in'),
(2, '2025-12-11 21:00:00', 150000.00, 'Tunai', 'lunas', 'CASH002', 'Pembayaran layanan dan restoran saat menginap'),
(6, '2025-12-15 09:00:00', 500000.00, 'Kartu Kredit', 'menunggu', 'TRX006DEP',   'Deposit sebelum check-in'),
(6, '2025-12-21 09:30:00', 200000.00, 'Tunai', 'lunas', 'CASH006', 'Bayar layanan & restoran saat menginap'),
(6, '2025-12-24 14:00:00', 180000.00, 'Tunai', 'lunas', 'CASH006B', 'Pelunasan akhir setelah checkout'),
(1, '2025-12-02 10:00:00', 245000.00, 'Transfer', 'lunas', 'TRX001EARLY', 'Pembayaran tambahan sebelum check-in');

-- QUERIES (jalanin satu satu)

-- Ringkasan reservasi (jumlah total kamar dari detail_reservasi)
SELECT r.id_reservasi, r.kode_reservasi, t.nama_tamu, r.tanggal_reservasi, r.tanggal_check_in, r.tanggal_check_out,
       r.jumlah_tamu, r.sumber_reservasi, r.status_reservasi,
       ISNULL(SUM(d.subtotal),0) AS total_reservasi,
       p.status_pembayaran, p.jumlah_pembayaran
FROM reservasi r
LEFT JOIN tamu t ON r.id_tamu = t.id_tamu
LEFT JOIN detail_reservasi d ON r.id_reservasi = d.id_reservasi
LEFT JOIN pembayaran p ON r.id_reservasi = p.id_reservasi
GROUP BY r.id_reservasi, r.kode_reservasi, t.nama_tamu, r.tanggal_reservasi, r.tanggal_check_in, r.tanggal_check_out,
         r.jumlah_tamu, r.sumber_reservasi, r.status_reservasi, p.status_pembayaran, p.jumlah_pembayaran
ORDER BY r.id_reservasi;

-- Detail_reservasi lengkap
SELECT d.id_detail_reservasi, d.id_reservasi, r.kode_reservasi, d.id_kamar, k.nomor_kamar, tk.nama_tipe_kamar,
       d.harga_per_malam, d.jumlah_malam, d.subtotal
FROM detail_reservasi d
JOIN reservasi r ON d.id_reservasi = r.id_reservasi
JOIN kamar k ON d.id_kamar = k.id_kamar
JOIN tipe_kamar tk ON k.id_tipe_kamar = tk.id_tipe_kamar
ORDER BY d.id_detail_reservasi;

-- Ringkasan pembayaran (per reservasi)
SELECT p.id_pembayaran, p.id_reservasi, r.kode_reservasi, p.tanggal_pembayaran, p.jumlah_pembayaran, p.metode_pembayaran, p.status_pembayaran
FROM pembayaran p
LEFT JOIN reservasi r ON p.id_reservasi = r.id_reservasi
ORDER BY p.id_pembayaran;

-- Transaksi layanan (dengan nama layanan dan tamu)
SELECT tl.id_transaksi_layanan, tl.tanggal_waktu, l.nama_layanan, tl.jumlah_satuan, tl.harga_satuan, tl.total_harga,
       tl.id_reservasi, r.kode_reservasi, t.nama_tamu, tl.keterangan
FROM transaksi_layanan tl
JOIN layanan l ON tl.id_layanan = l.id_layanan
LEFT JOIN reservasi r ON tl.id_reservasi = r.id_reservasi
LEFT JOIN tamu t ON r.id_tamu = t.id_tamu
ORDER BY tl.tanggal_waktu DESC;

-- Transaksi restoran (dengan reservasi/tamu)
SELECT tr.id_transaksi_restoran, tr.tanggal_waktu, tr.nomor_meja, tr.total_tagihan, tr.metode_pembayaran, tr.status_pembayaran,
       tr.keterangan, r.kode_reservasi, t.nama_tamu
FROM transaksi_restoran tr
LEFT JOIN reservasi r ON tr.id_reservasi = r.id_reservasi
LEFT JOIN tamu t ON r.id_tamu = t.id_tamu
ORDER BY tr.tanggal_waktu DESC;

-- Poin history per tamu
SELECT ph.id_poin_history, ph.id_tamu, t.nama_tamu, ph.tanggal, ph.jenis, ph.jumlah, ph.keterangan
FROM poin_history ph
JOIN tamu t ON ph.id_tamu = t.id_tamu
ORDER BY ph.tanggal DESC;

-- Hadiah redemption (dengan info voucher hasil redeem dan tamu)
SELECT hr.id_redemption, hr.id_tamu, t.nama_tamu, hr.id_hadiah, h.nama_hadiah, hr.id_voucher_dihasilkan, v.kode_voucher, hr.tanggal_redem, hr.status
FROM hadiah_redemption hr
JOIN tamu t ON hr.id_tamu = t.id_tamu
JOIN hadiah h ON hr.id_hadiah = h.id_hadiah
LEFT JOIN voucher v ON hr.id_voucher_dihasilkan = v.id_voucher
ORDER BY hr.tanggal_redem DESC;

-- Daftar voucher dan penggunaan + tamu_voucher
SELECT v.id_voucher, v.kode_voucher, v.tipe_diskon, v.nilai_diskon, v.tanggal_mulai, v.tanggal_selesai, v.status_aktif, v.maksimal_penggunaan, v.jumlah_penggunaan, tv.id_tamu_voucher, tv.id_tamu, tm.nama_tamu, tv.status
FROM voucher v
LEFT JOIN tamu_voucher tv ON v.id_voucher = tv.id_voucher
LEFT JOIN tamu tm ON tv.id_tamu = tm.id_tamu
ORDER BY v.id_voucher;

-- Status kamar + tipe kamar
SELECT k.id_kamar, k.nomor_kamar, k.lantai, k.status_kamar, tk.nama_tipe_kamar, k.deskripsi
FROM kamar k
JOIN tipe_kamar tk ON k.id_tipe_kamar = tk.id_tipe_kamar
ORDER BY k.lantai, k.nomor_kamar;

-- Cek-in/out
SELECT c.id_cek, c.id_reservasi, r.kode_reservasi, t.nama_tamu, c.waktu_checkin, c.waktu_checkout, c.status, c.catatan
FROM cek_in_out c
LEFT JOIN reservasi r ON c.id_reservasi = r.id_reservasi
LEFT JOIN tamu t ON r.id_tamu = t.id_tamu
ORDER BY c.id_cek DESC;

-- Keseluruhan pembayaran (tanpa voucher)
SELECT
    r.id_reservasi,
    r.kode_reservasi,
    t.nama_tamu,
    r.tanggal_reservasi,
    r.tanggal_check_in,
    r.tanggal_check_out,
    ISNULL(d.total_kamar,0)     AS total_kamar,
    ISNULL(l.total_layanan,0)   AS total_layanan,
    ISNULL(rr.total_restoran,0) AS total_restoran,
    (ISNULL(d.total_kamar,0) + ISNULL(l.total_layanan,0) + ISNULL(rr.total_restoran,0)) AS grand_total,
    ISNULL(p_all.pemb_before_checkin,0)  AS pembayaran_sebelum_checkin,
    ISNULL(p_all.pemb_selama_menginap,0) AS pembayaran_selama_menginap,
    ISNULL(p_all.pemb_after_checkout,0)  AS pembayaran_setelah_checkout,
    ISNULL(p_all.sudah_dibayar,0)        AS sudah_dibayar,
    ( (ISNULL(d.total_kamar,0) + ISNULL(l.total_layanan,0) + ISNULL(rr.total_restoran,0))
      - ISNULL(p_all.sudah_dibayar,0)
    ) AS belum_dibayar,
    CASE
      WHEN ( (ISNULL(d.total_kamar,0) + ISNULL(l.total_layanan,0) + ISNULL(rr.total_restoran,0))
             - ISNULL(p_all.sudah_dibayar,0)
           ) = 0 THEN 'LUNAS'
      WHEN ( (ISNULL(d.total_kamar,0) + ISNULL(l.total_layanan,0) + ISNULL(rr.total_restoran,0))
             - ISNULL(p_all.sudah_dibayar,0)
           ) > 0 THEN 'BELUM_LUNAS'
      ELSE 'KELEBIHAN_BAYAR'
    END AS status_tagihan
FROM reservasi r
LEFT JOIN tamu t ON t.id_tamu = r.id_tamu
LEFT JOIN (
  SELECT id_reservasi, SUM(subtotal) AS total_kamar
  FROM detail_reservasi
  GROUP BY id_reservasi
) d ON d.id_reservasi = r.id_reservasi
LEFT JOIN (
  SELECT id_reservasi, SUM(total_harga) AS total_layanan
  FROM transaksi_layanan
  GROUP BY id_reservasi
) l ON l.id_reservasi = r.id_reservasi
LEFT JOIN (
  SELECT id_reservasi, SUM(total_tagihan) AS total_restoran
  FROM transaksi_restoran
  WHERE id_reservasi IS NOT NULL
  GROUP BY id_reservasi
) rr ON rr.id_reservasi = r.id_reservasi
LEFT JOIN (
  SELECT
    p.id_reservasi,
    SUM(CASE WHEN p.status_pembayaran = 'lunas' THEN p.jumlah_pembayaran ELSE 0 END) AS sudah_dibayar,
    SUM(CASE WHEN p.tanggal_pembayaran <= CAST(r.tanggal_check_in AS DATETIME)
             THEN p.jumlah_pembayaran ELSE 0 END) AS pemb_before_checkin,
    SUM(CASE WHEN p.tanggal_pembayaran BETWEEN CAST(r.tanggal_check_in AS DATETIME)
                                         AND DATEADD(day,1,CAST(r.tanggal_check_out AS DATETIME))
             THEN p.jumlah_pembayaran ELSE 0 END) AS pemb_selama_menginap,
    SUM(CASE WHEN p.tanggal_pembayaran > DATEADD(day,1,CAST(r.tanggal_check_out AS DATETIME))
             THEN p.jumlah_pembayaran ELSE 0 END) AS pemb_after_checkout
  FROM pembayaran p
  LEFT JOIN reservasi r ON r.id_reservasi = p.id_reservasi
  WHERE p.id_reservasi IS NOT NULL
  GROUP BY p.id_reservasi, r.tanggal_check_in, r.tanggal_check_out
) p_all ON p_all.id_reservasi = r.id_reservasi
ORDER BY r.id_reservasi;

-- Keseluruhan pembayaran + pengaruh voucher milik tamu
SELECT
    r.id_reservasi,
    r.kode_reservasi,
    t.nama_tamu,
    r.tanggal_reservasi,
    r.tanggal_check_in,
    r.tanggal_check_out,
    ISNULL(d.total_kamar,0)     AS total_kamar,
    ISNULL(l.total_layanan,0)   AS total_layanan,
    ISNULL(rr.total_restoran,0) AS total_restoran,
    gt.grand_total,
    ISNULL(vcalc.percent_sum,0)  AS voucher_percent_sum,
    ISNULL(vcalc.nominal_sum,0)  AS voucher_nominal_sum,
    ISNULL(vcalc.voucher_list,'') AS voucher_list,
    ( gt.grand_total * (ISNULL(vcalc.percent_sum,0) / 100.0)
      + ISNULL(vcalc.nominal_sum,0)
    ) AS total_voucher_discount,
    CASE WHEN gt.grand_total - ( gt.grand_total * (ISNULL(vcalc.percent_sum,0) / 100.0)
                                 + ISNULL(vcalc.nominal_sum,0) ) < 0
         THEN 0
         ELSE gt.grand_total - ( gt.grand_total * (ISNULL(vcalc.percent_sum,0) / 100.0)
                                 + ISNULL(vcalc.nominal_sum,0) )
    END AS grand_total_setelah_voucher,
    ISNULL(p_all.pemb_before_checkin,0)  AS pembayaran_sebelum_checkin,
    ISNULL(p_all.pemb_selama_menginap,0) AS pembayaran_selama_menginap,
    ISNULL(p_all.pemb_after_checkout,0)  AS pembayaran_setelah_checkout,
    ISNULL(p_all.sudah_dibayar,0)        AS sudah_dibayar,
    ( CASE WHEN gt.grand_total - ( gt.grand_total * (ISNULL(vcalc.percent_sum,0) / 100.0)
                                  + ISNULL(vcalc.nominal_sum,0) ) < 0
           THEN 0
           ELSE gt.grand_total - ( gt.grand_total * (ISNULL(vcalc.percent_sum,0) / 100.0)
                                   + ISNULL(vcalc.nominal_sum,0) )
      END
      - ISNULL(p_all.sudah_dibayar,0)
    ) AS belum_dibayar,
    CASE
      WHEN ( CASE WHEN gt.grand_total - ( gt.grand_total * (ISNULL(vcalc.percent_sum,0) / 100.0)
                                          + ISNULL(vcalc.nominal_sum,0) ) < 0
                  THEN 0
                  ELSE gt.grand_total - ( gt.grand_total * (ISNULL(vcalc.percent_sum,0) / 100.0)
                                          + ISNULL(vcalc.nominal_sum,0) )
             END
           - ISNULL(p_all.sudah_dibayar,0)
         ) = 0 THEN 'LUNAS'
      WHEN ( CASE WHEN gt.grand_total - ( gt.grand_total * (ISNULL(vcalc.percent_sum,0) / 100.0)
                                          + ISNULL(vcalc.nominal_sum,0) ) < 0
                  THEN 0
                  ELSE gt.grand_total - ( gt.grand_total * (ISNULL(vcalc.percent_sum,0) / 100.0)
                                          + ISNULL(vcalc.nominal_sum,0) )
             END
           - ISNULL(p_all.sudah_dibayar,0)
         ) > 0 THEN 'BELUM_LUNAS'
      ELSE 'KELEBIHAN_BAYAR'
    END AS status_tagihan
FROM reservasi r
LEFT JOIN tamu t ON t.id_tamu = r.id_tamu
LEFT JOIN (
  SELECT id_reservasi, SUM(subtotal) AS total_kamar
  FROM detail_reservasi
  GROUP BY id_reservasi
) d ON d.id_reservasi = r.id_reservasi
LEFT JOIN (
  SELECT id_reservasi, SUM(total_harga) AS total_layanan
  FROM transaksi_layanan
  GROUP BY id_reservasi
) l ON l.id_reservasi = r.id_reservasi
LEFT JOIN (
  SELECT id_reservasi, SUM(total_tagihan) AS total_restoran
  FROM transaksi_restoran
  WHERE id_reservasi IS NOT NULL
  GROUP BY id_reservasi
) rr ON rr.id_reservasi = r.id_reservasi
LEFT JOIN (
  SELECT
    p.id_reservasi,
    SUM(CASE WHEN p.status_pembayaran = 'lunas' THEN p.jumlah_pembayaran ELSE 0 END) AS sudah_dibayar,
    SUM(CASE WHEN p.tanggal_pembayaran <= CAST(r.tanggal_check_in AS DATETIME) THEN p.jumlah_pembayaran ELSE 0 END) AS pemb_before_checkin,
    SUM(CASE WHEN p.tanggal_pembayaran BETWEEN CAST(r.tanggal_check_in AS DATETIME) AND DATEADD(day,1,CAST(r.tanggal_check_out AS DATETIME)) THEN p.jumlah_pembayaran ELSE 0 END) AS pemb_selama_menginap,
    SUM(CASE WHEN p.tanggal_pembayaran > DATEADD(day,1,CAST(r.tanggal_check_out AS DATETIME)) THEN p.jumlah_pembayaran ELSE 0 END) AS pemb_after_checkout
  FROM pembayaran p
  LEFT JOIN reservasi r ON r.id_reservasi = p.id_reservasi
  WHERE p.id_reservasi IS NOT NULL
  GROUP BY p.id_reservasi, r.tanggal_check_in, r.tanggal_check_out
) p_all ON p_all.id_reservasi = r.id_reservasi
CROSS APPLY (
  SELECT (ISNULL(d.total_kamar,0) + ISNULL(l.total_layanan,0) + ISNULL(rr.total_restoran,0)) AS grand_total
) gt
OUTER APPLY (
  SELECT
    SUM(CASE WHEN v.tipe_diskon = 'persen' THEN v.nilai_diskon ELSE 0 END) AS percent_sum,
    SUM(CASE WHEN v.tipe_diskon = 'nominal' THEN v.nilai_diskon ELSE 0 END) AS nominal_sum,
    STRING_AGG(v.kode_voucher, ', ') WITHIN GROUP (ORDER BY v.id_voucher) AS voucher_list
  FROM tamu_voucher tv
  JOIN voucher v ON v.id_voucher = tv.id_voucher
  WHERE tv.id_tamu = r.id_tamu
    AND tv.status IN ('belum_digunakan','digunakan')
    AND v.status_aktif = 1
    AND GETDATE() BETWEEN v.tanggal_mulai AND v.tanggal_selesai
    AND ISNULL(v.minimal_total, 0) <= (ISNULL(d.total_kamar,0) + ISNULL(l.total_layanan,0) + ISNULL(rr.total_restoran,0))
) vcalc
ORDER BY r.id_reservasi;
