A. Transaction Data
1. Tabel orders

Mencatat transaksi pembelian pelanggan.
Kolom	Tipe Data	Keterangan
order_id	BIGINT	Primary Key
customer_id	BIGINT	Foreign Key
employee_id	BIGINT	Foreign Key
order_date	DATETIME	Tanggal transaksi
order_status	VARCHAR(30)	Status pesanan
total_amount	DECIMAL(15,2)	Total transaksi
created_at	DATETIME	Waktu dibuat

2. Tabel order_items

Mencatat produk yang dibeli dalam setiap transaksi.
Kolom	Tipe Data	Keterangan
order_item_id	BIGINT	Primary Key
order_id	BIGINT	Foreign Key
product_id	BIGINT	Foreign Key
quantity	INT	Jumlah produk
unit_price	DECIMAL(15,2)	Harga saat transaksi
subtotal	DECIMAL(15,2)	Total per produk

3. Tabel payments

Mencatat pembayaran pelanggan.
Kolom	Tipe Data	Keterangan
payment_id	BIGINT	Primary Key
order_id	BIGINT	Foreign Key
payment_date	DATETIME	Tanggal pembayaran
payment_method	VARCHAR(30)	Metode pembayaran
amount	DECIMAL(15,2)	Jumlah pembayaran
payment_status	VARCHAR(30)	Status pembayaran

B. Inventory Data
4. Tabel warehouses

Mencatat lokasi penyimpanan produk.
Kolom	Tipe Data	Keterangan
warehouse_id	BIGINT	Primary Key
warehouse_name	VARCHAR(100)	Nama gudang
address	VARCHAR(255)	Alamat gudang
city	VARCHAR(100)	Kota
created_at	DATETIME	Waktu dibuat

5. Tabel inventory

Mencatat jumlah stok produk di setiap gudang.
Kolom	Tipe Data	Keterangan
inventory_id	BIGINT	Primary Key
product_id	BIGINT	Foreign Key
warehouse_id	BIGINT	Foreign Key
quantity	INT	Jumlah stok
updated_at	DATETIME	Waktu diperbarui

6. Tabel stock_movements

Mencatat setiap perubahan stok.
Kolom	Tipe Data	Keterangan
movement_id	BIGINT	Primary Key
product_id	BIGINT	Foreign Key
warehouse_id	BIGINT	Foreign Key
movement_type	VARCHAR(30)	IN, OUT, ADJUSTMENT
quantity	INT	Jumlah perubahan
movement_date	DATETIME	Tanggal perubahan
notes	VARCHAR(255)	Keterangan

## C. Hubungan Antar Tabel

Berikut relasi antar tabel dalam database RetailOps:

| Relasi | Jenis |
|---|---|
| customers → orders | One-to-Many (1:N) |
| employees → orders | One-to-Many (1:N) |
| orders → order_items | One-to-Many (1:N) |
| products → order_items | One-to-Many (1:N) |
| orders → payments | One-to-Many (1:N) |
| products → inventory | One-to-Many (1:N) |
| warehouses → inventory | One-to-Many (1:N) |
| products → stock_movements | One-to-Many (1:N) |
| warehouses → stock_movements | One-to-Many (1:N) |

## D. Database Constraints

### 1. Tabel customers
Kolom	Constraint	Alasan
customer_id	PRIMARY KEY, AUTO_INCREMENT	ID unik setiap pelanggan
first_name	NOT NULL	Nama depan wajib diisi
last_name	NOT NULL	Nama belakang wajib diisi
email	UNIQUE, NOT NULL	Email wajib diisi dan tidak boleh duplikat
phone	UNIQUE	Nomor telepon tidak boleh duplikat
address	NULL	Alamat boleh kosong
city	NULL	Kota boleh kosong
created_at	DEFAULT CURRENT_TIMESTAMP	Waktu dibuat otomatis
updated_at	DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP	Waktu diperbarui otomatis setiap kali data berubah

### 2. Tabel employees
Kolom	Constraint	Alasan
employee_id	PRIMARY KEY, AUTO_INCREMENT	ID unik setiap karyawan
first_name	NOT NULL	Nama depan wajib diisi
last_name	NOT NULL	Nama belakang wajib diisi
email	UNIQUE, NOT NULL	Email wajib diisi dan tidak boleh duplikat
phone	UNIQUE	Nomor telepon tidak boleh duplikat
position	NOT NULL	Jabatan wajib diisi
hire_date	NOT NULL	Tanggal masuk wajib diisi
status	NOT NULL, DEFAULT 'ACTIVE'	Status karyawan otomatis aktif
updated_at	DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP	Waktu diperbarui otomatis setiap kali data berubah

### 3. Tabel categories
Kolom	Constraint	Alasan
category_id	PRIMARY KEY, AUTO_INCREMENT	ID unik setiap kategori
category_name	NOT NULL, UNIQUE	Nama kategori wajib diisi dan tidak boleh duplikat
description	NULL	Deskripsi boleh kosong
created_at	DEFAULT CURRENT_TIMESTAMP	Waktu dibuat otomatis

### 4. Tabel suppliers
Kolom	Constraint	Alasan
supplier_id	PRIMARY KEY, AUTO_INCREMENT	ID unik setiap supplier
supplier_name	NOT NULL	Nama supplier wajib diisi
email	UNIQUE	Email supplier tidak boleh duplikat
phone	UNIQUE	Nomor telepon tidak boleh duplikat
address	NULL	Alamat boleh kosong
city	NULL	Kota boleh kosong
created_at	DEFAULT CURRENT_TIMESTAMP	Waktu dibuat otomatis

### 5. Tabel products
Kolom	Constraint	Alasan
product_id	PRIMARY KEY, AUTO_INCREMENT	ID unik setiap produk
category_id	FOREIGN KEY, NOT NULL	Menghubungkan produk dengan kategori
supplier_id	FOREIGN KEY, NOT NULL	Menghubungkan produk dengan supplier
sku	UNIQUE, NOT NULL	Kode produk tidak boleh duplikat
product_name	NOT NULL	Nama produk wajib diisi
description	NULL	Deskripsi boleh kosong
purchase_price	NOT NULL, CHECK (purchase_price >= 0)	Harga beli tidak boleh negatif
selling_price	NOT NULL, CHECK (selling_price >= 0)	Harga jual tidak boleh negatif
status	NOT NULL, DEFAULT 'ACTIVE'	Status produk otomatis aktif
created_at	DEFAULT CURRENT_TIMESTAMP	Waktu dibuat otomatis
updated_at	DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP	Waktu diperbarui otomatis

### 6. Tabel orders
Kolom	Constraint	Alasan
order_id	PRIMARY KEY, AUTO_INCREMENT	ID unik setiap pesanan
customer_id	FOREIGN KEY, NOT NULL	Menghubungkan pesanan dengan pelanggan
employee_id	FOREIGN KEY, NOT NULL	Menghubungkan pesanan dengan karyawan
order_date	NOT NULL, DEFAULT CURRENT_TIMESTAMP	Tanggal pesanan otomatis tercatat
order_status	NOT NULL, DEFAULT 'PENDING'	Status awal pesanan
total_amount	NOT NULL, DEFAULT 0, CHECK (total_amount >= 0)	Total transaksi tidak boleh negatif
created_at	DEFAULT CURRENT_TIMESTAMP	Waktu data dibuat

### 7. Tabel order_items
Kolom	Constraint	Alasan
order_item_id	PRIMARY KEY, AUTO_INCREMENT	ID unik setiap detail pesanan
order_id	FOREIGN KEY, NOT NULL	Menghubungkan detail dengan pesanan
product_id	FOREIGN KEY, NOT NULL	Menghubungkan detail dengan produk
quantity	NOT NULL, CHECK (quantity > 0)	Jumlah produk harus lebih dari nol
unit_price	NOT NULL, CHECK (unit_price >= 0)	Harga saat transaksi tidak boleh negatif
subtotal	NOT NULL, CHECK (subtotal >= 0), CHECK (subtotal = quantity * unit_price)	Subtotal tidak boleh negatif dan harus sesuai perhitungan jumlah dikalikan harga satuan

### 8. Tabel payments
Kolom	Constraint	Alasan
payment_id	PRIMARY KEY, AUTO_INCREMENT	ID unik setiap pembayaran
order_id	FOREIGN KEY, NOT NULL	Menghubungkan pembayaran dengan pesanan
payment_date	NOT NULL, DEFAULT CURRENT_TIMESTAMP	Tanggal pembayaran otomatis tercatat
payment_method	NOT NULL	Metode pembayaran wajib diisi
amount	NOT NULL, CHECK (amount > 0)	Jumlah pembayaran harus lebih dari nol
payment_status	NOT NULL, DEFAULT 'PENDING'	Status awal pembayaran

### 9. Tabel warehouses
Kolom	Constraint	Alasan
warehouse_id	PRIMARY KEY, AUTO_INCREMENT	ID unik setiap gudang
warehouse_name	NOT NULL	Nama gudang wajib diisi
address	NOT NULL	Alamat gudang wajib diisi
city	NOT NULL	Kota gudang wajib diisi
created_at	DEFAULT CURRENT_TIMESTAMP	Waktu dibuat otomatis

### 10. Tabel inventory
Kolom	Constraint	Alasan
inventory_id	PRIMARY KEY, AUTO_INCREMENT	ID unik setiap catatan stok
product_id	FOREIGN KEY, NOT NULL	Menghubungkan stok dengan produk
warehouse_id	FOREIGN KEY, NOT NULL	Menghubungkan stok dengan gudang
quantity	NOT NULL, DEFAULT 0, CHECK (quantity >= 0)	Jumlah stok tidak boleh negatif
updated_at	DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP	Waktu diperbarui otomatis
product_id + warehouse_id	UNIQUE	Mencegah produk yang sama tercatat dua kali di gudang yang sama

### 11. Tabel stock_movements
Kolom	Constraint	Alasan
movement_id	PRIMARY KEY, AUTO_INCREMENT	ID unik setiap perubahan stok
product_id	FOREIGN KEY, NOT NULL	Menghubungkan perubahan stok dengan produk
warehouse_id	FOREIGN KEY, NOT NULL	Menghubungkan perubahan stok dengan gudang
movement_type	NOT NULL, CHECK (movement_type IN ('IN', 'OUT', 'ADJUSTMENT'))	Jenis perubahan stok harus sesuai pilihan
quantity	NOT NULL, CHECK (quantity > 0)	Jumlah perubahan harus lebih dari nol
movement_date	NOT NULL, DEFAULT CURRENT_TIMESTAMP	Waktu perubahan stok otomatis tercatat
notes	NULL	Keterangan tambahan boleh kosong
