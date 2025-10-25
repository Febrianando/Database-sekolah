
-- sekolah.sql
-- Tugas Project Backend: Database & Version Control (Part 1)
-- Script ini membuat database 'sekolah', tabel, relasi, mengisi data contoh,
-- menjalankan query SELECT (termasuk JOIN & GROUP BY), serta contoh UPDATE & DELETE.

-- 1) Membuat Database dan memilihnya
DROP DATABASE IF EXISTS sekolah;
CREATE DATABASE sekolah;
USE sekolah;

-- 2) Membuat Tabel & Relasi
-- Tabel siswa
CREATE TABLE siswa (
  id INT AUTO_INCREMENT PRIMARY KEY,
  nama VARCHAR(100) NOT NULL,
  umur INT,
  jurusan VARCHAR(50)
) ENGINE=InnoDB;

-- Tabel nilai
CREATE TABLE nilai (
  id INT AUTO_INCREMENT PRIMARY KEY,
  siswa_id INT NOT NULL,
  mata_pelajaran VARCHAR(100) NOT NULL,
  nilai INT,
  CONSTRAINT fk_nilai_siswa
    FOREIGN KEY (siswa_id) REFERENCES siswa(id)
    ON UPDATE CASCADE
    ON DELETE CASCADE
) ENGINE=InnoDB;

-- 3) Isi Data (INSERT) - minimal 5 siswa + nilai masing-masing
INSERT INTO siswa (nama, umur, jurusan) VALUES
('Andi', 16, 'IPA'),
('Budi', 17, 'IPS'),
('Citra', 16, 'IPA'),
('Dewa', 17, 'IPS'),
('Eka', 16, 'IPA');

-- Nilai untuk setiap siswa (masing-masing min 3 mapel)
-- Andi (id=1)
INSERT INTO nilai (siswa_id, mata_pelajaran, nilai) VALUES
(1, 'Matematika', 85),
(1, 'Fisika', 88),
(1, 'Bahasa Inggris', 82);

-- Budi (id=2)
INSERT INTO nilai (siswa_id, mata_pelajaran, nilai) VALUES
(2, 'Matematika', 78),
(2, 'Ekonomi', 90),
(2, 'Bahasa Inggris', 86);

-- Citra (id=3)
INSERT INTO nilai (siswa_id, mata_pelajaran, nilai) VALUES
(3, 'Matematika', 92),
(3, 'Kimia', 89),
(3, 'Bahasa Indonesia', 88);

-- Dewa (id=4)
INSERT INTO nilai (siswa_id, mata_pelajaran, nilai) VALUES
(4, 'Sejarah', 80),
(4, 'Sosiologi', 84),
(4, 'Bahasa Inggris', 79);

-- Eka (id=5)
INSERT INTO nilai (siswa_id, mata_pelajaran, nilai) VALUES
(5, 'Matematika', 95),
(5, 'Fisika', 91),
(5, 'Kimia', 93);

-- 4) Query Data (SELECT)
-- a) Tampilkan semua siswa
SELECT * FROM siswa;

-- b) Tampilkan nama siswa dengan jurusan IPA
SELECT nama FROM siswa WHERE jurusan = 'IPA';

-- c) Tampilkan nilai rata-rata tiap siswa (JOIN + GROUP BY)
SELECT s.id, s.nama, AVG(n.nilai) AS rata_nilai
FROM siswa s
JOIN nilai n ON s.id = n.siswa_id
GROUP BY s.id, s.nama
ORDER BY s.id;

-- 5) Update & Delete
-- Update jurusan salah satu siswa (contoh: ubah Budi menjadi 'IPA')
UPDATE siswa
SET jurusan = 'IPA'
WHERE nama = 'Budi';

-- Hapus satu data nilai siswa (contoh: hapus satu nilai milik Dewa pada mapel 'Sejarah')
DELETE FROM nilai
USING nilai
JOIN siswa ON nilai.siswa_id = siswa.id
WHERE siswa.nama = 'Dewa' AND nilai.mata_pelajaran = 'Sejarah';

-- (Opsional) Cek ulang rata-rata setelah perubahan
SELECT s.id, s.nama, AVG(n.nilai) AS rata_nilai_setelah_perubahan
FROM siswa s
JOIN nilai n ON s.id = n.siswa_id
GROUP BY s.id, s.nama
ORDER BY s.id;
