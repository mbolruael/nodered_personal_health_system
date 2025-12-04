-- --------------------------------------------------------
-- Host:                         127.0.0.1
-- Server version:               8.0.37 - MySQL Community Server - GPL
-- Server OS:                    Win64
-- HeidiSQL Version:             10.2.0.5599
-- --------------------------------------------------------

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET NAMES utf8 */;
/*!50503 SET NAMES utf8mb4 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;


-- Dumping database structure for inspection_data
CREATE DATABASE IF NOT EXISTS `inspection_data` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `inspection_data`;

-- Dumping structure for table inspection_data.patients
CREATE TABLE IF NOT EXISTS `patients` (
  `id` int NOT NULL AUTO_INCREMENT,
  `username` varchar(20) NOT NULL,
  `password` varchar(7) NOT NULL,
  `name` varchar(50) DEFAULT NULL,
  `dob` date DEFAULT NULL,
  `gender` varchar(10) DEFAULT NULL,
  `contact` varchar(20) DEFAULT NULL,
  `height` decimal(5,2) DEFAULT NULL,
  `weight` decimal(5,2) DEFAULT NULL,
  `medical_history` text,
  `blood_type` varchar(5) DEFAULT NULL,
  `allergies` text,
  `test_name` varchar(255) NOT NULL,
  `test_code` varchar(50) DEFAULT NULL,
  `test_date` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `result_value` decimal(10,2) DEFAULT NULL,
  `result_unit` varchar(20) DEFAULT NULL,
  `result_status` enum('Normal','Abnormal','Pending') DEFAULT 'Pending',
  `interpretation` text,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `username` (`username`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Dumping data for table inspection_data.patients: ~10 rows (approximately)
/*!40000 ALTER TABLE `patients` DISABLE KEYS */;
INSERT INTO `patients` (`id`, `username`, `password`, `name`, `dob`, `gender`, `contact`, `height`, `weight`, `medical_history`, `blood_type`, `allergies`, `test_name`, `test_code`, `test_date`, `result_value`, `result_unit`, `result_status`, `interpretation`, `created_at`) VALUES
	(1, 'A123456789', '1100101', '王大明', '2021-01-01', '男性', '0912-345-678', 175.00, 70.00, '高血壓', 'O型', '花生', 'Blood Sugar', 'BS001', '2024-12-20 08:00:00', 5.20, 'mmol/L', 'Normal', 'Normal range: 3.9-5.6 mmol/L', '2024-12-24 18:22:33'),
	(2, 'B987654321', '0910315', '李小華', '2002-03-15', '女性', '0987-654-321', 160.00, 50.00, '無', 'A型', '無', 'Blood Pressure', 'BP002', '2024-12-19 10:30:00', 120.80, 'mmHg', 'Normal', 'Normal range: 90/60 mmHg - 120/80 mmHg', '2024-12-24 18:22:33'),
	(3, 'C543216789', '0750725', '張三豐', '1986-07-25', '男性', '0933-789-456', 180.00, 85.00, '糖尿病', 'B型', '海鮮', 'Cholesterol', 'CH003', '2024-12-18 09:15:00', 5.80, 'mmol/L', 'Abnormal', 'Normal range: <5.2 mmol/L, consider diet changes', '2024-12-24 18:22:33'),
	(4, 'D654321987', '0801212', '陳美麗', '1991-12-12', '女性', '0921-876-543', 165.00, 55.00, '無', 'AB型', '塵蟎', 'Hemoglobin', 'HB004', '2024-12-17 11:00:00', 13.50, 'g/dL', 'Normal', 'Normal range: 12-16 g/dL', '2024-12-24 18:22:33'),
	(5, 'E987123654', '1020410', '劉小康', '2013-04-10', '男性', '0910-123-456', 120.00, 35.00, '氣喘', 'O型', '無', 'Urine Test', 'UT005', '2024-12-16 14:00:00', 5.60, 'mmol/L', 'Pending', 'Test pending results from laboratory', '2024-12-24 18:22:33'),
	(6, 'F321654987', '0850508', '周志強', '1996-05-08', '男性', '0955-789-321', 170.00, 68.00, '心臟病', 'B型', '無', 'X-ray Chest', 'XR006', '2024-12-15 16:45:00', 70.30, 'ml/min', 'Pending', 'Waiting for radiologist interpretation', '2024-12-24 18:22:33'),
	(7, 'G789456123', '1001123', '林月娥', '2011-11-23', '女性', '0918-456-789', 150.00, 42.00, '無', 'A型', '堅果', 'Liver Function', 'LF007', '2024-12-14 13:30:00', 50.20, 'U/L', 'Normal', 'Normal range: 30-50 U/L', '2024-12-24 18:22:33'),
	(8, 'H123789456', '0930809', '李建華', '2004-08-09', '男性', '0934-678-123', 178.00, 80.00, '肝炎', 'O型', '無', 'Electrolytes', 'EL008', '2024-12-13 09:30:00', 135.70, 'mmol/L', 'Normal', 'Normal range: 135-145 mmol/L', '2024-12-24 18:22:33'),
	(9, 'I456987321', '0770219', '張麗芬', '1988-02-19', '女性', '0922-789-456', 155.00, 60.00, '胃潰瘍', 'B型', '無', 'Blood Sugar', 'BS009', '2024-12-12 08:30:00', 6.90, 'mmol/L', 'Abnormal', 'Normal range: 3.9-5.6 mmol/L, consider further testing', '2024-12-24 18:22:33'),
	(10, 'J654789123', '0890618', '吳宗憲', '2000-06-18', '男性', '0915-345-678', 165.00, 58.00, '無', 'AB型', '花生', 'Kidney Function', 'KF010', '2024-12-11 10:00:00', 95.00, 'ml/min', 'Normal', 'Normal range: >90 ml/min', '2024-12-24 18:22:33');
/*!40000 ALTER TABLE `patients` ENABLE KEYS */;

/*!40101 SET SQL_MODE=IFNULL(@OLD_SQL_MODE, '') */;
/*!40014 SET FOREIGN_KEY_CHECKS=IF(@OLD_FOREIGN_KEY_CHECKS IS NULL, 1, @OLD_FOREIGN_KEY_CHECKS) */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
