USE marketplace_digital;

INSERT INTO users (name, email, password) VALUES
('Andi Pratama', 'andi.pratama@mail.com', 'hashed_pw_01'),
('Budi Santoso', 'budi.santoso@mail.com', 'hashed_pw_02'),
('Citra Lestari', 'citra.lestari@mail.com', 'hashed_pw_03'),
('Dewi Anggraini', 'dewi.anggraini@mail.com', 'hashed_pw_04'),
('Eko Wijaya', 'eko.wijaya@mail.com', 'hashed_pw_05'),
('Fitri Handayani', 'fitri.handayani@mail.com', 'hashed_pw_06'),
('Gunawan Saputra', 'gunawan.saputra@mail.com', 'hashed_pw_07'),
('Hana Permata', 'hana.permata@mail.com', 'hashed_pw_08'),
('Indra Kurniawan', 'indra.kurniawan@mail.com', 'hashed_pw_09'),
('Joko Susilo', 'joko.susilo@mail.com', 'hashed_pw_10'),
('Kartika Sari', 'kartika.sari@mail.com', 'hashed_pw_11'),
('Lukman Hakim', 'lukman.hakim@mail.com', 'hashed_pw_12');

INSERT INTO product_categories (category_name) VALUES
('E-book'),
('Template'),
('Software'),
('Course Video'),
('Desain Grafis'),
('Musik & Audio'),
('Font'),
('Foto Stok'),
('Game Asset'),
('Aplikasi Mobile');

INSERT INTO products (product_name, description, price, stock, category_id, seller_id) VALUES
('Panduan Belajar Python Dasar', 'E-book pemrograman Python untuk pemula', 75000, 100, 1, 1),
('E-book Digital Marketing 2025', 'Strategi pemasaran digital terbaru', 50000, 80, 1, 5),
('Kumpulan Soal CPNS', 'Latihan soal TWK, TIU, dan TKP', 35000, 0, 1, 2),
('Panduan Investasi Pemula', 'Dasar investasi saham dan reksa dana', 90000, 60, 1, 2),
('Template CV Profesional', 'Template CV format Word dan PDF', 45000, 200, 2, 2),
('Template Presentasi Bisnis', 'Template PowerPoint untuk pitch deck', 120000, 50, 2, 3),
('Template Notion Produktivitas', 'Template Notion untuk manajemen tugas', 65000, 0, 2, 3),
('Template Laporan Keuangan Excel', 'Template pembukuan sederhana', 85000, 40, 2, 3),
('Aplikasi Kasir Desktop', 'Aplikasi kasir untuk UMKM', 750000, 15, 3, 4),
('Plugin WordPress Premium', 'Plugin toko online untuk WordPress', 550000, 25, 3, 4),
('Script Toko Online PHP', 'Source code toko online berbasis PHP', 300000, 10, 3, 4),
('Kursus Video Editing Dasar', 'Video tutorial editing untuk pemula', 199000, 30, 4, 1),
('Kursus UI/UX Design', 'Video tutorial desain UI/UX lengkap', 650000, 20, 4, 1),
('Paket Ikon Vektor', '500 ikon vektor format SVG dan AI', 150000, 70, 5, 3),
('Mockup Kemasan Produk', 'Mockup kemasan format PSD', 95000, 0, 5, 2);

INSERT INTO transactions (buyer_id, product_id, quantity, total_price, status) VALUES
(5, 1, 1, 75000, 'paid'),
(6, 5, 1, 45000, 'paid'),
(7, 9, 1, 750000, 'paid'),
(8, 2, 2, 100000, 'paid'),
(9, 6, 1, 120000, 'paid'),
(10, 12, 1, 199000, 'pending'),
(5, 14, 1, 150000, 'paid'),
(6, 10, 1, 550000, 'paid'),
(7, 4, 1, 90000, 'cancelled'),
(8, 13, 1, 650000, 'paid'),
(9, 8, 2, 170000, 'paid'),
(10, 11, 1, 300000, 'paid'),
(1, 5, 1, 45000, 'paid'),
(2, 6, 1, 120000, 'paid'),
(3, 1, 1, 75000, 'pending');