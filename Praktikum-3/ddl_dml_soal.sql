
-- ### DDL (Data Definition Language) ###

CREATE TABLE Pasien (
    id_pasien CHAR(5) PRIMARY KEY,
    nama_pasien VARCHAR(100) NOT NULL,
    tgl_lahir DATE NOT NULL,
    jenis_kelamin CHAR(1) NOT NULL,
    alamat VARCHAR(255) NOT NULL
);

CREATE TABLE Dokter (
    id_dokter CHAR(4) PRIMARY KEY,
    nama_dokter VARCHAR(100) NOT NULL,
    spesialisasi VARCHAR(50) NOT NULL,
    gaji NUMERIC(10, 2) NOT NULL
);

CREATE TABLE Kamar (
    id_kamar CHAR(4) PRIMARY KEY,
    no_kamar VARCHAR(10) NOT NULL,
    kelas VARCHAR(20) NOT NULL,
    biaya_harian NUMERIC(10, 2) NOT NULL
);

CREATE TABLE Kunjungan (
    id_kunjungan CHAR(8) PRIMARY KEY,
    id_pasien CHAR(5) NOT NULL,
    id_dokter CHAR(4) NOT NULL,
    id_kamar CHAR(4) NULL, 
    tgl_masuk TIMESTAMP NOT NULL,
    tgl_keluar TIMESTAMP NULL,
    diagnosis VARCHAR(255) NOT NULL,
    FOREIGN KEY (id_pasien) REFERENCES Pasien(id_pasien),
    FOREIGN KEY (id_dokter) REFERENCES Dokter(id_dokter),
    FOREIGN KEY (id_kamar) REFERENCES Kamar(id_kamar)
);

CREATE TABLE Tindakan (
    id_tindakan CHAR(5) PRIMARY KEY,
    nama_tindakan VARCHAR(100) NOT NULL,
    biaya NUMERIC(12, 2) NOT NULL 
);

CREATE TABLE Detail_Tindakan (
    id_kunjungan CHAR(8) NOT NULL,
    id_tindakan CHAR(5) NOT NULL,
    jumlah INT DEFAULT 1,
    PRIMARY KEY (id_kunjungan, id_tindakan),
    FOREIGN KEY (id_kunjungan) REFERENCES Kunjungan(id_kunjungan),
    FOREIGN KEY (id_tindakan) REFERENCES Tindakan(id_tindakan)
);

CREATE TABLE Obat (
    id_obat CHAR(6) PRIMARY KEY,
    nama_obat VARCHAR(100) NOT NULL,
    pabrik VARCHAR(100) NOT NULL,
    harga_satuan NUMERIC(10, 2) NOT NULL
);

CREATE TABLE Detail_Resep (
    id_kunjungan CHAR(8) NOT NULL,
    id_obat CHAR(6) NOT NULL,
    jumlah INT DEFAULT 1,
    dosis VARCHAR(50) NOT NULL,
    PRIMARY KEY (id_kunjungan, id_obat),
    FOREIGN KEY (id_kunjungan) REFERENCES Kunjungan(id_kunjungan),
    FOREIGN KEY (id_obat) REFERENCES Obat(id_obat)
);

-- ### DML (Data Manipulation Language) ###

INSERT INTO Dokter (id_dokter, nama_dokter, spesialisasi, gaji) VALUES
('D001', 'Dr. Arifin', 'Kardiologi', 25000000.00),
('D002', 'Dr. Budi', 'Bedah Umum', 30000000.00),
('D003', 'Dr. Citra', 'Anak', 18000000.00),
('D004', 'Dr. Dewi', 'Kardiologi', 22000000.00),
('D005', 'Dr. Eka', 'Neurologi', 28000000.00),
('D006', 'Dr. Fajar', 'Umum', 15000000.00),
('D007', 'Dr. Gunawan', 'Bedah Umum', 27000000.00),
('D008', 'Dr. Hesti', 'Gizi', 17000000.00),
('D009', 'Dr. Indra', 'Anak', 19000000.00);

INSERT INTO Kamar (id_kamar, no_kamar, kelas, biaya_harian) VALUES
('K001', '101-A', 'VVIP', 5000000.00),
('K002', '102-A', 'VIP', 3000000.00),
('K003', '201-B', 'Kelas 1', 1500000.00),
('K004', '301-C', 'Kelas 1', 1500000.00),
('K005', '401-D', 'Kelas 1', 1500000.00),
('K006', '302-C', 'Kelas 2', 1000000.00),
('K007', '501-E', 'VIP', 2500000.00);

INSERT INTO Pasien (id_pasien, nama_pasien, tgl_lahir, jenis_kelamin, alamat) VALUES
('P0001', 'Budi Santoso', '1985-04-12', 'L', 'Jl. Merdeka 10, Jakarta'),
('P0002', 'Rina Marlina', '1992-11-20', 'P', 'Jl. Diponegoro 5, Bandung'),
('P0003', 'Agus Setiawan', '2018-01-30', 'L', 'Jl. Sudirman 22, Surabaya'),
('P0004', 'Siti Aminah', '1976-07-08', 'P', 'Jl. Gajah Mada 1, Yogyakarta'),
('P0005', 'Darmawan', '1965-08-17', 'L', 'Jl. Pahlawan 1, Semarang'),
('P0006', 'Elisa Putri', '2021-03-10', 'P', 'Jl. A. Yani 15, Jakarta'); 

INSERT INTO Tindakan (id_tindakan, nama_tindakan, biaya) VALUES
('T0001', 'Konsultasi', 500000.00),
('T0002', 'EKG (Elektrokardiogram)', 1500000.00),
('T0003', 'Operasi Jantung Koroner', 150000000.00),
('T0004', 'Operasi Usus Buntu', 25000000.00),
('T0005', 'Imunisasi DPT', 300000.00),
('T0006', 'MRI Scan Otak', 4000000.00),
('T0007', 'Cek Gula Darah', 150000.00);

INSERT INTO Obat (id_obat, nama_obat, pabrik, harga_satuan) VALUES
('OB0001', 'Paracetamol 500mg', 'Sanbe Farma', 5000.00),
('OB0002', 'Amoxicillin 500mg', 'Kimia Farma', 10000.00),
('OB0003', 'Aspirin 80mg', 'Bayer', 8000.00),
('OB0004', 'Bisoprolol 5mg', 'Merck', 15000.00),
('OB0005', 'Metformin 500mg', 'Dexa Medica', 7000.00);

INSERT INTO Kunjungan (id_kunjungan, id_pasien, id_dokter, id_kamar, tgl_masuk, tgl_keluar, diagnosis) VALUES
('K0000001', 'P0001', 'D001', 'K001', '2025-10-01 08:30:00', '2025-10-05 14:00:00', 'Aritmia'),
('K0000002', 'P0002', 'D002', 'K003', '2025-10-03 11:15:00', '2025-10-06 10:00:00', 'Radang Usus Buntu'),
('K0000003', 'P0003', 'D003', NULL,   '2025-10-04 09:00:00', '2025-10-04 11:00:00', 'Demam dan Flu'),
('K0000004', 'P0004', 'D005', 'K005', '2025-10-05 15:00:00', '2025-10-15 12:00:00', 'Migrain Akut'),
('K0000005', 'P0001', 'D004', NULL,   '2025-10-20 10:00:00', '2025-10-20 11:30:00', 'Kontrol Pasca Operasi'),
('K0000006', 'P0002', 'D007', NULL,   '2025-10-22 13:00:00', '2025-10-22 14:00:00', 'Kontrol Pasca Operasi'),
('K0000007', 'P0005', 'D001', 'K002', '2025-10-25 09:00:00', '2025-10-30 12:00:00', 'Gagal Jantung Kongestif'), 
('K0000008', 'P0006', 'D009', NULL,   '2025-10-26 10:00:00', '2025-10-26 11:00:00', 'Vaksinasi Rutin');

INSERT INTO Detail_Tindakan (id_kunjungan, id_tindakan, jumlah) VALUES
('K0000001', 'T0001', 1), ('K0000001', 'T0002', 1), ('K0000001', 'T0003', 1),
('K0000002', 'T0001', 1), ('K0000002', 'T0004', 1),
('K0000003', 'T0001', 1), ('K0000003', 'T0005', 2),
('K0000004', 'T0001', 1), ('K0000004', 'T0006', 1),
('K0000005', 'T0001', 1),
('K0000006', 'T0001', 1),
('K0000007', 'T0001', 1), ('K0000007', 'T0002', 2),
('K0000008', 'T0001', 1), ('K0000008', 'T0005', 1);

INSERT INTO Detail_Resep (id_kunjungan, id_obat, jumlah, dosis) VALUES
('K0000001', 'OB0003', 30, '1x1 Sehari'), ('K0000001', 'OB0004', 30, '1x1 Sehari'),
('K0000002', 'OB0001', 10, '3x1 Sehari'), ('K0000002', 'OB0002', 15, '3x1 Sehari'),
('K0000003', 'OB0001', 5, '3x1 (Jika Perlu)'),
('K0000004', 'OB0003', 10, '2x1 Sehari'),
('K0000005', 'OB0003', 30, '1x1 Sehari (Lanjutan)'),
('K0000007', 'OB0004', 60, '1x1 Sehari'),
('K0000008', 'OB0001', 3, '3x1 (Jika Demam)');