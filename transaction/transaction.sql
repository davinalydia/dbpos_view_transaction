-- Memulai transaksi
START TRANSACTION;

-- Insert data produk sebanyak 3 record
INSERT INTO produk (kode, nama, harga_beli, harga_jual, stok, min_stok, jenis_produk_id)
VALUES
('LA02', 'Laptop Asus', 8000000, 16000000, 12, 1, 5),
('K002', 'Kulkas 4 pintu', 5000000, 6000000, 21, 7, 3),
('TV03', 'Televisi 55 inch', 18000000, 20000000, 8, 3, 1);

-- Update stok salah satu produk
UPDATE produk 
SET stok = 40 
WHERE kode = 'PRD001';

-- Buat savepoint
SAVEPOINT sebelum_hapus_pembayaran;

-- Hapus salah satu data pembayaran (contoh, jika tabel ada)
DELETE FROM pembayaran 
WHERE id = 5;

-- Kembali ke savepoint (membatalkan delete)
ROLLBACK TO SAVEPOINT sebelum_hapus_pembayaran;

-- Update data iuran salah satu kartu
UPDATE kartu_iuran 
SET jumlah_iuran = 50000 
WHERE id = 2;

-- Akhiri transaksi
COMMIT;
