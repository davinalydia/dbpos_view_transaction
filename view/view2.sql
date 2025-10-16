CREATE VIEW pembelian_produk_vendor AS
SELECT 
    pembelian.id, 
    pembelian.tanggal, 
    pembelian.nomor, 
    pembelian.jumlah, 
    pembelian.harga,
    produk.nama AS nama_produk,
    vendor.nama AS nama_vendor,
    vendor.kontak
FROM pembelian
INNER JOIN produk ON pembelian.produk_id = produk.id
INNER JOIN vendor ON pembelian.vendor_id = vendor.id;

-- Lihat hasil
SELECT * FROM pembelian_produk_vendor;