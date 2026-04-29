CREATE DATABASE  IF NOT EXISTS `engiread` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `engiread`;
-- MySQL dump 10.13  Distrib 8.0.45, for Win64 (x86_64)
--
-- Host: localhost    Database: engiread
-- ------------------------------------------------------
-- Server version	8.4.3

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `buku`
--

DROP TABLE IF EXISTS `buku`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `buku` (
  `id_buku` int NOT NULL AUTO_INCREMENT,
  `isbn` varchar(20) DEFAULT NULL,
  `judul` varchar(255) NOT NULL,
  `penulis` varchar(150) NOT NULL,
  `penerbit` varchar(100) DEFAULT NULL,
  `tahun_terbit` int DEFAULT NULL,
  `jumlah_hal` int DEFAULT '0',
  `bahasa` varchar(30) DEFAULT 'Indonesia',
  `stok` int DEFAULT '0',
  `stok_total` int DEFAULT '0',
  `deskripsi` text,
  `cover_buku` varchar(255) DEFAULT 'default.jpg',
  `id_kategori` int DEFAULT NULL,
  PRIMARY KEY (`id_buku`),
  UNIQUE KEY `isbn` (`isbn`),
  KEY `id_kategori` (`id_kategori`),
  CONSTRAINT `buku_ibfk_1` FOREIGN KEY (`id_kategori`) REFERENCES `kategori` (`id_kategori`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=46 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `buku`
--

LOCK TABLES `buku` WRITE;
/*!40000 ALTER TABLE `buku` DISABLE KEYS */;
INSERT INTO `buku` VALUES (3,'978-979-592-234-1','Fikih Sunnah Jilid 1','Sayyid Sabiq','Alma\'arif',2018,0,'Indonesia',4,3,'','buku_1777357339_9428.jpg',2),(4,'978-0-13-468599-1','Clean Code: A Handbook of Agile Software Craftsmanship','Robert C. Martin','Prentice Hall',2008,0,'Indonesia',30,30,'','buku_1777357672_3337.jpg',1),(5,'978-0-13-235088-4','The Pragmatic Programmer: Your Journey to Mastery','David Thomas & Andrew Hunt','Addison-Wesley',2019,352,'Inggris',2,2,'Filosofi dan praktik terbaik pengembangan perangkat lunak modern.','buku_1777378521_1898.jpg',1),(6,'978-979-29-4731-8','Pemrograman Python untuk Pemula','Andi Wijaya','Elex Media',2021,280,'Indonesia',4,4,'Buku pengantar bahasa pemrograman Python dari dasar hingga menengah.','buku_1777378467_5542.jpg',1),(7,'978-0-596-51774-8','JavaScript: The Good Parts','Douglas Crockford','O\'Reilly Media',2008,172,'Inggris',2,2,'Menggali bagian terbaik dari JavaScript untuk pengembangan web.','buku_1777378344_2993.jpg',1),(28,'978-979-733-521-4','Ihya Ulumuddin: Menghidupkan Ilmu Agama','Imam Al-Ghazali','Marja',2019,612,'Indonesia',2,2,'Kitab klasik tentang tasawuf, akhlak, dan jalan menuju kebaikan.','buku_1777376736_4381.jpg',2),(29,'978-979-077-834-2','La Tahzan: Jangan Bersedih','Dr. Aidh Al-Qarni','Qisthi Press',2004,438,'Indonesia',4,4,'Buku motivasi Islami yang mengajarkan cara menghadapi kesedihan dengan iman.','buku_1777376894_6611.jpg',2),(30,'978-979-434-025-7','Tafsir Al-Mishbah Volume 1','M. Quraish Shihab','Lentera Hati',2002,640,'Indonesia',2,2,'Penafsiran Al-Qur\'an yang kontekstual dan komprehensif dalam bahasa Indonesia.','buku_1777376981_2535.jpg',2),(32,'978-0-500-23958-8','The Story of Art','E.H. Gombrich','Phaidon Press',1995,688,'Inggris',1,1,'Sejarah seni visual dari zaman prasejarah hingga abad ke-20.','buku_1777378286_7217.jpg',3),(35,'978-0-679-72020-1','The Elements of Style','Strunk & White','Allyn & Bacon',1999,105,'Inggris',2,2,'Panduan klasik penulisan kreatif yang ringkas dan berpengaruh.','buku_1777378165_1362.jpg',3),(36,'978-979-22-0834-7','Sejarah Indonesia Modern 1200–2004','M.C. Ricklefs','Serambi',2008,748,'Indonesia',2,2,'Narasi komprehensif sejarah Indonesia dari kerajaan Jawa hingga era reformasi.','buku_1777377480_7372.jpg',4),(37,'978-0-385-72021-5','Sapiens: A Brief History of Humankind','Yuval Noah Harari','Harper Perennial',2015,464,'Inggris',3,3,'Perjalanan spesies manusia dari zaman batu hingga revolusi ilmu pengetahuan.','buku_1777377505_9863.jpg',4),(38,'978-979-91-0581-3','Nusantara: Sejarah Indonesia','Bernard H.M. Vlekke','Kepustakaan Populer Gramedia',2008,528,'Indonesia',2,2,'Rekam jejak sejarah kepulauan Nusantara dari sudut pandang sejarawan Belanda.','buku_1777377527_3753.jpg',4),(39,'978-979-22-4561-8','Atlas Sejarah Indonesia','Muhammad Yamin','Buku Seru',2016,256,'Indonesia',2,3,'Peta dan narasi perjalanan sejarah bangsa Indonesia dari masa ke masa.','buku_1777377545_3394.jpg',4),(40,'978-0-06-093546-9','Guns, Germs, and Steel','Jared Diamond','Norton & Co.',1999,480,'Inggris',2,2,'Penjelasan ilmiah mengapa peradaban tertentu mendominasi sejarah dunia.','buku_1777377113_6823.jpg',4),(41,'978-979-22-2849-9','Laskar Pelangi','Andrea Hirata','Bentang Pustaka',2005,529,'Indonesia',4,4,'Kisah inspiratif persahabatan anak-anak Belitung dalam meraih mimpi di tengah keterbatasan.','buku_1777377838_1745.jpg',5),(42,'978-979-22-3201-4','Bumi Manusia','Pramoedya Ananta Toer','Hasta Mitra',1980,535,'Indonesia',3,3,'Novel bersejarah tentang perjuangan Minke di era kolonial Belanda.','buku_1777377810_1444.jpg',5),(43,'978-979-433-758-5','Negeri 5 Menara','Ahmad Fuadi','Gramedia',2009,423,'Indonesia',3,3,'Kisah enam santri berprestasi di pesantren yang bermimpi menjelajahi dunia.','buku_1777377793_7470.jpg',5),(44,'978-0-7432-7356-5','The Alchemist','Paulo Coelho','HarperOne',2006,208,'Inggris',4,4,'Perjalanan Santiago, seorang gembala muda, dalam mengejar impian dan takdirnya.','buku_1777377775_1644.jpg',5),(45,'978-0-14-028329-7','1984','George Orwell','Signet Classic',1961,328,'Inggris',2,2,'Novel distopia tentang masyarakat totaliter di bawah pengawasan Big Brother.','buku_1777377761_2631.jpg',5);
/*!40000 ALTER TABLE `buku` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `denda`
--

DROP TABLE IF EXISTS `denda`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `denda` (
  `id_denda` int NOT NULL AUTO_INCREMENT,
  `id_pinjam` int NOT NULL,
  `jenis_denda` enum('terlambat','kerusakan','kehilangan') NOT NULL,
  `jumlah_hari_telat` int DEFAULT '0',
  `tarif_per_hari` int DEFAULT '1000',
  `biaya_kerusakan` int DEFAULT '0',
  `total_denda` int NOT NULL,
  `status_bayar` enum('belum','lunas') DEFAULT 'belum',
  `tgl_denda` datetime DEFAULT NULL,
  PRIMARY KEY (`id_denda`),
  KEY `id_pinjam` (`id_pinjam`),
  CONSTRAINT `denda_ibfk_1` FOREIGN KEY (`id_pinjam`) REFERENCES `peminjaman` (`id_pinjam`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `denda`
--

LOCK TABLES `denda` WRITE;
/*!40000 ALTER TABLE `denda` DISABLE KEYS */;
/*!40000 ALTER TABLE `denda` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `kategori`
--

DROP TABLE IF EXISTS `kategori`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `kategori` (
  `id_kategori` int NOT NULL AUTO_INCREMENT,
  `kode_dewey` varchar(10) NOT NULL,
  `nama_kategori` varchar(100) NOT NULL,
  PRIMARY KEY (`id_kategori`),
  UNIQUE KEY `kode_dewey` (`kode_dewey`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `kategori`
--

LOCK TABLES `kategori` WRITE;
/*!40000 ALTER TABLE `kategori` DISABLE KEYS */;
INSERT INTO `kategori` VALUES (1,'000','Computer Science, Information and General Works'),(2,'200','Religion'),(3,'700','Art and Recreation'),(4,'900','History and Geography'),(5,'800','Fiction');
/*!40000 ALTER TABLE `kategori` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `peminjaman`
--

DROP TABLE IF EXISTS `peminjaman`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `peminjaman` (
  `id_pinjam` int NOT NULL AUTO_INCREMENT,
  `id_user` int NOT NULL,
  `id_buku` int NOT NULL,
  `tgl_pinjam` date NOT NULL,
  `tgl_kembali_seharusnya` date NOT NULL,
  `status` enum('dipinjam','menunggu_konfirmasi','selesai') DEFAULT 'dipinjam',
  PRIMARY KEY (`id_pinjam`),
  KEY `id_user` (`id_user`),
  KEY `id_buku` (`id_buku`),
  CONSTRAINT `peminjaman_ibfk_1` FOREIGN KEY (`id_user`) REFERENCES `user` (`id_user`) ON DELETE CASCADE,
  CONSTRAINT `peminjaman_ibfk_2` FOREIGN KEY (`id_buku`) REFERENCES `buku` (`id_buku`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `peminjaman`
--

LOCK TABLES `peminjaman` WRITE;
/*!40000 ALTER TABLE `peminjaman` DISABLE KEYS */;
INSERT INTO `peminjaman` VALUES (2,3,3,'2026-04-27','2026-05-04','selesai'),(3,3,3,'2026-04-27','2026-05-04','selesai'),(5,3,3,'2026-04-28','2026-05-05','selesai'),(6,6,39,'2026-04-28','2026-05-05','dipinjam');
/*!40000 ALTER TABLE `peminjaman` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `trg_cek_stok` BEFORE INSERT ON `peminjaman` FOR EACH ROW BEGIN
    DECLARE stok_tersedia INT;
    SELECT stok INTO stok_tersedia FROM buku WHERE id_buku = NEW.id_buku;
    IF stok_tersedia <= 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'ERROR: Stok buku habis. Peminjaman tidak dapat dilakukan.';
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `trg_kurangi_stok` AFTER INSERT ON `peminjaman` FOR EACH ROW BEGIN
    UPDATE buku SET stok = stok - 1 WHERE id_buku = NEW.id_buku;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `trg_kembalikan_stok` AFTER UPDATE ON `peminjaman` FOR EACH ROW BEGIN
    IF OLD.status = 'dipinjam' AND NEW.status = 'selesai' THEN
        UPDATE buku SET stok = stok + 1 WHERE id_buku = NEW.id_buku;
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `pengembalian`
--

DROP TABLE IF EXISTS `pengembalian`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pengembalian` (
  `id_kembali` int NOT NULL AUTO_INCREMENT,
  `id_pinjam` int NOT NULL,
  `tgl_kembali_aktual` date NOT NULL,
  `kondisi_buku` enum('baik','rusak_ringan','rusak_berat','hilang') DEFAULT 'baik',
  `catatan_petugas` text,
  PRIMARY KEY (`id_kembali`),
  UNIQUE KEY `id_pinjam` (`id_pinjam`),
  CONSTRAINT `pengembalian_ibfk_1` FOREIGN KEY (`id_pinjam`) REFERENCES `peminjaman` (`id_pinjam`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pengembalian`
--

LOCK TABLES `pengembalian` WRITE;
/*!40000 ALTER TABLE `pengembalian` DISABLE KEYS */;
INSERT INTO `pengembalian` VALUES (1,2,'2026-04-27','baik',NULL),(7,3,'2026-04-27','baik',NULL),(9,5,'2026-04-28','baik',NULL);
/*!40000 ALTER TABLE `pengembalian` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `trg_hitung_denda` AFTER INSERT ON `pengembalian` FOR EACH ROW BEGIN
    DECLARE tgl_seharusnya DATE;
    DECLARE selisih_hari   INT;
    DECLARE total          INT;

    SELECT tgl_kembali_seharusnya INTO tgl_seharusnya
    FROM peminjaman WHERE id_pinjam = NEW.id_pinjam;

    SET selisih_hari = DATEDIFF(NEW.tgl_kembali_aktual, tgl_seharusnya);

    IF selisih_hari > 0 THEN
        SET total = selisih_hari * 1000;
        INSERT INTO denda (id_pinjam, jenis_denda, jumlah_hari_telat, tarif_per_hari, total_denda)
        VALUES (NEW.id_pinjam, 'terlambat', selisih_hari, 1000, total);
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `user`
--

DROP TABLE IF EXISTS `user`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `user` (
  `id_user` int NOT NULL AUTO_INCREMENT,
  `username` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL,
  `nama_lengkap` varchar(100) NOT NULL,
  `email` varchar(100) DEFAULT NULL,
  `no_hp` varchar(20) DEFAULT NULL,
  `alamat` text,
  `role` enum('admin','anggota') DEFAULT 'anggota',
  `status` enum('pending','aktif','nonaktif') DEFAULT 'pending',
  `tgl_daftar` date DEFAULT NULL,
  PRIMARY KEY (`id_user`),
  UNIQUE KEY `username` (`username`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user`
--

LOCK TABLES `user` WRITE;
/*!40000 ALTER TABLE `user` DISABLE KEYS */;
INSERT INTO `user` VALUES (1,'admin','$2y$10$NvJx/hc/dunl8vjByHDCDuRdc88FPSr6txcYnW0IanSkfaCbqIO.i','Administrator','Administrator@mail.com','0821352617138','Argamakmur','admin','aktif',NULL),(3,'leksamanak','$2y$10$f4LE5JWRdNn8AKV3Om.dd.ylyb7peNbmAHTJxro3KXXYFQAMpgUVe','Leksa','leksa@mail.com','081223344510','manak','anggota','aktif',NULL),(6,'fikrip','$2y$10$wRhreoVqnn6BZoL036V2yuPXcHKjoJJDksV2EkTbIq5PoOtS8wO9K','Fikri Pangah','fikrip1@mail.com','085678541234','Lebong','anggota','aktif',NULL);
/*!40000 ALTER TABLE `user` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary view structure for view `v_katalog_buku`
--

DROP TABLE IF EXISTS `v_katalog_buku`;
/*!50001 DROP VIEW IF EXISTS `v_katalog_buku`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_katalog_buku` AS SELECT 
 1 AS `kode_buku`,
 1 AS `nama_buku`,
 1 AS `pengarang`,
 1 AS `genre`,
 1 AS `ketersediaan`,
 1 AS `cover_buku`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `v_monitoring_peminjaman`
--

DROP TABLE IF EXISTS `v_monitoring_peminjaman`;
/*!50001 DROP VIEW IF EXISTS `v_monitoring_peminjaman`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_monitoring_peminjaman` AS SELECT 
 1 AS `no_transaksi`,
 1 AS `nama_anggota`,
 1 AS `username`,
 1 AS `judul_buku`,
 1 AS `kategori_buku`,
 1 AS `tgl_pinjam`,
 1 AS `batas_kembali`,
 1 AS `hari_terlambat`,
 1 AS `status`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `v_riwayat_peminjaman`
--

DROP TABLE IF EXISTS `v_riwayat_peminjaman`;
/*!50001 DROP VIEW IF EXISTS `v_riwayat_peminjaman`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_riwayat_peminjaman` AS SELECT 
 1 AS `no_transaksi`,
 1 AS `id_user`,
 1 AS `id_buku`,
 1 AS `anggota`,
 1 AS `buku_dipinjam`,
 1 AS `tgl_pinjam`,
 1 AS `batas_kembali`,
 1 AS `tgl_kembali`,
 1 AS `kondisi_buku`,
 1 AS `total_denda`,
 1 AS `status`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `v_statistik_kategori`
--

DROP TABLE IF EXISTS `v_statistik_kategori`;
/*!50001 DROP VIEW IF EXISTS `v_statistik_kategori`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_statistik_kategori` AS SELECT 
 1 AS `kategori`,
 1 AS `jumlah_judul`,
 1 AS `total_stok`,
 1 AS `total_dipinjam`,
 1 AS `rata_tahun_terbit`*/;
SET character_set_client = @saved_cs_client;

--
-- Dumping events for database 'engiread'
--

--
-- Dumping routines for database 'engiread'
--
/*!50003 DROP PROCEDURE IF EXISTS `sp_kelola_anggota` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_kelola_anggota`(
    IN p_id_user INT,
    IN p_status VARCHAR(10)
)
BEGIN
    UPDATE user
    SET status = p_status
    WHERE id_user = p_id_user
      AND role = 'anggota';

    SELECT CONCAT(
        'Status anggota ID-', p_id_user,
        ' berhasil diubah menjadi [', UPPER(p_status), ']'
    ) AS konfirmasi;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_monitoring_peminjaman` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_monitoring_peminjaman`()
BEGIN
    SELECT
        p.id_pinjam AS no_transaksi,
        u.nama_lengkap AS anggota,
        u.username,
        b.judul AS buku,
        p.tgl_pinjam,
        p.tgl_kembali_seharusnya AS batas_kembali,
        p.status,
        DATEDIFF(CURDATE(), p.tgl_kembali_seharusnya) AS hari_terlambat,
        CASE
            WHEN DATEDIFF(CURDATE(), p.tgl_kembali_seharusnya) > 0
            THEN 'TERLAMBAT'
            ELSE 'Tepat Waktu'
        END AS keterangan
    FROM peminjaman p
    JOIN user u ON p.id_user = u.id_user
    JOIN buku b ON p.id_buku = b.id_buku
    WHERE p.status = 'dipinjam'
    ORDER BY hari_terlambat DESC;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Final view structure for view `v_katalog_buku`
--

/*!50001 DROP VIEW IF EXISTS `v_katalog_buku`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_katalog_buku` AS select `b`.`id_buku` AS `kode_buku`,`b`.`judul` AS `nama_buku`,`b`.`penulis` AS `pengarang`,`k`.`nama_kategori` AS `genre`,`b`.`stok` AS `ketersediaan`,`b`.`cover_buku` AS `cover_buku` from (`buku` `b` left join `kategori` `k` on((`b`.`id_kategori` = `k`.`id_kategori`))) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_monitoring_peminjaman`
--

/*!50001 DROP VIEW IF EXISTS `v_monitoring_peminjaman`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_monitoring_peminjaman` AS select `p`.`id_pinjam` AS `no_transaksi`,`u`.`nama_lengkap` AS `nama_anggota`,`u`.`username` AS `username`,`b`.`judul` AS `judul_buku`,`k`.`nama_kategori` AS `kategori_buku`,`p`.`tgl_pinjam` AS `tgl_pinjam`,`p`.`tgl_kembali_seharusnya` AS `batas_kembali`,(to_days(curdate()) - to_days(`p`.`tgl_kembali_seharusnya`)) AS `hari_terlambat`,`p`.`status` AS `status` from (((`peminjaman` `p` join `user` `u` on((`p`.`id_user` = `u`.`id_user`))) join `buku` `b` on((`p`.`id_buku` = `b`.`id_buku`))) join `kategori` `k` on((`b`.`id_kategori` = `k`.`id_kategori`))) where (`p`.`status` = 'dipinjam') order by `p`.`tgl_kembali_seharusnya` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_riwayat_peminjaman`
--

/*!50001 DROP VIEW IF EXISTS `v_riwayat_peminjaman`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_riwayat_peminjaman` AS select `p`.`id_pinjam` AS `no_transaksi`,`p`.`id_user` AS `id_user`,`p`.`id_buku` AS `id_buku`,`u`.`nama_lengkap` AS `anggota`,`b`.`judul` AS `buku_dipinjam`,`p`.`tgl_pinjam` AS `tgl_pinjam`,`p`.`tgl_kembali_seharusnya` AS `batas_kembali`,`kp`.`tgl_kembali_aktual` AS `tgl_kembali`,`kp`.`kondisi_buku` AS `kondisi_buku`,coalesce(sum(`d`.`total_denda`),0) AS `total_denda`,`p`.`status` AS `status` from ((((`peminjaman` `p` join `user` `u` on((`p`.`id_user` = `u`.`id_user`))) join `buku` `b` on((`p`.`id_buku` = `b`.`id_buku`))) left join `pengembalian` `kp` on((`p`.`id_pinjam` = `kp`.`id_pinjam`))) left join `denda` `d` on((`p`.`id_pinjam` = `d`.`id_pinjam`))) group by `p`.`id_pinjam` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_statistik_kategori`
--

/*!50001 DROP VIEW IF EXISTS `v_statistik_kategori`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_statistik_kategori` AS select `k`.`nama_kategori` AS `kategori`,count(distinct `b`.`id_buku`) AS `jumlah_judul`,sum(`b`.`stok_total`) AS `total_stok`,count(`p`.`id_pinjam`) AS `total_dipinjam`,round(avg(`b`.`tahun_terbit`),0) AS `rata_tahun_terbit` from ((`kategori` `k` left join `buku` `b` on((`k`.`id_kategori` = `b`.`id_kategori`))) left join `peminjaman` `p` on((`b`.`id_buku` = `p`.`id_buku`))) group by `k`.`id_kategori`,`k`.`nama_kategori` having (count(distinct `b`.`id_buku`) > 0) order by `total_dipinjam` desc */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-04-29  8:14:44
