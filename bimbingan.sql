-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1:3306
-- Generation Time: Jun 22, 2026 at 10:25 AM
-- Server version: 8.4.7
-- PHP Version: 8.3.28

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `bimbingan`
--

-- --------------------------------------------------------

--
-- Table structure for table `bimbingan`
--

DROP TABLE IF EXISTS `bimbingan`;
CREATE TABLE IF NOT EXISTS `bimbingan` (
  `id_bimbingan` int NOT NULL AUTO_INCREMENT,
  `tanggal_bimbingan` date NOT NULL,
  `catatan` text COLLATE utf8mb4_unicode_ci,
  `status_persetujuan` enum('Menunggu','Disetujui','Ditolak') COLLATE utf8mb4_unicode_ci DEFAULT 'Menunggu',
  `id_ta` int NOT NULL,
  `id_dosen` int NOT NULL,
  PRIMARY KEY (`id_bimbingan`),
  KEY `fk_bimbingan_ta` (`id_ta`),
  KEY `fk_bimbingan_dosen` (`id_dosen`)
) ENGINE=MyISAM AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `bimbingan`
--

INSERT INTO `bimbingan` (`id_bimbingan`, `tanggal_bimbingan`, `catatan`, `status_persetujuan`, `id_ta`, `id_dosen`) VALUES
(1, '2026-02-05', 'Perbaiki latar belakang penelitian', 'Disetujui', 1, 1),
(2, '2026-02-06', 'Tambahkan referensi jurnal terbaru', 'Menunggu', 2, 2),
(3, '2026-02-07', 'Metodologi sudah sesuai', 'Disetujui', 3, 3),
(4, '2026-02-08', 'Perjelas diagram sistem', 'Menunggu', 4, 4),
(5, '2026-02-09', 'Dataset perlu ditambah', 'Ditolak', 5, 5),
(6, '2026-02-10', 'Lanjut ke tahap implementasi', 'Disetujui', 6, 6),
(7, '2026-02-11', 'Perbaiki hasil pengujian', 'Menunggu', 7, 7),
(8, '2026-02-12', 'Tambahkan confusion matrix', 'Disetujui', 8, 8),
(9, '2026-02-13', 'Bab 4 perlu direvisi', 'Ditolak', 9, 9),
(10, '2026-02-14', 'Siap seminar proposal', 'Disetujui', 10, 10);

-- --------------------------------------------------------

--
-- Table structure for table `dokumen`
--

DROP TABLE IF EXISTS `dokumen`;
CREATE TABLE IF NOT EXISTS `dokumen` (
  `id_dokumen` int NOT NULL AUTO_INCREMENT,
  `nama_file` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `jenis_dokumen` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tanggal_upload` datetime DEFAULT CURRENT_TIMESTAMP,
  `id_ta` int NOT NULL,
  PRIMARY KEY (`id_dokumen`),
  KEY `fk_dokumen_ta` (`id_ta`)
) ENGINE=MyISAM AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `dokumen`
--

INSERT INTO `dokumen` (`id_dokumen`, `nama_file`, `jenis_dokumen`, `tanggal_upload`, `id_ta`) VALUES
(1, 'proposal_stunting.pdf', 'Proposal', '2026-02-01 09:00:00', 1),
(2, 'proposal_cnn.pdf', 'Proposal', '2026-02-01 09:30:00', 2),
(3, 'laporan_sentimen.pdf', 'Laporan', '2026-02-01 10:00:00', 3),
(4, 'proposal_inventaris.pdf', 'Proposal', '2026-02-01 10:30:00', 4),
(5, 'dataset_hujan.xlsx', 'Dataset', '2026-02-01 11:00:00', 5),
(6, 'laporan_kehadiran.pdf', 'Laporan', '2026-02-01 11:30:00', 6),
(7, 'proposal_rekomendasi.pdf', 'Proposal', '2026-02-01 12:00:00', 7),
(8, 'laporan_hoax.pdf', 'Laporan', '2026-02-01 12:30:00', 8),
(9, 'proposal_beasiswa.pdf', 'Proposal', '2026-02-01 13:00:00', 9),
(10, 'model_yolo.pt', 'Model AI', '2026-02-01 13:30:00', 10);

-- --------------------------------------------------------

--
-- Table structure for table `dosen`
--

DROP TABLE IF EXISTS `dosen`;
CREATE TABLE IF NOT EXISTS `dosen` (
  `id_dosen` int NOT NULL AUTO_INCREMENT,
  `nidn` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `nama` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id_dosen`),
  UNIQUE KEY `nidn` (`nidn`)
) ENGINE=MyISAM AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `dosen`
--

INSERT INTO `dosen` (`id_dosen`, `nidn`, `nama`, `email`) VALUES
(1, '100001', 'Dr. Ahmad Fauzi', 'ahmad@kampus.ac.id'),
(2, '100002', 'Dr. Bambang Setiawan', 'bambang@kampus.ac.id'),
(3, '100003', 'Dr. Citra Dewanti', 'citra.dosen@kampus.ac.id'),
(4, '100004', 'Dr. Dedi Kurniawan', 'dedi@kampus.ac.id'),
(5, '100005', 'Dr. Eka Prasetyo', 'eka@kampus.ac.id'),
(6, '100006', 'Dr. Farah Nabila', 'farah@kampus.ac.id'),
(7, '100007', 'Dr. Gunawan', 'gunawan@kampus.ac.id'),
(8, '100008', 'Dr. Hani Putri', 'hani@kampus.ac.id'),
(9, '100009', 'Dr. Irwan Hidayat', 'irwan@kampus.ac.id'),
(10, '100010', 'Dr. Jamilah', 'jamilah@kampus.ac.id');

-- --------------------------------------------------------

--
-- Table structure for table `mahasiswa`
--

DROP TABLE IF EXISTS `mahasiswa`;
CREATE TABLE IF NOT EXISTS `mahasiswa` (
  `id_mahasiswa` int NOT NULL AUTO_INCREMENT,
  `npm` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `nama` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `prodi` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `angkatan` year NOT NULL,
  PRIMARY KEY (`id_mahasiswa`),
  UNIQUE KEY `npm` (`npm`),
  UNIQUE KEY `idx_email_mahasiswa` (`email`)
) ENGINE=MyISAM AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `mahasiswa`
--

INSERT INTO `mahasiswa` (`id_mahasiswa`, `npm`, `nama`, `email`, `prodi`, `angkatan`) VALUES
(1, '2201001', 'Andi Saputra', 'andi@kampus.ac.id', 'Informatika', '2022'),
(2, '2201002', 'Budi Santoso', 'budi@kampus.ac.id', 'Informatika', '2022'),
(3, '2201003', 'Citra Lestari', 'citra@kampus.ac.id', 'Sistem Informasi', '2022'),
(4, '2201004', 'Dewi Anggraini', 'dewi@kampus.ac.id', 'Sistem Informasi', '2022'),
(5, '2201005', 'Eko Pratama', 'eko@kampus.ac.id', 'Informatika', '2021'),
(6, '2201006', 'Fajar Nugroho', 'fajar@kampus.ac.id', 'Informatika', '2021'),
(7, '2201007', 'Gita Permata', 'gita@kampus.ac.id', 'Sistem Informasi', '2021'),
(8, '2201008', 'Hendra Wijaya', 'hendra@kampus.ac.id', 'Informatika', '2021'),
(9, '2201009', 'Indah Sari', 'indah@kampus.ac.id', 'Sistem Informasi', '2020'),
(10, '2201010', 'Joko Susilo', 'joko@kampus.ac.id', 'Informatika', '2020');

-- --------------------------------------------------------

--
-- Table structure for table `tugas_akhir`
--

DROP TABLE IF EXISTS `tugas_akhir`;
CREATE TABLE IF NOT EXISTS `tugas_akhir` (
  `id_ta` int NOT NULL AUTO_INCREMENT,
  `judul` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `topik` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tanggal_pengajuan` date NOT NULL,
  `status` enum('Diajukan','Diproses','Disetujui','Ditolak') COLLATE utf8mb4_unicode_ci DEFAULT 'Diajukan',
  `id_mahasiswa` int NOT NULL,
  `id_dosen` int NOT NULL,
  PRIMARY KEY (`id_ta`),
  KEY `fk_ta_mahasiswa` (`id_mahasiswa`),
  KEY `fk_ta_dosen` (`id_dosen`),
  KEY `idx_status_ta` (`status`)
) ENGINE=MyISAM AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `tugas_akhir`
--

INSERT INTO `tugas_akhir` (`id_ta`, `judul`, `topik`, `tanggal_pengajuan`, `status`, `id_mahasiswa`, `id_dosen`) VALUES
(1, 'Sistem Prediksi Stunting Menggunakan Random Forest', 'Machine Learning', '2026-01-10', 'Diproses', 1, 1),
(2, 'Deteksi Penyakit Daun Jagung Berbasis CNN', 'Computer Vision', '2026-01-12', 'Diajukan', 2, 2),
(3, 'Analisis Sentimen Media Sosial', 'Data Mining', '2026-01-15', 'Disetujui', 3, 3),
(4, 'Sistem Informasi Inventaris Sekolah', 'Web Development', '2026-01-18', 'Diproses', 4, 4),
(5, 'Prediksi Curah Hujan Menggunakan LSTM', 'Artificial Intelligence', '2026-01-20', 'Diajukan', 5, 5),
(6, 'Aplikasi Monitoring Kehadiran Mahasiswa', 'Mobile Development', '2026-01-22', 'Disetujui', 6, 6),
(7, 'Rekomendasi Film Menggunakan Collaborative Filtering', 'Recommendation System', '2026-01-25', 'Diproses', 7, 7),
(8, 'Klasifikasi Berita Hoax Menggunakan SVM', 'Text Mining', '2026-01-27', 'Diajukan', 8, 8),
(9, 'Sistem Pendukung Keputusan Beasiswa', 'Decision Support System', '2026-01-29', 'Disetujui', 9, 9),
(10, 'Deteksi Objek Real-Time Menggunakan YOLO', 'Computer Vision', '2026-02-01', 'Diproses', 10, 10);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
