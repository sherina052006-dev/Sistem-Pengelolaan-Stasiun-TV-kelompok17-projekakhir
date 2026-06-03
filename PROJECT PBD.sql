CREATE DATABASE stasiun_tv;
USE stasiun_tv;

CREATE TABLE channel (
    channel_id INT AUTO_INCREMENT PRIMARY KEY,
    nama_channel VARCHAR(100),
    lokasi VARCHAR(100),
    frekuensi VARCHAR(50)
);

CREATE TABLE program (
    program_id INT AUTO_INCREMENT PRIMARY KEY,
    judul VARCHAR(100),
    jenis VARCHAR(50),
    durasi INT,
    rating FLOAT,
    status VARCHAR(50)
);


CREATE TABLE karyawan (
    karyawan_id INT AUTO_INCREMENT PRIMARY KEY,
    nama VARCHAR(100),
    jabatan VARCHAR(100)
);

CREATE TABLE penonton (
    penonton_id INT AUTO_INCREMENT PRIMARY KEY,
    nama VARCHAR(100),
    umur INT,
    kota VARCHAR(100),
    feedback VARCHAR(255)
);

CREATE TABLE kategori_program (
    kategori_id INT AUTO_INCREMENT PRIMARY KEY,
    nama_kategori VARCHAR(100),
    deskripsi VARCHAR(255)
);

CREATE TABLE iklan (
    iklan_id INT AUTO_INCREMENT PRIMARY KEY,
    perusahaan VARCHAR(100),
    produk VARCHAR(100),
    durasi INT,
    slot_tayang DATETIME,
    channel_id INT,

    FOREIGN KEY (channel_id) REFERENCES channel(channel_id)
);

CREATE TABLE jadwal_siaran (
    jadwal_id INT AUTO_INCREMENT PRIMARY KEY,
    program_id INT,
    channel_id INT,
    tanggal DATE,
    jam_mulai TIME,
    jam_selesai TIME,

    FOREIGN KEY (program_id) REFERENCES program(program_id),
    FOREIGN KEY (channel_id) REFERENCES channel(channel_id)
);

CREATE TABLE produksi (
    produksi_id INT AUTO_INCREMENT PRIMARY KEY,
    program_id INT,
    karyawan_id INT,
    anggaran DECIMAL(12,2),
    lokasi_syuting VARCHAR(100),

    FOREIGN KEY (program_id) REFERENCES program(program_id),
    FOREIGN KEY (karyawan_id) REFERENCES karyawan(karyawan_id)
);

INSERT INTO channel (nama_channel, lokasi, frekuensi) VALUES
('Metro TV', 'Jakarta', '101.1 MHz'),
('RCTI', 'Jakarta', '102.2 MHz'),
('SCTV', 'Bandung', '103.3 MHz'),
('Indosiar', 'Surabaya', '104.4 MHz'),
('Trans TV', 'Jakarta', '105.5 MHz'),
('Trans7', 'Yogyakarta', '106.6 MHz'),
('TV One', 'Medan', '107.7 MHz'),
('MNCTV', 'Semarang', '108.8 MHz'),
('Kompas TV', 'Makassar', '109.9 MHz'),
('NET TV', 'Bali', '110.0 MHz');

INSERT INTO program (judul, jenis, durasi, rating, status) VALUES
('Berita Pagi', 'News', 60, 8.5, 'Aktif'),
('Drama Cinta', 'Drama', 90, 7.8, 'Aktif'),
('Komedi Lucu', 'Comedy', 45, 8.0, 'Aktif'),
('Film Action', 'Movie', 120, 9.1, 'Aktif'),
('Talkshow Malam', 'Talkshow', 60, 7.2, 'Aktif'),
('Olahraga Hari Ini', 'Sport', 90, 8.7, 'Aktif'),
('Musik Indonesia', 'Music', 60, 7.5, 'Aktif'),
('Kartun Anak', 'Animation', 30, 8.9, 'Aktif'),
('Reality Show', 'Reality', 75, 6.8, 'Nonaktif'),
('Dokumenter Alam', 'Documentary', 50, 9.0, 'Aktif');

INSERT INTO karyawan (nama, jabatan) VALUES
('Andi Saputra', 'Presenter'),
('Budi Santoso', 'Editor'),
('Citra Dewi', 'Kameramen'),
('Doni Wijaya', 'Sutradara'),
('Eka Putri', 'Produser'),
('Fajar Hidayat', 'Reporter'),
('Gina Maharani', 'Penulis Naskah'),
('Hendra Gunawan', 'Teknisi'),
('Intan Permata', 'Make Up Artist'),
('Joko Susilo', 'Operator');

INSERT INTO produksi (program_id, karyawan_id, anggaran, lokasi_syuting) VALUES
(1,1,5000000,'Jakarta'),
(2,2,7000000,'Bandung'),
(3,3,4000000,'Surabaya'),
(4,4,15000000,'Bali'),
(5,5,6000000,'Jakarta'),
(6,6,8000000,'Yogyakarta'),
(7,7,4500000,'Semarang'),
(8,8,3500000,'Medan'),
(9,9,10000000,'Makassar'),
(10,10,9000000,'Papua');


INSERT INTO jadwal_siaran 
(program_id, channel_id, tanggal, jam_mulai, jam_selesai) VALUES
(1,1,'2026-05-01','06:00:00','07:00:00'),
(2,2,'2026-05-01','19:00:00','20:30:00'),
(3,3,'2026-05-02','18:00:00','18:45:00'),
(4,4,'2026-05-02','21:00:00','23:00:00'),
(5,5,'2026-05-03','22:00:00','23:00:00'),
(6,6,'2026-05-03','15:00:00','16:30:00'),
(7,7,'2026-05-04','20:00:00','21:00:00'),
(8,8,'2026-05-04','07:00:00','07:30:00'),
(9,9,'2026-05-05','16:00:00','17:15:00'),
(10,10,'2026-05-05','10:00:00','10:50:00');

INSERT INTO iklan 
(perusahaan, produk, durasi, slot_tayang, channel_id) VALUES
('Indomie','Mi Instan',30,'2026-05-01 18:00:00',1),
('Aqua','Air Mineral',20,'2026-05-01 19:00:00',2),
('Samsung','Smartphone',45,'2026-05-02 20:00:00',3),
('Honda','Motor',60,'2026-05-02 21:00:00',4),
('Tokopedia','Marketplace',30,'2026-05-03 17:00:00',5),
('Shopee','Belanja Online',25,'2026-05-03 18:00:00',6),
('Wardah','Kosmetik',35,'2026-05-04 19:00:00',7),
('Telkomsel','Internet',40,'2026-05-04 20:00:00',8),
('BCA','Banking',50,'2026-05-05 21:00:00',9),
('Gojek','Transportasi',30,'2026-05-05 22:00:00',10);

INSERT INTO penonton (nama, umur, kota, feedback) VALUES
('Rina',20,'Jakarta','Program sangat menarik'),
('Bambang',25,'Bandung','Kualitas gambar bagus'),
('Siti',19,'Surabaya','Acara sangat menghibur'),
('Andika',30,'Bali','Iklan terlalu banyak'),
('Maya',22,'Semarang','Presenter bagus'),
('Rudi',27,'Medan','Program olahraga keren'),
('Dina',18,'Makassar','Kartun anak sangat lucu'),
('Aldi',24,'Yogyakarta','Talkshow sangat informatif'),
('Putri',21,'Jakarta','Film action sangat seru'),
('Jihan',26,'Bandung','Dokumenter sangat edukatif');

INSERT INTO kategori_program (nama_kategori, deskripsi) VALUES
('News', 'Program berita dan informasi'),
('Drama', 'Program drama dan sinetron'),
('Comedy', 'Program hiburan komedi'),
('Sport', 'Program olahraga'),
('Music', 'Program musik dan konser'),
('Movie', 'Film layar lebar'),
('Reality Show', 'Acara reality show'),
('Documentary', 'Program dokumenter'),
('Animation', 'Program kartun dan animasi'),
('Talkshow', 'Program wawancara dan diskusi');

UPDATE program 
SET rating = 9.5 
WHERE judul = 'Film Action';

UPDATE iklan 
SET durasi = 45 
WHERE perusahaan = 'Indomie' AND produk = 'Mi Instan';

DELETE FROM penonton 
WHERE nama = 'Andika';

SELECT judul, jenis, durasi, rating 
FROM program 
WHERE status = 'Aktif' 
ORDER BY rating DESC 
LIMIT 5;

SELECT kota, COUNT(*) as jumlah_penonton 
FROM penonton 
GROUP BY kota 
ORDER BY jumlah_penonton DESC;

SELECT 
    j.tanggal, 
    j.jam_mulai, 
    j.jam_selesai, 
    p.judul AS nama_program, 
    c.nama_channel 
FROM jadwal_siaran j
JOIN program p ON j.program_id = p.program_id
JOIN channel c ON j.channel_id = c.channel_id
ORDER BY j.tanggal, j.jam_mulai;

SELECT 
    k.nama AS nama_karyawan, 
    k.jabatan, 
    p.judul AS acara_tv, 
    pr.lokasi_syuting, 
    pr.anggaran
FROM produksi pr
JOIN karyawan k ON pr.karyawan_id = k.karyawan_id
JOIN program p ON pr.program_id = p.program_id;

SELECT judul, jenis, durasi 
FROM program 
WHERE durasi > (
    SELECT AVG(durasi) 
    FROM program
);

SELECT nama, jabatan 
FROM karyawan 
WHERE karyawan_id IN (
    SELECT karyawan_id 
    FROM produksi 
    WHERE anggaran = (SELECT MAX(anggaran) FROM produksi)
);

CREATE VIEW view_jadwal_iklan AS
SELECT 
    i.perusahaan, 
    i.produk, 
    i.slot_tayang, 
    i.durasi, 
    c.nama_channel, 
    c.lokasi
FROM iklan i
JOIN channel c ON i.channel_id = c.channel_id;

SELECT * FROM view_jadwal_iklan 
WHERE perusahaan = 'Tokopedia' OR perusahaan = 'Shopee';

CREATE VIEW view_performa_program AS
SELECT 
    judul, 
    jenis, 
    rating, 
    status 
FROM program
WHERE rating >= 8.0;

SELECT * FROM view_performa_program ORDER BY rating DESC;