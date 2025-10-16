-- 3. View: pesanan_pelanggan_produk_jenis_produk_pesanan_items
CREATE VIEW pesanan_pelanggan_produk_jenis_produk_pesanan_items AS
SELECT 
    pesanan.id, 
    pesanan.tanggal, 
    pesanan.total,
    pelanggan.nama AS nama_pelanggan,
    produk.kode,
    produk.nama AS nama_produk,
    jenis_produk.nama AS jenis_produk,
    pesanan_items.qty, 
    pesanan_items.harga
FROM pesanan
INNER JOIN pelanggan ON pesanan.pelanggan_id = pelanggan.id
INNER JOIN pesanan_items ON pesanan_items.pesanan_id = pesanan.id
INNER JOIN produk ON pesanan_items.produk_id = produk.id
INNER JOIN jenis_produk ON produk.jenis_produk_id = jenis_produk.id;

-- Lihat hasil
SELECT * FROM pesanan_pelanggan_produk_jenis_produk_pesanan_items;
