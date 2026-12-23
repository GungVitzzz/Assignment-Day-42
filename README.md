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
