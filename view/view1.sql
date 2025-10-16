CREATE VIEW pesanan_pelanggan_kartu AS
SELECT 
    pesanan.id, 
    pesanan.tanggal, 
    pesanan.total, 
    pelanggan.kode, 
    pelanggan.nama,
    kartu.nama AS nama_kartu, 
    kartu.diskon
FROM pesanan
INNER JOIN pelanggan ON pesanan.pelanggan_id = pelanggan.id
INNER JOIN kartu ON pelanggan.kartu_id = kartu.id;

-- Lihat hasil
SELECT * FROM pesanan_pelanggan_kartu;