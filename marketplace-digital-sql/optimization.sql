-- BAGIAN EXPLAIN

-- QUERY TARGET 1
EXPLAIN SELECT * FROM products p
WHERE p.price BETWEEN 50000 AND 200000;

-- QUERY TARGET 2
EXPLAIN SELECT * FROM products p
ORDER BY p.price DESC 
LIMIT 5;

-- QUERY TARGET 3
EXPLAIN SELECT * FROM products p
WHERE p.stock = 0 OR p.price > 500000;

-- BAGIAN INDEXING

-- Index untuk kolom price
CREATE INDEX idx_products_price ON products(price);
CREATE INDEX idx_products_stock ON products(stock);
SHOW INDEX FROM products;
