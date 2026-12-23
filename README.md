## Sebelum Index

### 1. Harga antara 50.000 sampai 200.000

```sql
EXPLAIN SELECT * FROM products p
WHERE p.price BETWEEN 50000 AND 200000;
```

Hasil EXPLAIN:

```
-> Filter: (p.price between 50000 and 200000)  (cost=1.75 rows=1.67)
    -> Table scan on p  (cost=1.75 rows=15)
```

### 2. 5 produk dengan harga tertinggi

```sql
EXPLAIN SELECT * FROM products p
ORDER BY p.price DESC
LIMIT 5;
```

Hasil EXPLAIN:

```
-> Limit: 5 row(s)  (cost=1.75 rows=5)
    -> Sort: p.price DESC, limit input to 5 row(s) per chunk  (cost=1.75 rows=15)
        -> Table scan on p  (cost=1.75 rows=15)
```

### 3. Stok 0 atau harga di atas 500.000

```sql
EXPLAIN SELECT * FROM products p
WHERE p.stock = 0 OR p.price > 500000;
```

Hasil EXPLAIN:

```
-> Filter: ((p.stock = 0) or (p.price > 500000.00))  (cost=1.75 rows=6)
    -> Table scan on p  (cost=1.75 rows=15)
```

## Pembuatan Index

```sql
CREATE INDEX idx_products_price ON products(price);
CREATE INDEX idx_products_stock ON products(stock);
```

Hasil `SHOW INDEX FROM products`:

| Key_name           | Column_name | Non_unique | Index_type |
| ------------------ | ----------- | ---------- | ---------- |
| PRIMARY            | product_id  | 0          | BTREE      |
| category_id        | category_id | 1          | BTREE      |
| seller_id          | seller_id   | 1          | BTREE      |
| idx_products_price | price       | 1          | BTREE      |
| idx_products_stock | stock       | 1          | BTREE      |

## Setelah Index

### 1. Harga antara 50.000 sampai 200.000

```sql
EXPLAIN SELECT * FROM products p
WHERE p.price BETWEEN 50000 AND 200000;
```

Hasil EXPLAIN:

```
-> Index range scan on p using idx_products_price over (50000.00 <= price <= 200000.00), with index condition: (p.price between 50000 and 200000)  (cost=4.31 rows=9)
```

### 2. 5 produk dengan harga tertinggi

```sql
EXPLAIN SELECT * FROM products p
ORDER BY p.price DESC
LIMIT 5;
```

Hasil EXPLAIN:

```
-> Limit: 5 row(s)  (cost=1.75 rows=5)
    -> Sort: p.price DESC, limit input to 5 row(s) per chunk  (cost=1.75 rows=15)
        -> Table scan on p  (cost=1.75 rows=15)
```

### 3. Stok 0 atau harga di atas 500.000

```sql
EXPLAIN SELECT * FROM products p
WHERE p.stock = 0 OR p.price > 500000;
```

Hasil EXPLAIN:

```
-> Filter: ((p.stock = 0) or (p.price > 500000.00))  (cost=3.77 rows=6)
    -> Sort-deduplicate by row ID  (cost=3.77 rows=6)
        -> Index range scan on p using idx_products_stock over (stock = 0)  (cost=0.56 rows=3)
        -> Index range scan on p using idx_products_price over (500000.00 < price)  (cost=0.561 rows=3)
```

## Perbandingan

| Query | Sebelum Index     | Sesudah Index                                                | Cost        | Estimasi Baris |
| ----- | ----------------- | ------------------------------------------------------------ | ----------- | -------------- |
| 1     | Table scan        | Index range scan (idx_products_price)                        | 1.75 → 4.31 | 1.67 → 9       |
| 2     | Table scan + sort | Tidak berubah                                                | 1.75 → 1.75 | 15 → 15        |
| 3     | Table scan        | Index range scan (idx_products_stock dan idx_products_price) | 1.75 → 3.77 | 6 → 6          |

## Interpretasi

**Query 1.** MySQL memakai `idx_products_price` dan hanya membaca rentang harga 50.000 sampai 200.000. Estimasi baris menjadi 9, sama dengan hasil sebenarnya (sebelumnya 1.67). Cost justru naik dari 1.75 menjadi 4.31, karena pada tabel 15 baris membaca seluruh tabel sudah murah, sedangkan lewat index setiap baris tetap harus diambil dari tabel.

**Query 2.** Index tidak dipakai dan rencana eksekusi sama seperti sebelumnya. Query ini mengambil 5 dari 15 baris, dan pada tabel sekecil ini MySQL menilai table scan lalu sort lebih murah daripada membaca index.

**Query 3.** Kedua kondisi `OR` dikerjakan dengan index masing-masing: `idx_products_stock` untuk `stock = 0` (3 baris) dan `idx_products_price` untuk `price > 500000` (3 baris). Hasilnya digabung dan duplikatnya dihapus. Cost naik dari 1.75 menjadi 3.77 karena ada proses penggabungan tersebut.

**Kesimpulan.** Index dipakai pada query 1 dan 3, tetapi dengan 15 baris belum ada penurunan cost. Manfaatnya baru terlihat pada tabel yang jauh lebih besar, saat index memungkinkan MySQL melewati sebagian besar baris.
