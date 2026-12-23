-- BAGIAN 1. SQL FUNDAMENTALS

-- 1.1 Tampilkan seluruh Produk dari tabel
SELECT * FROM products;

-- 1.2 Tampilkan nama dan harga produk saja
SELECT p.product_name, p.price
FROM products p; 

-- 1.3 Tampilkan produk dengan harga antara 50.000 sampai 200.000
SELECT * FROM products p
WHERE p.price BETWEEN 50000 AND 200000;

-- 1.4 Tampilkan produk yang memiliki stok 0 ATAU harga di atas 500.000
SELECT * FROM products p
WHERE p.stock = 0 OR p.price > 500000;

-- 1.5 Tampilkan 5 produk dengan harga tertinggi
SELECT * FROM products p
ORDER BY p.price DESC 
LIMIT 5;

-- BAGIAN 2. AGGREGATE & CONDITIONAL LOGIC
SELECT * FROM users;

-- 2.1 Hitung total user yang terdaftar
SELECT COUNT(user_id)
FROM users;

-- 2.2 Hitung total produk yang tersedia
SELECT COUNT(stock) 
FROM products
WHERE stock > 0;

-- 2.3 Hitung jumlah Produk per kategori
SELECT 
	category_id,
	COUNT(*) AS total_produk
FROM products
GROUP BY category_id;

-- 2.4 Hitung rata-rata harga produk per kategori
SELECT 
	category_id,
	ROUND(AVG(price)) AS harga_produk
FROM products
GROUP BY category_id;

-- 2.5 Tampilkan kategori yang memiliki lebih dari 3 produk
SELECT 
	category_id,
	COUNT(*) AS total_produk
FROM products
GROUP BY category_id
HAVING COUNT(*) > 3;

-- BAGIAN 3. JOIN STATEMENTS

-- 3.1 Tampilkan daftar produk beserta nama kategorinya
SELECT p.product_name, pc.category_name
FROM products p INNER JOIN product_categories pc
ON p.category_id = pc.category_id;

-- 3.2 Tampilkan semua kategori meskipun belum memiliki produk
SELECT pc.category_name, p.product_name
FROM product_categories pc LEFT JOIN products p
ON pc.category_id = p.category_id;

-- 3.3 Tampilkan semua user meskipun belum pernah membeli produk
SELECT u.name, t.buyer_id
FROM users u LEFT JOIN transactions t
ON u.user_id = t.buyer_id;

-- 3.4 Tampilkan daftar transaksi beserta nama buyer
SELECT t.transaction_id, t.total_price, u.name
FROM transactions t INNER JOIN users u
ON t.buyer_id = u.user_id;

-- 3.5 Tampilkan daftar produk beserta nama user yang mengupload produk tersebut
SELECT p.product_name, u.name
FROM products p INNER JOIN users u
ON p.seller_id = u.user_id;









