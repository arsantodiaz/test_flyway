-- V3__Add_Department_Column.sql

-- 1. Tambah kolom baru
ALTER TABLE Employees
ADD Department NVARCHAR(50);

-- 2. Update data yang sudah ada (Data Migration)
-- Kita set default department ke 'General' untuk data lama
UPDATE Employees
SET Department = 'General'
WHERE Department IS NULL;

-- 3. Ubah kolom menjadi NOT NULL setelah data diisi
ALTER TABLE Employees
ALTER COLUMN Department NVARCHAR(50) NOT NULL;