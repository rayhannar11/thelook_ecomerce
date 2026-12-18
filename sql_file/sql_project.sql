SELECT *
FROM `bigquery-public-data.thelook_ecommerce.products`;

SELECT *
FROM `bigquery-public-data.thelook_ecommerce.users`;

SELECT *
FROM `bigquery-public-data.thelook_ecommerce.orders`;

SELECT *
FROM `bigquery-public-data.thelook_ecommerce.order_items`;
## Business Question 1 Analisis Produk Tim Product ingin mengetahui karakteristik produk yang dijual. Tampilkan nama produk, kategori, department, merek, dan harga retail dari tabel products. Batasi hasil menjadi 20 produk pertama.

SELECT name as nama_produk,
  category,
  department,
  brand as merek,
  retail_price
FROM `bigquery-public-data.thelook_ecommerce.products`;

## Business Question 2 Identifikasi Produk Premium Tim Marketing ingin menyiapkan kampanye untuk produk premium. Cari produk dengan retail_price di atas 100. Tampilkan nama produk, kategori, merek, dan harga retail, lalu urutkan dari harga tertinggi ke terendah.
SELECT name as nama_produk,
  category,
  brand as merek,
  retail_price
FROM `bigquery-public-data.thelook_ecommerce.products`
where retail_price > 100
order by retail_price desc;

##Business Question 3 Evaluasi Kategori Produk Tim Product ingin mengetahui kategori dengan jumlah produk terbanyak. Hitung jumlah produk pada setiap kategori dari tabel products, lalu urutkan hasil dari jumlah produk terbesar.
SELECT category,
count (*) as jumlah_produk
FROM `bigquery-public-data.thelook_ecommerce.products`
group by category
order by jumlah_produk desc;

##Business Question 4 Mengenal Pelanggan dan Pesanan Tim CRM ingin melihat pelanggan yang melakukan pemesanan. Gabungkan tabel users dan orders untuk menampilkan ID pesanan, status pesanan, tanggal pesanan dibuat, serta nama depan dan nama belakang pelanggan.

SELECT o.order_id,
  o.status,
  o.created_at,
  u.first_name as nama_depan,
  u.last_name as nama_belakang
FROM `bigquery-public-data.thelook_ecommerce.orders` as o
inner join `bigquery-public-data.thelook_ecommerce.users` as u
on o.user_id = u.id

##Business Question 5 Analisis Penjualan per Kategori Manajer bisnis ingin mengetahui kategori produk dengan nilai penjualan terbesar. Gabungkan tabel order_items dan products, lalu hitung total nilai penjualan berdasarkan kategori. Tampilkan kategori dan total penjualan, kemudian urutkan dari nilai terbesar. Gunakan order_items.sale_price sebagai nilai transaksi per item.

SELECT
    p.category,
    SUM(ou.sale_price) AS total_penjualan
FROM `bigquery-public-data.thelook_ecommerce.products` AS p
INNER JOIN `bigquery-public-data.thelook_ecommerce.order_items` AS ou
    ON p.id = ou.product_id
GROUP BY p.category
ORDER BY total_penjualan DESC;

