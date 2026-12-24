-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 24, 2026 at 01:46 AM
-- Server version: 10.11.19-MariaDB
-- PHP Version: 8.5.13

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `presmakerdb`
--

-- --------------------------------------------------------

--
-- Table structure for table `doctors`
--

CREATE TABLE `doctors` (
  `doctor_id` int(10) UNSIGNED NOT NULL,
  `doctor_name` varchar(150) NOT NULL,
  `extensions` varchar(100) DEFAULT NULL,
  `specialty` varchar(100) DEFAULT NULL,
  `license_number` varchar(50) DEFAULT NULL,
  `ptr_number` varchar(50) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `general_instructions` text DEFAULT NULL,
  `prescription_header` text DEFAULT NULL,
  `province_code` varchar(20) DEFAULT NULL,
  `province_name` varchar(150) DEFAULT NULL,
  `city_code` varchar(20) DEFAULT NULL,
  `city_name` varchar(150) DEFAULT NULL,
  `barangay_code` varchar(20) DEFAULT NULL,
  `barangay_name` varchar(150) DEFAULT NULL,
  `street_address` varchar(255) DEFAULT NULL,
  `building_or_subdivision` varchar(255) DEFAULT NULL,
  `postal_code` varchar(20) DEFAULT NULL,
  `latitude` decimal(10,7) DEFAULT NULL,
  `longitude` decimal(10,7) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=armscii8 COLLATE=armscii8_general_ci;

--
-- Dumping data for table `doctors`
--

INSERT INTO `doctors` (`doctor_id`, `doctor_name`, `extensions`, `specialty`, `license_number`, `ptr_number`, `created_at`, `updated_at`, `general_instructions`, `prescription_header`, `province_code`, `province_name`, `city_code`, `city_name`, `barangay_code`, `barangay_name`, `street_address`, `building_or_subdivision`, `postal_code`, `latitude`, `longitude`) VALUES
(1, 'GILBERT C. VILELA', 'M.D.,FPCP,FPCC', 'INTERNAL MEDICINE - CARDIOLOGY', '53608', '1227863', '2026-12-17 02:08:37', '2026-12-22 03:25:09', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `doctor_clinics`
--

CREATE TABLE `doctor_clinics` (
  `clinic_id` int(10) UNSIGNED NOT NULL,
  `doctor_id` int(10) UNSIGNED NOT NULL,
  `clinic_name` varchar(150) NOT NULL,
  `clinic_address` text DEFAULT NULL,
  `telephone_number` varchar(50) DEFAULT NULL,
  `mobile_number` varchar(50) DEFAULT NULL,
  `is_primary` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=armscii8 COLLATE=armscii8_general_ci;

--
-- Dumping data for table `doctor_clinics`
--

INSERT INTO `doctor_clinics` (`clinic_id`, `doctor_id`, `clinic_name`, `clinic_address`, `telephone_number`, `mobile_number`, `is_primary`, `created_at`, `updated_at`) VALUES
(1, 1, 'PHILIPPINE HEART CENTER', 'Philippines', '928-0918', NULL, 1, '2026-12-17 02:08:37', '2026-12-22 03:00:22');

-- --------------------------------------------------------

--
-- Table structure for table `doctor_clinic_schedules`
--

CREATE TABLE `doctor_clinic_schedules` (
  `schedule_id` int(10) UNSIGNED NOT NULL,
  `clinic_id` int(10) UNSIGNED NOT NULL,
  `day_of_week` tinyint(3) UNSIGNED NOT NULL,
  `start_time` time DEFAULT NULL,
  `end_time` time DEFAULT NULL,
  `schedule_notes` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=armscii8 COLLATE=armscii8_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `medicines`
--

CREATE TABLE `medicines` (
  `medicine_id` int(10) UNSIGNED NOT NULL,
  `medicine_name` varchar(150) NOT NULL,
  `brand_name` varchar(150) DEFAULT NULL,
  `strength` varchar(80) DEFAULT NULL,
  `dosage_form` varchar(80) DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=armscii8 COLLATE=armscii8_general_ci;

--
-- Dumping data for table `medicines`
--

INSERT INTO `medicines` (`medicine_id`, `medicine_name`, `brand_name`, `strength`, `dosage_form`, `is_active`, `created_at`, `updated_at`) VALUES
(766, 'ALPHA KETOANALOGUE', 'RENALOG DS', NULL, NULL, 1, '2026-12-24 00:37:56', '2026-12-24 00:37:56'),
(767, 'AMBROXOL 30 MG', 'MUCOSOLVAN', NULL, NULL, 1, '2026-12-24 00:37:56', '2026-12-24 00:37:56'),
(768, 'AMIODARONE 200 MG', NULL, NULL, NULL, 1, '2026-12-24 00:37:56', '2026-12-24 00:37:56'),
(769, 'AMIODARONE 200 MG', 'AMIRON', NULL, NULL, 1, '2026-12-24 00:37:56', '2026-12-24 00:37:56'),
(770, 'AMIODARONE 200 MG', 'RHYTHMA', NULL, NULL, 1, '2026-12-24 00:37:56', '2026-12-24 00:37:56'),
(771, 'AMLODIPINE 10 MG', NULL, NULL, NULL, 1, '2026-12-24 00:37:56', '2026-12-24 00:37:56'),
(772, 'AMLODIPINE 10 MG', 'CORPULAX', NULL, NULL, 1, '2026-12-24 00:37:56', '2026-12-24 00:37:56'),
(773, 'AMLODIPINE 10 MG / VALSARTAN 160 MG', 'VALIANZ', NULL, NULL, 1, '2026-12-24 00:37:56', '2026-12-24 00:37:56'),
(774, 'AMLODIPINE 5 MG', NULL, NULL, NULL, 1, '2026-12-24 00:37:56', '2026-12-24 00:37:56'),
(775, 'AMLODIPINE 5 MG', 'CORPULAX', NULL, NULL, 1, '2026-12-24 00:37:56', '2026-12-24 00:37:56'),
(776, 'AMLODIPINE 5 MG / VALSARTAN 160 MG', 'VALIANZ', NULL, NULL, 1, '2026-12-24 00:37:56', '2026-12-24 00:37:56'),
(777, 'AMLODIPINE 5 MG / VALSARTAN 160 MG', 'VALSARAM', NULL, NULL, 1, '2026-12-24 00:37:56', '2026-12-24 00:37:56'),
(778, 'AMLODIPINE 5 MG / VALSARTAN 80 MG', 'VALIANZ', NULL, NULL, 1, '2026-12-24 00:37:56', '2026-12-24 00:37:56'),
(779, 'AMLODIPINE 5 MG / VALSARTAN 80 MG', 'VALSARAM', NULL, NULL, 1, '2026-12-24 00:37:56', '2026-12-24 00:37:56'),
(780, 'AMOXICILLIN / CLAVULANATE 500 / 125', 'CLAVUCLAV', NULL, NULL, 1, '2026-12-24 00:37:56', '2026-12-24 00:37:56'),
(781, 'AMOXICILLIN 500 MG', 'AMOXIL', NULL, NULL, 1, '2026-12-24 00:37:56', '2026-12-24 00:37:56'),
(782, 'APIXABAN 2.5 MG', 'URANIA', NULL, NULL, 1, '2026-12-24 00:37:56', '2026-12-24 00:37:56'),
(783, 'APIXABAN 5 MG', 'URANIA', NULL, NULL, 1, '2026-12-24 00:37:56', '2026-12-24 00:37:56'),
(784, 'ASPIRIN 100 MG', NULL, NULL, NULL, 1, '2026-12-24 00:37:56', '2026-12-24 00:37:56'),
(785, 'ASPIRIN 80 MG', NULL, NULL, NULL, 1, '2026-12-24 00:37:56', '2026-12-24 00:37:56'),
(786, 'ATORVASTATIN 10 MG', 'AVATOR', NULL, NULL, 1, '2026-12-24 00:37:56', '2026-12-24 00:37:56'),
(787, 'ATORVASTATIN 20 MG', 'AVATOR', NULL, NULL, 1, '2026-12-24 00:37:56', '2026-12-24 00:37:56'),
(788, 'ATORVASTATIN 40 MG', 'AVAMAX', NULL, NULL, 1, '2026-12-24 00:37:56', '2026-12-24 00:37:56'),
(789, 'ATORVASTATIN 40 MG', 'AVATOR', NULL, NULL, 1, '2026-12-24 00:37:56', '2026-12-24 00:37:56'),
(790, 'ATORVASTATIN 80 MG', 'AVATOR', NULL, NULL, 1, '2026-12-24 00:37:56', '2026-12-24 00:37:56'),
(831, 'AZITHROMYCIN 500 MG', NULL, NULL, NULL, 1, '2026-12-24 00:43:36', '2026-12-24 00:43:36'),
(832, 'AZITHROMYCIN 500 MG', 'ZITHROMAX', NULL, NULL, 1, '2026-12-24 00:43:36', '2026-12-24 00:43:36'),
(833, 'BETAHISTINE 24 MG', 'SERC', NULL, NULL, 1, '2026-12-24 00:43:36', '2026-12-24 00:43:36'),
(834, 'BISACODYL', 'DULCOLAX', NULL, NULL, 1, '2026-12-24 00:43:36', '2026-12-24 00:43:36'),
(835, 'BISACODYL 10 MG', 'DULCOLAX', NULL, NULL, 1, '2026-12-24 00:43:36', '2026-12-24 00:43:36'),
(836, 'BISOPROLOL FUMARATE 2.5 MG', 'BISCORE', NULL, NULL, 1, '2026-12-24 00:43:36', '2026-12-24 00:43:36'),
(837, 'BISOPROLOL FUMARATE 5 MG', 'BISCORE', NULL, NULL, 1, '2026-12-24 00:43:36', '2026-12-24 00:43:36'),
(838, 'BISOPROLOL FUMARATE 5 MG / AMLODIPINE 5 MG', 'ZOLA', NULL, NULL, 1, '2026-12-24 00:43:36', '2026-12-24 00:43:36'),
(839, 'CANDESARTAN 8 MG', 'CANDEZ', NULL, NULL, 1, '2026-12-24 00:43:36', '2026-12-24 00:43:36'),
(840, 'CARVEDILOL 25 MG', 'DILABLOC', NULL, NULL, 1, '2026-12-24 00:43:36', '2026-12-24 00:43:36'),
(841, 'CARVEDILOL 6.25 MG', 'DILABLOC', NULL, NULL, 1, '2026-12-24 00:43:36', '2026-12-24 00:43:36'),
(842, 'CELECOXIB 200 MG', NULL, NULL, NULL, 1, '2026-12-24 00:43:36', '2026-12-24 00:43:36'),
(843, 'CELECOXIB 200 MG', 'AUBREX', NULL, NULL, 1, '2026-12-24 00:43:36', '2026-12-24 00:43:36'),
(844, 'CETIRIZINE 10 MG', NULL, NULL, NULL, 1, '2026-12-24 00:43:36', '2026-12-24 00:43:36'),
(845, 'CIPROFLOXACIN 500 MG', 'CIPROBAY', NULL, NULL, 1, '2026-12-24 00:43:36', '2026-12-24 00:43:36'),
(846, 'CLOPIDOGREL 75 MG', 'CORPLET', NULL, NULL, 1, '2026-12-24 00:43:36', '2026-12-24 00:43:36'),
(847, 'CLOPIDOGREL 75 MG', 'VALDON', NULL, NULL, 1, '2026-12-24 00:43:36', '2026-12-24 00:43:36'),
(848, 'CLOPIDOGREL 75 MG / ASPIRIN 75 MG', 'VALDORIN', NULL, NULL, 1, '2026-12-24 00:43:36', '2026-12-24 00:43:36'),
(849, 'COLCHICINE 0.5', NULL, NULL, NULL, 1, '2026-12-24 00:43:36', '2026-12-24 00:43:36'),
(850, 'COLCHICINE 0.5 MG', NULL, NULL, NULL, 1, '2026-12-24 00:43:36', '2026-12-24 00:43:36'),
(851, 'COLLAGEN', 'GENFLEX', NULL, NULL, 1, '2026-12-24 00:43:36', '2026-12-24 00:43:36'),
(852, 'CONZACE', NULL, NULL, NULL, 1, '2026-12-24 00:43:36', '2026-12-24 00:43:36'),
(853, 'DAPAGLIFLOZIN 10 MG', 'CATANIA', NULL, NULL, 1, '2026-12-24 00:43:36', '2026-12-24 00:43:36'),
(854, 'DAPAGLIFLOZIN 10 MG', 'DAPA Z', NULL, NULL, 1, '2026-12-24 00:43:36', '2026-12-24 00:43:36'),
(855, 'DAPAGLIFLOZIN 10 MG', 'DAPATOR', NULL, NULL, 1, '2026-12-24 00:43:36', '2026-12-24 00:43:36'),
(856, 'DAPAGLIFLOZIN 10 MG', 'DAPATUR', NULL, NULL, 1, '2026-12-24 00:43:36', '2026-12-24 00:43:36'),
(857, 'DAPAGLIFLOZIN 10 MG', 'FORXIGA', NULL, NULL, 1, '2026-12-24 00:43:36', '2026-12-24 00:43:36'),
(858, 'DAPAGLIFLOZIN 10 MG / METFORMIN 1000 MG', 'CATANIA MAX', NULL, NULL, 1, '2026-12-24 00:43:36', '2026-12-24 00:43:36'),
(859, 'DAPAGLIFLOZIN 10 MG / METFORMIN 500 MG', 'CATANIA PLUS', NULL, NULL, 1, '2026-12-24 00:43:36', '2026-12-24 00:43:36'),
(860, 'DIGOXIN 0.25', 'LANOXIN', NULL, NULL, 1, '2026-12-24 00:43:36', '2026-12-24 00:43:36'),
(861, 'DIGOXIN 0.250 MCG', 'LANOXIN', NULL, NULL, 1, '2026-12-24 00:43:36', '2026-12-24 00:43:36'),
(862, 'DILTIAZEM 30 MG', NULL, NULL, NULL, 1, '2026-12-24 00:43:36', '2026-12-24 00:43:36'),
(863, 'DIOSMIN 900 MG / HESPERIDIN 100 MG', 'VENORIGHT', NULL, NULL, 1, '2026-12-24 00:43:36', '2026-12-24 00:43:36'),
(864, 'DIOSMIN 900 MG / HESPERIDIN 100 MG', 'VENORIGHT FORTE', NULL, NULL, 1, '2026-12-24 00:43:36', '2026-12-24 00:43:36'),
(865, 'EDOXABAN 30 MG', 'LIXIANA', NULL, NULL, 1, '2026-12-24 00:43:36', '2026-12-24 00:43:36'),
(866, 'EMPAGLIFLOZIN 10 MG', 'JARDIANCE', NULL, NULL, 1, '2026-12-24 00:43:36', '2026-12-24 00:43:36'),
(867, 'EMPAGLIFLOZIN 10 MG / LINAGLIPTIN 5 MG', 'GLYXAMBI', NULL, NULL, 1, '2026-12-24 00:43:36', '2026-12-24 00:43:36'),
(868, 'EMPAGLIFLOZIN 12.5 MG / METFORMIN 500 MG', 'JARDIANCE DUO', NULL, NULL, 1, '2026-12-24 00:43:36', '2026-12-24 00:43:36'),
(869, 'EMPAGLIFLOZIN 25 MG', 'JARDIANCE', NULL, NULL, 1, '2026-12-24 00:43:36', '2026-12-24 00:43:36'),
(870, 'EMPAGLIFLOZIN 25 MG / LINAGLIPTIN 5 MG', 'GLYXAMBI', NULL, NULL, 1, '2026-12-24 00:43:36', '2026-12-24 00:43:36'),
(871, 'FEBUXOSTAT 40 MG', 'LABOXTAT', NULL, NULL, 1, '2026-12-24 00:44:57', '2026-12-24 00:44:57'),
(872, 'FEBUXOSTAT 40 MG', 'URINORM', NULL, NULL, 1, '2026-12-24 00:44:57', '2026-12-24 00:44:57'),
(873, 'FEBUXOSTAT 80 MG', 'LABOXTAT', NULL, NULL, 1, '2026-12-24 00:44:57', '2026-12-24 00:44:57'),
(874, 'FEBUXOSTAT 80 MG', 'URINORM', NULL, NULL, 1, '2026-12-24 00:44:57', '2026-12-24 00:44:57'),
(875, 'FENOFIBRATE 300 MG', 'AUDRA', NULL, NULL, 1, '2026-12-24 00:44:57', '2026-12-24 00:44:57'),
(876, 'FINERENONE 10 MG', NULL, NULL, NULL, 1, '2026-12-24 00:44:57', '2026-12-24 00:44:57'),
(877, 'FINERENONE 10 MG', 'FIRIALTA', NULL, NULL, 1, '2026-12-24 00:44:57', '2026-12-24 00:44:57'),
(878, 'FINERENONE 20 MG', NULL, NULL, NULL, 1, '2026-12-24 00:44:57', '2026-12-24 00:44:57'),
(879, 'FLECAINIDE 100 MG', NULL, NULL, NULL, 1, '2026-12-24 00:44:57', '2026-12-24 00:44:57'),
(880, 'FUROSEMIDE 20 MG', 'LASIX', NULL, NULL, 1, '2026-12-24 00:44:57', '2026-12-24 00:44:57'),
(881, 'FUROSEMIDE 40 MG', 'LASIX', NULL, NULL, 1, '2026-12-24 00:44:57', '2026-12-24 00:44:57'),
(882, 'GABAPENTIN 300 MG', 'GABIX', NULL, NULL, 1, '2026-12-24 00:44:57', '2026-12-24 00:44:57'),
(883, 'GLICLAZIDE 30 MG', 'GLUBITOR', NULL, NULL, 1, '2026-12-24 00:44:57', '2026-12-24 00:44:57'),
(884, 'GLICLAZIDE 60 MG', 'GLUBITOR', NULL, NULL, 1, '2026-12-24 00:44:57', '2026-12-24 00:44:57'),
(885, 'GLICLAZIDE 80 MG', NULL, NULL, NULL, 1, '2026-12-24 00:44:57', '2026-12-24 00:44:57'),
(886, 'GLICLAZIDE 80 MG', 'GLUBITOR', NULL, NULL, 1, '2026-12-24 00:44:57', '2026-12-24 00:44:57'),
(887, 'HEPATEK DS', NULL, NULL, NULL, 1, '2026-12-24 00:44:57', '2026-12-24 00:44:57'),
(888, 'HYDROCHLOROTHIAZIDE 12.5 MG', 'HYTAZ', NULL, NULL, 1, '2026-12-24 00:44:57', '2026-12-24 00:44:57'),
(889, 'INCLISIRAN 284 MG / 1.5 ML', 'SYBRAVA', NULL, NULL, 1, '2026-12-24 00:44:57', '2026-12-24 00:44:57'),
(890, 'INDAPAMIDE 1.5 MG', 'VAZAMIDE', NULL, NULL, 1, '2026-12-24 00:44:57', '2026-12-24 00:44:57'),
(891, 'IPRATROPIUM BROMIDE / SALBUTAMOL 500 MCG + 2.5 MG 2.5 ML', 'DUAVENT', NULL, NULL, 1, '2026-12-24 00:44:57', '2026-12-24 00:44:57'),
(892, 'IRBESARTAN 150 MG', 'IBETAN', NULL, NULL, 1, '2026-12-24 00:44:57', '2026-12-24 00:44:57'),
(893, 'IRBESARTAN 150 MG', 'IRBEZ', NULL, NULL, 1, '2026-12-24 00:44:57', '2026-12-24 00:44:57'),
(894, 'IRBESARTAN 150 MG / AMLODIPINE 5 MG', 'APROVASC', NULL, NULL, 1, '2026-12-24 00:44:57', '2026-12-24 00:44:57'),
(895, 'IRBESARTAN 300 MG', 'IRBEZ', NULL, NULL, 1, '2026-12-24 00:44:57', '2026-12-24 00:44:57'),
(896, 'IVABRADINE 5 MG', 'GAVRILA', NULL, NULL, 1, '2026-12-24 00:44:57', '2026-12-24 00:44:57'),
(897, 'IVABRADINE 7.5 MG', 'GAVRILA', NULL, NULL, 1, '2026-12-24 00:44:57', '2026-12-24 00:44:57'),
(898, 'KETOANALOGUES', 'RENALOG DS', NULL, NULL, 1, '2026-12-24 00:44:57', '2026-12-24 00:44:57'),
(899, 'LACIDIPINE 2 MG', 'LACIPIL', NULL, NULL, 1, '2026-12-24 00:44:57', '2026-12-24 00:44:57'),
(900, 'LACIDIPINE 4 MG', 'LACIBLOC', NULL, NULL, 1, '2026-12-24 00:44:57', '2026-12-24 00:44:57'),
(901, 'LACIDIPINE 4 MG', 'LACIPIL', NULL, NULL, 1, '2026-12-24 00:44:57', '2026-12-24 00:44:57'),
(902, 'LACIDIPINE 6 MG', 'LACIPIL', NULL, NULL, 1, '2026-12-24 00:44:57', '2026-12-24 00:44:57'),
(903, 'LINAGLIPTIN 2.5 MG / METFORMIN 500 MG', 'TRAJENTA DUO', NULL, NULL, 1, '2026-12-24 00:44:57', '2026-12-24 00:44:57'),
(904, 'LINAGLIPTIN 5 MG', 'TRAJENTA', NULL, NULL, 1, '2026-12-24 00:44:57', '2026-12-24 00:44:57'),
(905, 'LOSARTAN 100 MG / AMLODIPINE 5 MG', 'TOZAM', NULL, NULL, 1, '2026-12-24 00:44:57', '2026-12-24 00:44:57'),
(906, 'LOSARTAN 50 MG', NULL, NULL, NULL, 1, '2026-12-24 00:44:57', '2026-12-24 00:44:57'),
(907, 'LOSARTAN 50 MG', 'ZARNAT', NULL, NULL, 1, '2026-12-24 00:44:57', '2026-12-24 00:44:57'),
(908, 'LOSARTAN 50 MG / AMLODIPINE 5 MG', 'CARDEA', NULL, NULL, 1, '2026-12-24 00:44:57', '2026-12-24 00:44:57'),
(909, 'LOSARTAN POTASSIUM 50 MG', 'ZARNAT', NULL, NULL, 1, '2026-12-24 00:44:57', '2026-12-24 00:44:57'),
(910, 'MAGNESIUM CITRATE', NULL, NULL, NULL, 1, '2026-12-24 00:44:57', '2026-12-24 00:44:57'),
(911, 'MELATONIN 10 MG', NULL, NULL, NULL, 1, '2026-12-24 00:44:57', '2026-12-24 00:44:57'),
(912, 'MELATONIN 10 MG', 'HEALTHY OPTIONS', NULL, NULL, 1, '2026-12-24 00:44:57', '2026-12-24 00:44:57'),
(913, 'MELATONIN 5 MG', 'HEALTHY OPTIONS', NULL, NULL, 1, '2026-12-24 00:44:57', '2026-12-24 00:44:57'),
(914, 'METFORMIN 1000 MG', NULL, NULL, NULL, 1, '2026-12-24 00:44:57', '2026-12-24 00:44:57'),
(915, 'METFORMIN 1000 MG', 'GLUMET', NULL, NULL, 1, '2026-12-24 00:44:57', '2026-12-24 00:44:57'),
(916, 'METFORMIN 1000 MG', 'GLUMET XR', NULL, NULL, 1, '2026-12-24 00:44:57', '2026-12-24 00:44:57'),
(917, 'METFORMIN 1000 MG', 'GLYFORMET', NULL, NULL, 1, '2026-12-24 00:44:57', '2026-12-24 00:44:57'),
(918, 'METFORMIN 30 MG', 'GLUBITOR', NULL, NULL, 1, '2026-12-24 00:44:57', '2026-12-24 00:44:57'),
(919, 'METFORMIN 500 MG', 'GLYFORMET', NULL, NULL, 1, '2026-12-24 00:44:57', '2026-12-24 00:44:57'),
(920, 'METFORMIN 850 MG', 'GLYFORMET', NULL, NULL, 1, '2026-12-24 00:44:57', '2026-12-24 00:44:57'),
(921, 'METOPROLOL 50 MG', NULL, NULL, NULL, 1, '2026-12-24 00:44:57', '2026-12-24 00:44:57'),
(922, 'METOPROLOL 50 MG', 'BETALOC', NULL, NULL, 1, '2026-12-24 00:44:57', '2026-12-24 00:44:57'),
(923, 'MOSEGOR VITA', NULL, NULL, NULL, 1, '2026-12-24 00:44:57', '2026-12-24 00:44:57'),
(924, 'MOUNJARO 0.5 MG KWIKPEN', NULL, NULL, NULL, 1, '2026-12-24 00:44:57', '2026-12-24 00:44:57'),
(925, 'MOUNJARO 10 MG KWIKPEN', NULL, NULL, NULL, 1, '2026-12-24 00:44:57', '2026-12-24 00:44:57'),
(926, 'MOUNJARO 12.5 MG KWIKPEN', NULL, NULL, NULL, 1, '2026-12-24 00:44:57', '2026-12-24 00:44:57'),
(927, 'MOUNJARO 15 MG KWIKPEN', NULL, NULL, NULL, 1, '2026-12-24 00:44:57', '2026-12-24 00:44:57'),
(928, 'MOUNJARO 2.5 MG KWIKPEN', NULL, NULL, NULL, 1, '2026-12-24 00:44:57', '2026-12-24 00:44:57'),
(929, 'MOUNJARO 5 MG KWIKPEN', NULL, NULL, NULL, 1, '2026-12-24 00:44:57', '2026-12-24 00:44:57'),
(930, 'MOUNJARO 7.5 MG KWIKPEN', NULL, NULL, NULL, 1, '2026-12-24 00:44:57', '2026-12-24 00:44:57'),
(931, 'MULTIVITAMINS + MINERALS', 'CENTRUM SILVER', NULL, NULL, 1, '2026-12-24 00:44:57', '2026-12-24 00:44:57'),
(932, 'NEBIVOLOL 2.5 MG', 'NEBIL', NULL, NULL, 1, '2026-12-24 00:44:57', '2026-12-24 00:44:57'),
(933, 'NEUROBION', NULL, NULL, NULL, 1, '2026-12-24 00:44:57', '2026-12-24 00:44:57'),
(934, 'ORPHENDRINE CITRATE / PARACETAMOL', 'NORGESIC FORTE', NULL, NULL, 1, '2026-12-24 00:44:57', '2026-12-24 00:44:57'),
(935, 'OZEMPIC 1 GRAM PREFILLED PEN', NULL, NULL, NULL, 1, '2026-12-24 00:44:57', '2026-12-24 00:44:57'),
(936, 'PANTOPRAZOLE 40 MG / DOMPERIDONE 30 MG', 'PANTO PLUS', NULL, NULL, 1, '2026-12-24 00:44:57', '2026-12-24 00:44:57'),
(937, 'PARACETAMOL 500 MG', 'BIOGESIC', NULL, NULL, 1, '2026-12-24 00:44:57', '2026-12-24 00:44:57'),
(938, 'PEA+VIT E+ VIT D3 + OMEGO 1300 GRAMS SOFT GEL CAP', 'VRENALA', NULL, NULL, 1, '2026-12-24 00:44:57', '2026-12-24 00:44:57'),
(939, 'PERINDOPRIL / INDAPAMIDE / AMLODIPINE 10 / 1.25 / 5 MG', 'TRIPLIXAM', NULL, NULL, 1, '2026-12-24 00:44:57', '2026-12-24 00:44:57'),
(940, 'PERINDOPRIL / INDAPAMIDE / AMLODIPINE 10 / 2.5 / 10 MG', 'TRIPLIXAM', NULL, NULL, 1, '2026-12-24 00:44:57', '2026-12-24 00:44:57'),
(941, 'PERINDOPRIL / INDAPAMIDE / AMLODIPINE 5 / 1.25 / 10 MG', 'TRIPLIXAM', NULL, NULL, 1, '2026-12-24 00:44:57', '2026-12-24 00:44:57'),
(942, 'PERINDOPRIL 10 MG', 'COVERSYL', NULL, NULL, 1, '2026-12-24 00:44:57', '2026-12-24 00:44:57'),
(943, 'PERINDOPRIL 5 MG', 'COVERSYL', NULL, NULL, 1, '2026-12-24 00:44:57', '2026-12-24 00:44:57'),
(944, 'PERINDOPRIL 5 MG / AMLODIPINE 10 MG', 'COVERAM', NULL, NULL, 1, '2026-12-24 00:44:57', '2026-12-24 00:44:57'),
(945, 'PERINDOPRIL 5 MG / AMLODIPINE 5 MG', 'COVERAM', NULL, NULL, 1, '2026-12-24 00:44:57', '2026-12-24 00:44:57'),
(946, 'PHENYLEPHRINE 10 MG / PARACETAMOL 500 MG', 'NEOZEP NON DROWSE', NULL, NULL, 1, '2026-12-24 00:44:57', '2026-12-24 00:44:57'),
(947, 'PHOSPHOLIPIDS 300 MG', 'ESSENTIALE FORTE', NULL, NULL, 1, '2026-12-24 00:44:57', '2026-12-24 00:44:57'),
(948, 'PIOGLITAZONE 15 MG', 'GLITAZ', NULL, NULL, 1, '2026-12-24 00:44:57', '2026-12-24 00:44:57'),
(949, 'PITAVASTATIN 2 MG', 'PITATOR', NULL, NULL, 1, '2026-12-24 00:44:57', '2026-12-24 00:44:57'),
(950, 'PITAVASTATIN 2 MG / EZETIMIBE 10 MG', 'TONVASCA', NULL, NULL, 1, '2026-12-24 00:44:57', '2026-12-24 00:44:57'),
(951, 'PITAVASTATIN 4 MG', 'PITATOR', NULL, NULL, 1, '2026-12-24 00:44:57', '2026-12-24 00:44:57'),
(952, 'PIZOTIFEN / VITAMIN B', 'MOSEGOR VITA', NULL, NULL, 1, '2026-12-24 00:44:57', '2026-12-24 00:44:57'),
(953, 'POTASSIUM CHLORIDE 750 MG', 'KALIGEN', NULL, NULL, 1, '2026-12-24 00:44:57', '2026-12-24 00:44:57'),
(954, 'POTASSIUM CITRATE 1080', 'CITRAPOS', NULL, NULL, 1, '2026-12-24 00:44:57', '2026-12-24 00:44:57'),
(955, 'RABEPRAZOLE / ITOPRIDE 20 MG + 150 MG', 'SAFIYA', NULL, NULL, 1, '2026-12-24 00:44:57', '2026-12-24 00:44:57'),
(956, 'RAMIPRIL 10 MG', 'RAMIPRO', NULL, NULL, 1, '2026-12-24 00:44:57', '2026-12-24 00:44:57'),
(957, 'RAMIPRIL 2.5 MG', 'RAMIPRO', NULL, NULL, 1, '2026-12-24 00:44:57', '2026-12-24 00:44:57'),
(958, 'RAMIPRIL 5 MG', 'RAMIPRO', NULL, NULL, 1, '2026-12-24 00:44:57', '2026-12-24 00:44:57'),
(959, 'RANOLAZINE 375 MG', 'RANEXIA', NULL, NULL, 1, '2026-12-24 00:44:57', '2026-12-24 00:44:57'),
(960, 'RIVAROXABAN 10 MG', 'XARELTO', NULL, NULL, 1, '2026-12-24 00:44:57', '2026-12-24 00:44:57'),
(961, 'RIVAROXABAN 15 MG', 'RIVOXATOR', NULL, NULL, 1, '2026-12-24 00:44:57', '2026-12-24 00:44:57'),
(962, 'RIVAROXABAN 15 MG', 'XARELTO', NULL, NULL, 1, '2026-12-24 00:44:57', '2026-12-24 00:44:57'),
(963, 'RIVAROXABAN 20 MG', 'XARELTO', NULL, NULL, 1, '2026-12-24 00:44:57', '2026-12-24 00:44:57'),
(964, 'ROSUVASTATIN 10 MG', 'ATHERO', NULL, NULL, 1, '2026-12-24 00:44:57', '2026-12-24 00:44:57'),
(965, 'ROSUVASTATIN 10 MG', 'ROSUSTAT', NULL, NULL, 1, '2026-12-24 00:44:57', '2026-12-24 00:44:57'),
(966, 'ROSUVASTATIN 10 MG', 'ROSWIN', NULL, NULL, 1, '2026-12-24 00:44:57', '2026-12-24 00:44:57'),
(967, 'ROSUVASTATIN 10 MG', 'RUSTOR', NULL, NULL, 1, '2026-12-24 00:44:57', '2026-12-24 00:44:57'),
(968, 'ROSUVASTATIN 10 MG', 'TORUS', NULL, NULL, 1, '2026-12-24 00:44:57', '2026-12-24 00:44:57'),
(969, 'ROSUVASTATIN 10 MG / FENOFIBRATE 160 MG', 'FIBROS', NULL, NULL, 1, '2026-12-24 00:44:57', '2026-12-24 00:44:57'),
(970, 'ROSUVASTATIN 20 MG', NULL, NULL, NULL, 1, '2026-12-24 00:44:57', '2026-12-24 00:44:57'),
(971, 'ROSUVASTATIN 20 MG', 'ATHERO', NULL, NULL, 1, '2026-12-24 00:44:57', '2026-12-24 00:44:57'),
(972, 'ROSUVASTATIN 20 MG', 'ROSUSTAT', NULL, NULL, 1, '2026-12-24 00:44:57', '2026-12-24 00:44:57'),
(973, 'ROSUVASTATIN 20 MG', 'ROSWIN', NULL, NULL, 1, '2026-12-24 00:44:57', '2026-12-24 00:44:57'),
(974, 'ROSUVASTATIN 20 MG', 'RUSTOR', NULL, NULL, 1, '2026-12-24 00:44:57', '2026-12-24 00:44:57'),
(975, 'ROSUVASTATIN 20 MG', 'TORUS', NULL, NULL, 1, '2026-12-24 00:44:57', '2026-12-24 00:44:57'),
(976, 'ROSUVASTATIN 20 MG / EZETIMIBE 10 MG', 'ROZOUR', NULL, NULL, 1, '2026-12-24 00:44:57', '2026-12-24 00:44:57'),
(977, 'ROSUVASTATIN 20 MG / FENOFIBRATE 160 MG', 'FIBROS', NULL, NULL, 1, '2026-12-24 00:44:57', '2026-12-24 00:44:57'),
(978, 'SACUBITRIL-VALSARTAN 100 MG', 'ENTRESTO', NULL, NULL, 1, '2026-12-24 00:44:57', '2026-12-24 00:44:57'),
(979, 'SACUBITRIL-VALSARTAN 100 MG', 'SANARE', NULL, NULL, 1, '2026-12-24 00:44:57', '2026-12-24 00:44:57'),
(980, 'SACUBITRIL-VALSARTAN 200 MG', 'ENTRESTO', NULL, NULL, 1, '2026-12-24 00:44:57', '2026-12-24 00:44:57'),
(981, 'SACUBITRIL-VALSARTAN 200 MG', 'SANARE', NULL, NULL, 1, '2026-12-24 00:44:57', '2026-12-24 00:44:57'),
(982, 'SACUBITRIL-VALSARTAN 50 MG', 'SANARE', NULL, NULL, 1, '2026-12-24 00:44:57', '2026-12-24 00:44:57'),
(983, 'SALMETEROL / FLUTICASONE 50 / 500 MCG DRY POWDER INHALER', 'SALMEFLO', NULL, NULL, 1, '2026-12-24 00:44:57', '2026-12-24 00:44:57'),
(984, 'SPIRONOLACTONE 25 MG', 'SPIRE', NULL, NULL, 1, '2026-12-24 00:44:57', '2026-12-24 00:44:57'),
(985, 'SULODEXIDE 250 LSU', 'VESSEL DUE F', NULL, NULL, 1, '2026-12-24 00:44:57', '2026-12-24 00:44:57'),
(986, 'TELMISARTAN 40 MG', 'CORZAP', NULL, NULL, 1, '2026-12-24 00:44:57', '2026-12-24 00:44:57'),
(987, 'TELMISARTAN 40 MG', 'MERIT', NULL, NULL, 1, '2026-12-24 00:44:57', '2026-12-24 00:44:57'),
(988, 'TELMISARTAN 40 MG', 'TELIGEN', NULL, NULL, 1, '2026-12-24 00:44:57', '2026-12-24 00:44:57'),
(989, 'TELMISARTAN 40 MG', 'TELMIRIN', NULL, NULL, 1, '2026-12-24 00:44:57', '2026-12-24 00:44:57'),
(990, 'TELMISARTAN 40 MG', 'TELMISAR', NULL, NULL, 1, '2026-12-24 00:44:57', '2026-12-24 00:44:57'),
(991, 'TELMISARTAN 40 MG / AMLODIPINE 5 MG', 'TELMISAR', NULL, NULL, 1, '2026-12-24 00:44:57', '2026-12-24 00:44:57'),
(992, 'TELMISARTAN 40 MG / AMLODIPINE 5 MG', 'TELMISAR AM', NULL, NULL, 1, '2026-12-24 00:44:57', '2026-12-24 00:44:57'),
(993, 'TELMISARTAN 40 MG / AMLODIPINE 5 MG', 'VALUGAN', NULL, NULL, 1, '2026-12-24 00:44:57', '2026-12-24 00:44:57'),
(994, 'TELMISARTAN 40 MG / HYDROCHLOROTHIAZIDE 12.5 MG', 'MERIT PLUS', NULL, NULL, 1, '2026-12-24 00:44:57', '2026-12-24 00:44:57'),
(995, 'TELMISARTAN 80 MG', 'CORZAP', NULL, NULL, 1, '2026-12-24 00:44:57', '2026-12-24 00:44:57'),
(996, 'TELMISARTAN 80 MG', 'MERIT', NULL, NULL, 1, '2026-12-24 00:44:57', '2026-12-24 00:44:57'),
(997, 'TELMISARTAN 80 MG', 'MICARDIS', NULL, NULL, 1, '2026-12-24 00:44:57', '2026-12-24 00:44:57'),
(998, 'TELMISARTAN 80 MG', 'TELMIRIN', NULL, NULL, 1, '2026-12-24 00:44:57', '2026-12-24 00:44:57'),
(999, 'TELMISARTAN 80 MG', 'TELMISAR', NULL, NULL, 1, '2026-12-24 00:44:57', '2026-12-24 00:44:57'),
(1000, 'TELMISARTAN 80 MG / AMLODIPINE 10 MG', 'TWYNSTA', NULL, NULL, 1, '2026-12-24 00:44:57', '2026-12-24 00:44:57'),
(1001, 'TELMISARTAN 80 MG / AMLODIPINE 10 MG', 'VALUGAN', NULL, NULL, 1, '2026-12-24 00:44:57', '2026-12-24 00:44:57'),
(1002, 'TELMISARTAN 80 MG / AMLODIPINE 5 MG', 'TELMISAR AM', NULL, NULL, 1, '2026-12-24 00:44:57', '2026-12-24 00:44:57'),
(1003, 'TELMISARTAN 80 MG / AMLODIPINE 5 MG', 'TWYNSTA', NULL, NULL, 1, '2026-12-24 00:44:57', '2026-12-24 00:44:57'),
(1004, 'TELMISARTAN 80 MG / AMLODIPINE 5 MG', 'VALUGAN', NULL, NULL, 1, '2026-12-24 00:44:57', '2026-12-24 00:44:57'),
(1005, 'TERBUTALINE 2.5 MG', 'BRICANYL', NULL, NULL, 1, '2026-12-24 00:44:57', '2026-12-24 00:44:57'),
(1006, 'TOLVAPTAN 15 MG', 'SAMSCA', NULL, NULL, 1, '2026-12-24 00:44:57', '2026-12-24 00:44:57'),
(1007, 'TRAMADOL', NULL, NULL, NULL, 1, '2026-12-24 00:44:57', '2026-12-24 00:44:57'),
(1008, 'TRAMADOL 37.5 MG / PARACETAMOL 325 MG', 'ALGESIA', NULL, NULL, 1, '2026-12-24 00:44:57', '2026-12-24 00:44:57'),
(1009, 'TRIMETAZIDINE 35 MG', 'VESTAR', NULL, NULL, 1, '2026-12-24 00:44:57', '2026-12-24 00:44:57'),
(1010, 'VALSARTAN 160 MG', 'TORVAL', NULL, NULL, 1, '2026-12-24 00:44:57', '2026-12-24 00:44:57'),
(1011, 'VALSARTAN 80 MG', 'TORVAL', NULL, NULL, 1, '2026-12-24 00:44:57', '2026-12-24 00:44:57'),
(1012, 'VERAPAMIL 180 MG', 'ISOPTIN SR', NULL, NULL, 1, '2026-12-24 00:44:57', '2026-12-24 00:44:57'),
(1013, 'VERAPAMIL 40 MG', 'ISOPTIN', NULL, NULL, 1, '2026-12-24 00:44:57', '2026-12-24 00:44:57'),
(1014, 'VILDAGLIPTIN / METFORMIN 50 / 500 MG', 'VILDAXIL PLUS', NULL, NULL, 1, '2026-12-24 00:44:57', '2026-12-24 00:44:57'),
(1015, 'VILDAGLIPTIN 50 MG / METFORMIN 500 MG', 'VILDAXIL PLUS', NULL, NULL, 1, '2026-12-24 00:44:57', '2026-12-24 00:44:57'),
(1016, 'VITAMIN B1 + B6 + B12', 'PRONERVE', NULL, NULL, 1, '2026-12-24 00:44:57', '2026-12-24 00:44:57'),
(1017, 'WARFARIN 2.5 MG', 'COUMADIN', NULL, NULL, 1, '2026-12-24 00:44:57', '2026-12-24 00:44:57'),
(1018, 'WARFARIN 5 MG', 'COUMADIN', NULL, NULL, 1, '2026-12-24 00:44:57', '2026-12-24 00:44:57'),
(1019, 'ZILONGJIN', NULL, NULL, NULL, 1, '2026-12-24 00:44:57', '2026-12-24 00:44:57');

-- --------------------------------------------------------

--
-- Table structure for table `patients`
--

CREATE TABLE `patients` (
  `patient_id` int(10) UNSIGNED NOT NULL,
  `patient_name` varchar(150) NOT NULL,
  `surname` varchar(100) DEFAULT NULL,
  `first_name` varchar(100) DEFAULT NULL,
  `middle_initial` varchar(10) DEFAULT NULL,
  `date_of_birth` date DEFAULT NULL,
  `sex` varchar(30) DEFAULT NULL,
  `address` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `province_code` varchar(20) DEFAULT NULL,
  `province_name` varchar(150) DEFAULT NULL,
  `city_code` varchar(20) DEFAULT NULL,
  `city_name` varchar(150) DEFAULT NULL,
  `barangay_code` varchar(20) DEFAULT NULL,
  `barangay_name` varchar(150) DEFAULT NULL,
  `street_address` varchar(255) DEFAULT NULL,
  `building_or_subdivision` varchar(255) DEFAULT NULL,
  `postal_code` varchar(20) DEFAULT NULL,
  `latitude` decimal(10,7) DEFAULT NULL,
  `longitude` decimal(10,7) DEFAULT NULL,
  `contact_number` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=armscii8 COLLATE=armscii8_general_ci;

--
-- Dumping data for table `patients`
--

INSERT INTO `patients` (`patient_id`, `patient_name`, `surname`, `first_name`, `middle_initial`, `date_of_birth`, `sex`, `address`, `created_at`, `updated_at`, `province_code`, `province_name`, `city_code`, `city_name`, `barangay_code`, `barangay_name`, `street_address`, `building_or_subdivision`, `postal_code`, `latitude`, `longitude`, `contact_number`) VALUES
(16, 'Marvin O. Depaur', 'Depaur', 'Marvin', 'O.', '1986-05-21', 'M', 'phase 1, pabahay, Muzon, City of San Jose Del Monte, Bulacan, Philippines', '2026-12-21 08:16:01', '2026-12-21 08:16:01', '031400000', 'Bulacan', '031420000', 'City of San Jose Del Monte', '031420007', 'Muzon', 'phase 1', 'pabahay', '3023', NULL, NULL, '09978685987'),
(17, 'maribel O. depaur', 'depaur', 'maribel', 'O.', '2021-08-25', 'F', 'bl9 l2 s8, building, Prenza I, Marilao, Bulacan, Philippines', '2026-12-22 02:58:40', '2026-12-22 02:58:40', '031400000', 'Bulacan', '031411000', 'Marilao', '031411011', 'Prenza I', 'bl9 l2 s8', 'building', '3023', NULL, NULL, '48094'),
(18, 'polop[ol O. test ptr number', 'test ptr number', 'polop[ol', 'O.', '2025-06-22', 'M', 'fatima, Lambakin, Marilao, Bulacan, Philippines', '2026-12-22 03:24:00', '2026-12-22 03:24:00', '031400000', 'Bulacan', '031411000', 'Marilao', '031411004', 'Lambakin', 'fatima', NULL, '2023', NULL, NULL, '091154878932'),
(19, 'forst O. RX logo testing', 'RX logo testing', 'forst', 'O.', '2005-05-04', 'F', 'b9 s4 phase 2 pabahay 2000, Ibayo, Marilao, Bulacan, Philippines', '2026-12-22 03:36:30', '2026-12-22 03:36:30', '031400000', 'Bulacan', '031411000', 'Marilao', '031411003', 'Ibayo', 'b9 s4 phase 2 pabahay 2000', NULL, '2023', NULL, NULL, '09945872684');

-- --------------------------------------------------------

--
-- Table structure for table `prescriptions`
--

CREATE TABLE `prescriptions` (
  `prescription_id` int(10) UNSIGNED NOT NULL,
  `doctor_id` int(10) UNSIGNED NOT NULL,
  `patient_id` int(10) UNSIGNED NOT NULL,
  `prescription_date` date NOT NULL,
  `next_checkup_date` date DEFAULT NULL,
  `next_checkup_time` time DEFAULT NULL,
  `prescription_instructions` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `saved_at` datetime DEFAULT NULL,
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `reference_number` varchar(50) DEFAULT NULL,
  `doctor_snapshot` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`doctor_snapshot`)),
  `patient_snapshot` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`patient_snapshot`)),
  `pdf_file_path` varchar(500) DEFAULT NULL,
  `pdf_filename` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=armscii8 COLLATE=armscii8_general_ci;

--
-- Dumping data for table `prescriptions`
--

INSERT INTO `prescriptions` (`prescription_id`, `doctor_id`, `patient_id`, `prescription_date`, `next_checkup_date`, `next_checkup_time`, `prescription_instructions`, `created_at`, `saved_at`, `updated_at`, `reference_number`, `doctor_snapshot`, `patient_snapshot`, `pdf_file_path`, `pdf_filename`) VALUES
(1, 1, 1, '2026-12-02', '2027-03-31', '16:00:00', 'WE REQUIRE ALL PATIENTS TO MONITOR HOME BP 2X A DAY AND LIST THEM DOWN.', '2026-12-17 03:36:20', NULL, '2026-12-17 03:36:20', NULL, '{\"doctor_id\":1,\"doctor_name\":\"GILBERT C. VILELA\",\"extensions\":\"M.D.,FPCP,FPCC\",\"specialty\":\"INTERNAL MEDICINE - CARDIOLOGY\",\"license_number\":\"53608\",\"ptr_number\":\"1227863\",\"created_at\":\"2026-12-17 10:08:37\",\"updated_at\":\"2026-12-17 10:08:37\",\"general_instructions\":\"WE REQUIRE ALL PATIENTS TO MONITOR HOME BP 2X A DAY AND LIST THEM DOWN.\",\"prescription_header\":\"PHILIPPINE HEART CENTER \\/ MARILAO SAINT MICHAEL FAMILY HOSPITAL, INC.\",\"clinic_name\":\"PHILIPPINE HEART CENTER\",\"clinic_address\":\"Suite 437 MAB East Ave., Q.C.\",\"telephone_number\":\"928-0918\",\"mobile_number\":\"\"}', '{\"patient_name\":\"Jane doe\",\"age\":62,\"sex\":\"M\",\"address\":\"\"}', NULL, NULL),
(2, 1, 2, '2026-12-02', '2027-03-31', '16:00:00', 'WE REQUIRE ALL PATIENTS TO MONITOR HOME BP 2X A DAY AND LIST THEM DOWN.', '2026-12-17 04:25:40', NULL, '2026-12-17 04:25:40', NULL, '{\"doctor_id\":1,\"doctor_name\":\"GILBERT C. VILELA\",\"extensions\":\"M.D.,FPCP,FPCC\",\"specialty\":\"INTERNAL MEDICINE - CARDIOLOGY\",\"license_number\":\"53608\",\"ptr_number\":\"1227863\",\"created_at\":\"2026-12-17 10:08:37\",\"updated_at\":\"2026-12-17 10:08:37\",\"general_instructions\":\"WE REQUIRE ALL PATIENTS TO MONITOR HOME BP 2X A DAY AND LIST THEM DOWN.\",\"prescription_header\":\"PHILIPPINE HEART CENTER \\/ MARILAO SAINT MICHAEL FAMILY HOSPITAL, INC.\",\"clinic_name\":\"PHILIPPINE HEART CENTER\",\"clinic_address\":\"Suite 437 MAB East Ave., Q.C.\",\"telephone_number\":\"928-0918\",\"mobile_number\":\"\"}', '{\"patient_name\":\"as\",\"age\":62,\"sex\":\"M\",\"address\":\"\"}', NULL, NULL),
(3, 1, 3, '2026-12-02', '2027-03-31', '16:00:00', 'WE REQUIRE ALL PATIENTS TO MONITOR HOME BP 2X A DAY AND LIST THEM DOWN.', '2026-12-17 04:27:22', NULL, '2026-12-17 04:27:22', NULL, '{\"doctor_id\":1,\"doctor_name\":\"GILBERT C. VILELA\",\"extensions\":\"M.D.,FPCP,FPCC\",\"specialty\":\"INTERNAL MEDICINE - CARDIOLOGY\",\"license_number\":\"53608\",\"ptr_number\":\"1227863\",\"created_at\":\"2026-12-17 10:08:37\",\"updated_at\":\"2026-12-17 10:08:37\",\"general_instructions\":\"WE REQUIRE ALL PATIENTS TO MONITOR HOME BP 2X A DAY AND LIST THEM DOWN.\",\"prescription_header\":\"PHILIPPINE HEART CENTER \\/ MARILAO SAINT MICHAEL FAMILY HOSPITAL, INC.\",\"clinic_name\":\"PHILIPPINE HEART CENTER\",\"clinic_address\":\"Suite 437 MAB East Ave., Q.C.\",\"telephone_number\":\"928-0918\",\"mobile_number\":\"\"}', '{\"patient_name\":\"Prince Red M. De Leon(test)\",\"age\":21,\"sex\":\"M\",\"address\":\"\"}', NULL, NULL),
(4, 1, 3, '2026-12-02', '2027-03-31', '16:00:00', 'WE REQUIRE ALL PATIENTS TO MONITOR HOME BP 2X A DAY AND LIST THEM DOWN.', '2026-12-17 04:27:24', NULL, '2026-12-17 04:27:24', NULL, '{\"doctor_id\":1,\"doctor_name\":\"GILBERT C. VILELA\",\"extensions\":\"M.D.,FPCP,FPCC\",\"specialty\":\"INTERNAL MEDICINE - CARDIOLOGY\",\"license_number\":\"53608\",\"ptr_number\":\"1227863\",\"created_at\":\"2026-12-17 10:08:37\",\"updated_at\":\"2026-12-17 10:08:37\",\"general_instructions\":\"WE REQUIRE ALL PATIENTS TO MONITOR HOME BP 2X A DAY AND LIST THEM DOWN.\",\"prescription_header\":\"PHILIPPINE HEART CENTER \\/ MARILAO SAINT MICHAEL FAMILY HOSPITAL, INC.\",\"clinic_name\":\"PHILIPPINE HEART CENTER\",\"clinic_address\":\"Suite 437 MAB East Ave., Q.C.\",\"telephone_number\":\"928-0918\",\"mobile_number\":\"\"}', '{\"patient_name\":\"Prince Red M. De Leon(test)\",\"age\":21,\"sex\":\"M\",\"address\":\"\"}', NULL, NULL),
(5, 1, 4, '2026-12-17', '2027-03-31', '16:00:00', 'WE REQUIRE ALL PATIENTS TO MONITOR HOME BP 2X A DAY AND LIST THEM DOWN.', '2026-12-17 05:39:14', NULL, '2026-12-17 05:39:14', NULL, '{\"doctor_id\":1,\"doctor_name\":\"GILBERT C. VILELA\",\"extensions\":\"M.D.,FPCP,FPCC\",\"specialty\":\"INTERNAL MEDICINE - CARDIOLOGY\",\"license_number\":\"53608\",\"ptr_number\":\"1227863\",\"created_at\":\"2026-12-17 10:08:37\",\"updated_at\":\"2026-12-17 10:08:37\",\"general_instructions\":\"WE REQUIRE ALL PATIENTS TO MONITOR HOME BP 2X A DAY AND LIST THEM DOWN.\",\"prescription_header\":\"PHILIPPINE HEART CENTER \\/ MARILAO SAINT MICHAEL FAMILY HOSPITAL, INC.\",\"clinic_name\":\"PHILIPPINE HEART CENTER\",\"clinic_address\":\"Suite 437 MAB East Ave., Q.C.\",\"telephone_number\":\"928-0918\",\"mobile_number\":\"\"}', '{\"patient_name\":\"John Jeffrey\",\"age\":45,\"sex\":\"M\",\"address\":\"ldg marilao\"}', NULL, NULL),
(6, 1, 4, '2026-12-17', '2027-03-31', '16:00:00', 'WE REQUIRE ALL PATIENTS TO MONITOR HOME BP 2X A DAY AND LIST THEM DOWN.', '2026-12-17 05:41:35', NULL, '2026-12-17 05:41:35', NULL, '{\"doctor_id\":1,\"doctor_name\":\"GILBERT C. VILELA\",\"extensions\":\"M.D.,FPCP,FPCC\",\"specialty\":\"INTERNAL MEDICINE - CARDIOLOGY\",\"license_number\":\"53608\",\"ptr_number\":\"1227863\",\"created_at\":\"2026-12-17 10:08:37\",\"updated_at\":\"2026-12-17 10:08:37\",\"general_instructions\":\"WE REQUIRE ALL PATIENTS TO MONITOR HOME BP 2X A DAY AND LIST THEM DOWN.\",\"prescription_header\":\"PHILIPPINE HEART CENTER \\/ MARILAO SAINT MICHAEL FAMILY HOSPITAL, INC.\",\"clinic_name\":\"PHILIPPINE HEART CENTER\",\"clinic_address\":\"Suite 437 MAB East Ave., Q.C.\",\"telephone_number\":\"928-0918\",\"mobile_number\":\"\"}', '{\"patient_name\":\"John Jeffrey\",\"age\":45,\"sex\":\"M\",\"address\":\"ldg marilao\"}', NULL, NULL),
(7, 1, 5, '2026-12-18', '2026-03-18', '16:00:00', 'WE REQUIRE ALL PATIENTS TO MONITOR HOME BP 2X A DAY AND LIST THEM DOWN.', '2026-12-18 07:00:44', NULL, '2026-12-18 07:00:44', NULL, '{\"doctor_id\":1,\"doctor_name\":\"GILBERT C. VILELA\",\"extensions\":\"M.D.,FPCP,FPCC\",\"specialty\":\"INTERNAL MEDICINE - CARDIOLOGY\",\"license_number\":\"53608\",\"ptr_number\":\"1227863\",\"created_at\":\"2026-12-17 10:08:37\",\"updated_at\":\"2026-12-17 10:08:37\",\"general_instructions\":\"WE REQUIRE ALL PATIENTS TO MONITOR HOME BP 2X A DAY AND LIST THEM DOWN.\",\"prescription_header\":\"PHILIPPINE HEART CENTER \\/ MARILAO SAINT MICHAEL FAMILY HOSPITAL, INC.\",\"province_code\":null,\"province_name\":null,\"city_code\":null,\"city_name\":null,\"barangay_code\":null,\"barangay_name\":null,\"street_address\":null,\"building_or_subdivision\":null,\"postal_code\":null,\"latitude\":null,\"longitude\":null,\"google_place_id\":null,\"clinic_name\":\"PHILIPPINE HEART CENTER\",\"clinic_address\":\"Suite 437 MAB East Ave., Q.C.\",\"telephone_number\":\"928-0918\",\"mobile_number\":\"\"}', '{\"patient_name\":\"daniel\",\"age\":30,\"sex\":\"M\",\"address\":\"lot 2 sec8 phase 1, Loma de Gato, Marilao, Bulacan, Philippines\"}', NULL, NULL),
(8, 1, 5, '2026-12-18', '2026-03-18', '16:00:00', 'WE REQUIRE ALL PATIENTS TO MONITOR HOME BP 2X A DAY AND LIST THEM DOWN.', '2026-12-18 07:00:47', NULL, '2026-12-18 07:00:47', NULL, '{\"doctor_id\":1,\"doctor_name\":\"GILBERT C. VILELA\",\"extensions\":\"M.D.,FPCP,FPCC\",\"specialty\":\"INTERNAL MEDICINE - CARDIOLOGY\",\"license_number\":\"53608\",\"ptr_number\":\"1227863\",\"created_at\":\"2026-12-17 10:08:37\",\"updated_at\":\"2026-12-17 10:08:37\",\"general_instructions\":\"WE REQUIRE ALL PATIENTS TO MONITOR HOME BP 2X A DAY AND LIST THEM DOWN.\",\"prescription_header\":\"PHILIPPINE HEART CENTER \\/ MARILAO SAINT MICHAEL FAMILY HOSPITAL, INC.\",\"province_code\":null,\"province_name\":null,\"city_code\":null,\"city_name\":null,\"barangay_code\":null,\"barangay_name\":null,\"street_address\":null,\"building_or_subdivision\":null,\"postal_code\":null,\"latitude\":null,\"longitude\":null,\"google_place_id\":null,\"clinic_name\":\"PHILIPPINE HEART CENTER\",\"clinic_address\":\"Suite 437 MAB East Ave., Q.C.\",\"telephone_number\":\"928-0918\",\"mobile_number\":\"\"}', '{\"patient_name\":\"daniel\",\"age\":30,\"sex\":\"M\",\"address\":\"lot 2 sec8 phase 1, Loma de Gato, Marilao, Bulacan, Philippines\"}', NULL, NULL),
(9, 1, 5, '2026-12-18', '2026-03-18', '16:00:00', 'WE REQUIRE ALL PATIENTS TO MONITOR HOME BP 2X A DAY AND LIST THEM DOWN.', '2026-12-18 07:00:50', NULL, '2026-12-18 07:00:50', NULL, '{\"doctor_id\":1,\"doctor_name\":\"GILBERT C. VILELA\",\"extensions\":\"M.D.,FPCP,FPCC\",\"specialty\":\"INTERNAL MEDICINE - CARDIOLOGY\",\"license_number\":\"53608\",\"ptr_number\":\"1227863\",\"created_at\":\"2026-12-17 10:08:37\",\"updated_at\":\"2026-12-17 10:08:37\",\"general_instructions\":\"WE REQUIRE ALL PATIENTS TO MONITOR HOME BP 2X A DAY AND LIST THEM DOWN.\",\"prescription_header\":\"PHILIPPINE HEART CENTER \\/ MARILAO SAINT MICHAEL FAMILY HOSPITAL, INC.\",\"province_code\":null,\"province_name\":null,\"city_code\":null,\"city_name\":null,\"barangay_code\":null,\"barangay_name\":null,\"street_address\":null,\"building_or_subdivision\":null,\"postal_code\":null,\"latitude\":null,\"longitude\":null,\"google_place_id\":null,\"clinic_name\":\"PHILIPPINE HEART CENTER\",\"clinic_address\":\"Suite 437 MAB East Ave., Q.C.\",\"telephone_number\":\"928-0918\",\"mobile_number\":\"\"}', '{\"patient_name\":\"daniel\",\"age\":30,\"sex\":\"M\",\"address\":\"lot 2 sec8 phase 1, Loma de Gato, Marilao, Bulacan, Philippines\"}', NULL, NULL),
(10, 1, 5, '2026-12-18', '2027-03-18', '16:00:00', 'WE REQUIRE ALL PATIENTS TO MONITOR HOME BP 2X A DAY AND LIST THEM DOWN.', '2026-12-18 07:05:55', NULL, '2026-12-18 07:05:55', NULL, '{\"doctor_id\":1,\"doctor_name\":\"GILBERT C. VILELA\",\"extensions\":\"M.D.,FPCP,FPCC\",\"specialty\":\"INTERNAL MEDICINE - CARDIOLOGY\",\"license_number\":\"53608\",\"ptr_number\":\"1227863\",\"created_at\":\"2026-12-17 10:08:37\",\"updated_at\":\"2026-12-17 10:08:37\",\"general_instructions\":\"WE REQUIRE ALL PATIENTS TO MONITOR HOME BP 2X A DAY AND LIST THEM DOWN.\",\"prescription_header\":\"PHILIPPINE HEART CENTER \\/ MARILAO SAINT MICHAEL FAMILY HOSPITAL, INC.\",\"province_code\":null,\"province_name\":null,\"city_code\":null,\"city_name\":null,\"barangay_code\":null,\"barangay_name\":null,\"street_address\":null,\"building_or_subdivision\":null,\"postal_code\":null,\"latitude\":null,\"longitude\":null,\"clinic_name\":\"PHILIPPINE HEART CENTER\",\"clinic_address\":\"Suite 437 MAB East Ave., Q.C.\",\"telephone_number\":\"928-0918\",\"mobile_number\":\"\"}', '{\"patient_name\":\"daniel\",\"age\":40,\"sex\":\"M\",\"address\":\"lot 2 sec8 phase 1, sanjose heigths, Muzon, City of San Jose Del Monte, Bulacan, Philippines\"}', NULL, NULL),
(11, 1, 7, '2026-12-21', '2026-03-21', '15:00:00', 'WE REQUIRE ALL PATIENTS TO MONITOR HOME BP 2X A DAY AND LIST THEM DOWN.', '2026-12-21 01:22:23', NULL, '2026-12-21 01:22:23', NULL, '{\"doctor_id\":1,\"doctor_name\":\"GILBERT C. VILELA\",\"extensions\":\"M.D.,FPCP,FPCC\",\"specialty\":\"INTERNAL MEDICINE - CARDIOLOGY\",\"license_number\":\"53608\",\"ptr_number\":\"1227863\",\"created_at\":\"2026-12-17 10:08:37\",\"updated_at\":\"2026-12-17 10:08:37\",\"general_instructions\":\"WE REQUIRE ALL PATIENTS TO MONITOR HOME BP 2X A DAY AND LIST THEM DOWN.\",\"prescription_header\":\"PHILIPPINE HEART CENTER \\/ MARILAO SAINT MICHAEL FAMILY HOSPITAL, INC.\",\"province_code\":null,\"province_name\":null,\"city_code\":null,\"city_name\":null,\"barangay_code\":null,\"barangay_name\":null,\"street_address\":null,\"building_or_subdivision\":null,\"postal_code\":null,\"latitude\":null,\"longitude\":null,\"clinic_name\":\"PHILIPPINE HEART CENTER\",\"clinic_address\":\"Suite 437 MAB East Ave., Q.C.\",\"telephone_number\":\"928-0918\",\"mobile_number\":\"\"}', '{\"patient_name\":\"Maribel Depaur\",\"age\":30,\"sex\":\"F\",\"address\":\"B9 L2 S8 PH1 pabahay 2000, Muzon, City of San Jose Del Monte, Bulacan, Philippines\"}', NULL, NULL),
(12, 1, 8, '2026-12-21', '2027-01-21', '13:43:00', 'WE REQUIRE ALL PATIENTS TO MONITOR HOME BP 2X A DAY AND LIST THEM DOWN.', '2026-12-21 05:43:14', NULL, '2026-12-21 05:43:14', NULL, '{\"doctor_id\":1,\"doctor_name\":\"GILBERT C. VILELA\",\"extensions\":\"M.D.,FPCP,FPCC\",\"specialty\":\"INTERNAL MEDICINE - CARDIOLOGY\",\"license_number\":\"53608\",\"ptr_number\":\"1227863\",\"created_at\":\"2026-12-17 10:08:37\",\"updated_at\":\"2026-12-17 10:08:37\",\"general_instructions\":\"WE REQUIRE ALL PATIENTS TO MONITOR HOME BP 2X A DAY AND LIST THEM DOWN.\",\"prescription_header\":\"PHILIPPINE HEART CENTER \\/ MARILAO SAINT MICHAEL FAMILY HOSPITAL, INC.\",\"province_code\":null,\"province_name\":null,\"city_code\":null,\"city_name\":null,\"barangay_code\":null,\"barangay_name\":null,\"street_address\":null,\"building_or_subdivision\":null,\"postal_code\":null,\"latitude\":null,\"longitude\":null,\"clinic_name\":\"PHILIPPINE HEART CENTER\",\"clinic_address\":\"Suite 437 MAB East Ave., Q.C.\",\"telephone_number\":\"928-0918\",\"mobile_number\":\"\"}', '{\"patient_name\":\"john red de leon\",\"age\":40,\"sex\":\"M\",\"address\":\"phase 2, dolmar, Loma de Gato, Marilao, Bulacan, Philippines\"}', NULL, NULL),
(13, 1, 8, '2026-12-21', '2027-01-21', '13:43:00', 'WE REQUIRE ALL PATIENTS TO MONITOR HOME BP 2X A DAY AND LIST THEM DOWN.', '2026-12-21 05:44:26', NULL, '2026-12-21 05:44:26', NULL, '{\"doctor_id\":1,\"doctor_name\":\"GILBERT C. VILELA\",\"extensions\":\"M.D.,FPCP,FPCC\",\"specialty\":\"INTERNAL MEDICINE - CARDIOLOGY\",\"license_number\":\"53608\",\"ptr_number\":\"1227863\",\"created_at\":\"2026-12-17 10:08:37\",\"updated_at\":\"2026-12-17 10:08:37\",\"general_instructions\":\"WE REQUIRE ALL PATIENTS TO MONITOR HOME BP 2X A DAY AND LIST THEM DOWN.\",\"prescription_header\":\"PHILIPPINE HEART CENTER \\/ MARILAO SAINT MICHAEL FAMILY HOSPITAL, INC.\",\"province_code\":null,\"province_name\":null,\"city_code\":null,\"city_name\":null,\"barangay_code\":null,\"barangay_name\":null,\"street_address\":null,\"building_or_subdivision\":null,\"postal_code\":null,\"latitude\":null,\"longitude\":null,\"clinic_name\":\"PHILIPPINE HEART CENTER\",\"clinic_address\":\"Suite 437 MAB East Ave., Q.C.\",\"telephone_number\":\"928-0918\",\"mobile_number\":\"\"}', '{\"patient_name\":\"john red de leon\",\"age\":40,\"sex\":\"M\",\"address\":\"phase 2, dolmar, Loma de Gato, Marilao, Bulacan, Philippines\"}', NULL, NULL),
(14, 1, 9, '2026-12-21', '2027-02-21', '13:57:00', 'WE REQUIRE ALL PATIENTS TO MONITOR HOME BP 2X A DAY AND LIST THEM DOWN.', '2026-12-21 05:56:36', NULL, '2026-12-21 05:56:36', NULL, '{\"doctor_id\":1,\"doctor_name\":\"GILBERT C. VILELA\",\"extensions\":\"M.D.,FPCP,FPCC\",\"specialty\":\"INTERNAL MEDICINE - CARDIOLOGY\",\"license_number\":\"53608\",\"ptr_number\":\"1227863\",\"created_at\":\"2026-12-17 10:08:37\",\"updated_at\":\"2026-12-17 10:08:37\",\"general_instructions\":\"WE REQUIRE ALL PATIENTS TO MONITOR HOME BP 2X A DAY AND LIST THEM DOWN.\",\"prescription_header\":\"PHILIPPINE HEART CENTER \\/ MARILAO SAINT MICHAEL FAMILY HOSPITAL, INC.\",\"province_code\":null,\"province_name\":null,\"city_code\":null,\"city_name\":null,\"barangay_code\":null,\"barangay_name\":null,\"street_address\":null,\"building_or_subdivision\":null,\"postal_code\":null,\"latitude\":null,\"longitude\":null,\"clinic_name\":\"PHILIPPINE HEART CENTER\",\"clinic_address\":\"Suite 437 MAB East Ave., Q.C.\",\"telephone_number\":\"928-0918\",\"mobile_number\":\"\"}', '{\"patient_name\":\"jeffrey\",\"age\":55,\"sex\":\"M\",\"address\":\"phase 2, Dibibi, Cabarroguis, Quirino, Philippines\"}', NULL, NULL),
(15, 1, 10, '2026-12-21', '2027-03-21', '14:12:00', 'WE REQUIRE ALL PATIENTS TO MONITOR HOME BP 2X A DAY AND LIST THEM DOWN.', '2026-12-21 06:12:25', '2026-12-21 07:12:25', '2026-12-21 06:12:25', NULL, '{\"doctor_id\":1,\"doctor_name\":\"GILBERT C. VILELA\",\"extensions\":\"M.D.,FPCP,FPCC\",\"specialty\":\"INTERNAL MEDICINE - CARDIOLOGY\",\"license_number\":\"53608\",\"ptr_number\":\"1227863\",\"created_at\":\"2026-12-17 10:08:37\",\"updated_at\":\"2026-12-17 10:08:37\",\"general_instructions\":\"WE REQUIRE ALL PATIENTS TO MONITOR HOME BP 2X A DAY AND LIST THEM DOWN.\",\"prescription_header\":\"PHILIPPINE HEART CENTER \\/ MARILAO SAINT MICHAEL FAMILY HOSPITAL, INC.\",\"province_code\":null,\"province_name\":null,\"city_code\":null,\"city_name\":null,\"barangay_code\":null,\"barangay_name\":null,\"street_address\":null,\"building_or_subdivision\":null,\"postal_code\":null,\"latitude\":null,\"longitude\":null,\"clinic_name\":\"PHILIPPINE HEART CENTER\",\"clinic_address\":\"Suite 437 MAB East Ave., Q.C.\",\"telephone_number\":\"928-0918\",\"mobile_number\":\"\"}', '{\"patient_name\":\"beverlyn\",\"age\":48,\"sex\":\"M\",\"address\":\"phase 2, dolmar, Loma de Gato, Marilao, Bulacan, Philippines\"}', 'storage/app/public/prescriptions/2026/December/21/beverlyn.pdf', 'beverlyn.pdf'),
(16, 1, 11, '2026-12-21', '2027-03-21', '14:26:00', 'WE REQUIRE ALL PATIENTS TO MONITOR HOME BP 2X A DAY AND LIST THEM DOWN.', '2026-12-21 06:26:29', '2026-12-21 07:26:29', '2026-12-21 06:26:29', NULL, '{\"doctor_id\":1,\"doctor_name\":\"GILBERT C. VILELA\",\"extensions\":\"M.D.,FPCP,FPCC\",\"specialty\":\"INTERNAL MEDICINE - CARDIOLOGY\",\"license_number\":\"53608\",\"ptr_number\":\"1227863\",\"created_at\":\"2026-12-17 10:08:37\",\"updated_at\":\"2026-12-17 10:08:37\",\"general_instructions\":\"WE REQUIRE ALL PATIENTS TO MONITOR HOME BP 2X A DAY AND LIST THEM DOWN.\",\"prescription_header\":\"PHILIPPINE HEART CENTER \\/ MARILAO SAINT MICHAEL FAMILY HOSPITAL, INC.\",\"province_code\":null,\"province_name\":null,\"city_code\":null,\"city_name\":null,\"barangay_code\":null,\"barangay_name\":null,\"street_address\":null,\"building_or_subdivision\":null,\"postal_code\":null,\"latitude\":null,\"longitude\":null,\"clinic_name\":\"PHILIPPINE HEART CENTER\",\"clinic_address\":\"Suite 437 MAB East Ave., Q.C.\",\"telephone_number\":\"928-0918\",\"mobile_number\":\"\"}', '{\"patient_name\":\"myla depaur\",\"age\":56,\"sex\":\"F\",\"address\":\"phase 1, pabahay, Muzon, City of San Jose Del Monte, Bulacan, Philippines\"}', 'storage/app/public/prescriptions/2026/December/21/myla_depaur.pdf', 'myla_depaur.pdf'),
(17, 1, 12, '2026-12-21', '2027-01-21', '14:44:00', 'WE REQUIRE ALL PATIENTS TO MONITOR HOME BP 2X A DAY AND LIST THEM DOWN.', '2026-12-21 06:44:42', '2026-12-21 07:44:42', '2026-12-21 06:44:42', NULL, '{\"doctor_id\":1,\"doctor_name\":\"GILBERT C. VILELA\",\"extensions\":\"M.D.,FPCP,FPCC\",\"specialty\":\"INTERNAL MEDICINE - CARDIOLOGY\",\"license_number\":\"53608\",\"ptr_number\":\"1227863\",\"created_at\":\"2026-12-17 10:08:37\",\"updated_at\":\"2026-12-17 10:08:37\",\"general_instructions\":\"WE REQUIRE ALL PATIENTS TO MONITOR HOME BP 2X A DAY AND LIST THEM DOWN.\",\"prescription_header\":\"PHILIPPINE HEART CENTER \\/ MARILAO SAINT MICHAEL FAMILY HOSPITAL, INC.\",\"province_code\":null,\"province_name\":null,\"city_code\":null,\"city_name\":null,\"barangay_code\":null,\"barangay_name\":null,\"street_address\":null,\"building_or_subdivision\":null,\"postal_code\":null,\"latitude\":null,\"longitude\":null,\"clinic_name\":\"PHILIPPINE HEART CENTER\",\"clinic_address\":\"Suite 437 MAB East Ave., Q.C.\",\"telephone_number\":\"928-0918\",\"mobile_number\":\"\"}', '{\"patient_name\":\"edwin\",\"age\":60,\"sex\":\"M\",\"address\":\"phase 1, pabahay, Muzon, City of San Jose Del Monte, Bulacan, Philippines\"}', 'storage/app/public/prescriptions/2026/December/21/edwin.pdf', 'edwin.pdf'),
(18, 1, 13, '2026-12-21', '2027-02-21', '15:00:00', 'WE REQUIRE ALL PATIENTS TO MONITOR HOME BP 2X A DAY AND LIST THEM DOWN.', '2026-12-21 07:00:49', '2026-12-21 08:00:49', '2026-12-21 07:00:49', NULL, '{\"doctor_id\":1,\"doctor_name\":\"GILBERT C. VILELA\",\"extensions\":\"M.D.,FPCP,FPCC\",\"specialty\":\"INTERNAL MEDICINE - CARDIOLOGY\",\"license_number\":\"53608\",\"ptr_number\":\"1227863\",\"created_at\":\"2026-12-17 10:08:37\",\"updated_at\":\"2026-12-17 10:08:37\",\"general_instructions\":\"WE REQUIRE ALL PATIENTS TO MONITOR HOME BP 2X A DAY AND LIST THEM DOWN.\",\"prescription_header\":\"PHILIPPINE HEART CENTER \\/ MARILAO SAINT MICHAEL FAMILY HOSPITAL, INC.\",\"province_code\":null,\"province_name\":null,\"city_code\":null,\"city_name\":null,\"barangay_code\":null,\"barangay_name\":null,\"street_address\":null,\"building_or_subdivision\":null,\"postal_code\":null,\"latitude\":null,\"longitude\":null,\"clinic_name\":\"PHILIPPINE HEART CENTER\",\"clinic_address\":\"Suite 437 MAB East Ave., Q.C.\",\"telephone_number\":\"928-0918\",\"mobile_number\":\"\"}', '{\"patient_name\":\"mylin\",\"age\":36,\"sex\":\"F\",\"address\":\"phase 1, pabahay, Muzon, City of San Jose Del Monte, Bulacan, Philippines\"}', 'storage/app/public/prescriptions/2026/December/21/mylin.pdf', 'mylin.pdf'),
(19, 1, 14, '2026-12-21', '2027-03-21', '18:00:00', 'WE REQUIRE ALL PATIENTS TO MONITOR HOME BP 2X A DAY AND LIST THEM DOWN.', '2026-12-21 07:07:37', '2026-12-21 08:07:37', '2026-12-21 07:07:37', NULL, '{\"doctor_id\":1,\"doctor_name\":\"GILBERT C. VILELA\",\"extensions\":\"M.D.,FPCP,FPCC\",\"specialty\":\"INTERNAL MEDICINE - CARDIOLOGY\",\"license_number\":\"53608\",\"ptr_number\":\"1227863\",\"created_at\":\"2026-12-17 10:08:37\",\"updated_at\":\"2026-12-17 10:08:37\",\"general_instructions\":\"WE REQUIRE ALL PATIENTS TO MONITOR HOME BP 2X A DAY AND LIST THEM DOWN.\",\"prescription_header\":\"PHILIPPINE HEART CENTER \\/ MARILAO SAINT MICHAEL FAMILY HOSPITAL, INC.\",\"province_code\":null,\"province_name\":null,\"city_code\":null,\"city_name\":null,\"barangay_code\":null,\"barangay_name\":null,\"street_address\":null,\"building_or_subdivision\":null,\"postal_code\":null,\"latitude\":null,\"longitude\":null,\"clinic_name\":\"PHILIPPINE HEART CENTER\",\"clinic_address\":\"Suite 437 MAB East Ave., Q.C.\",\"telephone_number\":\"928-0918\",\"mobile_number\":\"\"}', '{\"patient_name\":\"test 3\",\"age\":54,\"sex\":\"M\",\"address\":\"San Juan, Malvar, Batangas, Philippines\"}', 'storage/app/public/prescriptions/2026/December/21/test_3.pdf', 'test_3.pdf'),
(20, 1, 15, '2026-12-21', '2027-03-21', '17:00:00', 'WE REQUIRE ALL PATIENTS TO MONITOR HOME BP 2X A DAY AND LIST THEM DOWN.', '2026-12-21 07:31:59', '2026-12-21 08:31:59', '2026-12-21 07:32:02', NULL, '{\"doctor_id\":1,\"doctor_name\":\"GILBERT C. VILELA\",\"extensions\":\"M.D.,FPCP,FPCC\",\"specialty\":\"INTERNAL MEDICINE - CARDIOLOGY\",\"license_number\":\"53608\",\"ptr_number\":\"1227863\",\"created_at\":\"2026-12-17 10:08:37\",\"updated_at\":\"2026-12-17 10:08:37\",\"general_instructions\":\"WE REQUIRE ALL PATIENTS TO MONITOR HOME BP 2X A DAY AND LIST THEM DOWN.\",\"prescription_header\":\"PHILIPPINE HEART CENTER \\/ MARILAO SAINT MICHAEL FAMILY HOSPITAL, INC.\",\"province_code\":null,\"province_name\":null,\"city_code\":null,\"city_name\":null,\"barangay_code\":null,\"barangay_name\":null,\"street_address\":null,\"building_or_subdivision\":null,\"postal_code\":null,\"latitude\":null,\"longitude\":null,\"clinic_name\":\"PHILIPPINE HEART CENTER\",\"clinic_address\":\"Suite 437 MAB East Ave., Q.C.\",\"telephone_number\":\"928-0918\",\"mobile_number\":\"\"}', '{\"patient_name\":\"test 4\",\"age\":45,\"sex\":\"M\",\"address\":\"wertyuio,kmjhgfv bn, building, Lambakin, Marilao, Bulacan, Philippines\"}', 'storage/app/public/prescriptions/2026/December/21/test_4.pdf', 'test_4.pdf'),
(21, 1, 16, '2026-12-22', '2027-01-22', '10:24:00', 'WE REQUIRE ALL PATIENTS TO MONITOR HOME BP 2X A DAY AND LIST THEM DOWN.', '2026-12-22 02:24:46', '2026-12-22 03:24:46', '2026-12-22 02:24:49', NULL, '{\"doctor_id\":1,\"doctor_name\":\"GILBERT C. VILELA\",\"extensions\":\"M.D.,FPCP,FPCC\",\"specialty\":\"INTERNAL MEDICINE - CARDIOLOGY\",\"license_number\":\"53608\",\"ptr_number\":\"1227863\",\"created_at\":\"2026-12-17 10:08:37\",\"updated_at\":\"2026-12-17 10:08:37\",\"general_instructions\":\"WE REQUIRE ALL PATIENTS TO MONITOR HOME BP 2X A DAY AND LIST THEM DOWN.\",\"prescription_header\":\"PHILIPPINE HEART CENTER \\/ MARILAO SAINT MICHAEL FAMILY HOSPITAL, INC.\",\"province_code\":null,\"province_name\":null,\"city_code\":null,\"city_name\":null,\"barangay_code\":null,\"barangay_name\":null,\"street_address\":null,\"building_or_subdivision\":null,\"postal_code\":null,\"latitude\":null,\"longitude\":null,\"clinic_name\":\"PHILIPPINE HEART CENTER\",\"clinic_address\":\"Suite 437 MAB East Ave., Q.C.\",\"telephone_number\":\"928-0918\",\"mobile_number\":\"\"}', '{\"patient_name\":\"Marvin O. Depaur\",\"date_of_birth\":\"1986-05-21\",\"age\":40,\"sex\":\"M\",\"address\":\"phase 1, pabahay, Muzon, City of San Jose Del Monte, Bulacan, Philippines\",\"contact_number\":\"09978685987\"}', 'storage/app/public/prescriptions/2026/December/22/Marvin_O_Depaur.pdf', 'Marvin_O_Depaur.pdf'),
(22, 1, 17, '2026-12-22', '2027-03-23', '12:00:00', 'WE REQUIRE ALL PATIENTS TO MONITOR HOME BP 2X A DAY AND LIST THEM DOWN.', '2026-12-22 02:59:19', '2026-12-22 03:59:19', '2026-12-22 02:59:22', NULL, '{\"doctor_id\":1,\"doctor_name\":\"GILBERT C. VILELA\",\"extensions\":\"M.D.,FPCP,FPCC\",\"specialty\":\"INTERNAL MEDICINE - CARDIOLOGY\",\"license_number\":\"53608\",\"ptr_number\":\"1227863\",\"created_at\":\"2026-12-17 10:08:37\",\"updated_at\":\"2026-12-17 10:08:37\",\"general_instructions\":\"WE REQUIRE ALL PATIENTS TO MONITOR HOME BP 2X A DAY AND LIST THEM DOWN.\",\"prescription_header\":\"PHILIPPINE HEART CENTER \\/ MARILAO SAINT MICHAEL FAMILY HOSPITAL, INC.\",\"province_code\":null,\"province_name\":null,\"city_code\":null,\"city_name\":null,\"barangay_code\":null,\"barangay_name\":null,\"street_address\":null,\"building_or_subdivision\":null,\"postal_code\":null,\"latitude\":null,\"longitude\":null,\"clinic_name\":\"PHILIPPINE HEART CENTER\",\"clinic_address\":\"Suite 437 MAB East Ave., Q.C.\",\"telephone_number\":\"928-0918\",\"mobile_number\":\"\"}', '{\"patient_name\":\"maribel O. depaur\",\"date_of_birth\":\"2021-08-25\",\"age\":5,\"sex\":\"F\",\"address\":\"bl9 l2 s8, building, Prenza I, Marilao, Bulacan, Philippines\",\"contact_number\":\"48094\"}', 'storage/app/public/prescriptions/2026/December/22/maribel_O_depaur.pdf', 'maribel_O_depaur.pdf'),
(23, 1, 17, '2026-12-22', '2027-03-23', '12:00:00', 'WE REQUIRE ALL PATIENTS TO MONITOR HOME BP 2X A DAY AND LIST THEM DOWN.', '2026-12-22 02:59:25', '2026-12-22 03:59:25', '2026-12-22 02:59:27', NULL, '{\"doctor_id\":1,\"doctor_name\":\"GILBERT C. VILELA\",\"extensions\":\"M.D.,FPCP,FPCC\",\"specialty\":\"INTERNAL MEDICINE - CARDIOLOGY\",\"license_number\":\"53608\",\"ptr_number\":\"1227863\",\"created_at\":\"2026-12-17 10:08:37\",\"updated_at\":\"2026-12-17 10:08:37\",\"general_instructions\":\"WE REQUIRE ALL PATIENTS TO MONITOR HOME BP 2X A DAY AND LIST THEM DOWN.\",\"prescription_header\":\"PHILIPPINE HEART CENTER \\/ MARILAO SAINT MICHAEL FAMILY HOSPITAL, INC.\",\"province_code\":null,\"province_name\":null,\"city_code\":null,\"city_name\":null,\"barangay_code\":null,\"barangay_name\":null,\"street_address\":null,\"building_or_subdivision\":null,\"postal_code\":null,\"latitude\":null,\"longitude\":null,\"clinic_name\":\"PHILIPPINE HEART CENTER\",\"clinic_address\":\"Suite 437 MAB East Ave., Q.C.\",\"telephone_number\":\"928-0918\",\"mobile_number\":\"\"}', '{\"patient_name\":\"maribel O. depaur\",\"date_of_birth\":\"2021-08-25\",\"age\":5,\"sex\":\"F\",\"address\":\"bl9 l2 s8, building, Prenza I, Marilao, Bulacan, Philippines\",\"contact_number\":\"48094\"}', 'storage/app/public/prescriptions/2026/December/22/maribel_O_depaur_002.pdf', 'maribel_O_depaur_002.pdf'),
(24, 1, 18, '2026-12-22', NULL, NULL, 'WE REQUIRE ALL PATIENTS TO MONITOR HOME BP 2X A DAY AND LIST THEM DOWN.', '2026-12-22 03:24:26', '2026-12-22 04:24:26', '2026-12-22 03:24:29', NULL, '{\"doctor_id\":1,\"doctor_name\":\"GILBERT C. VILELA\",\"extensions\":\"M.D.,FPCP,FPCC\",\"specialty\":\"INTERNAL MEDICINE - CARDIOLOGY\",\"license_number\":\"53608\",\"ptr_number\":\"12278631\",\"created_at\":\"2026-12-17 10:08:37\",\"updated_at\":\"2026-12-22 11:22:42\",\"general_instructions\":null,\"prescription_header\":null,\"province_code\":null,\"province_name\":null,\"city_code\":null,\"city_name\":null,\"barangay_code\":null,\"barangay_name\":null,\"street_address\":null,\"building_or_subdivision\":null,\"postal_code\":null,\"latitude\":null,\"longitude\":null,\"clinic_name\":\"PHILIPPINE HEART CENTER\",\"clinic_address\":\"Philippines\",\"telephone_number\":\"928-0918\",\"mobile_number\":null}', '{\"patient_name\":\"polop[ol O. test ptr number\",\"date_of_birth\":\"2025-06-22\",\"age\":1,\"sex\":\"M\",\"address\":\"fatima, Lambakin, Marilao, Bulacan, Philippines\",\"contact_number\":\"091154878932\"}', 'storage/app/public/prescriptions/2026/December/22/polop_ol_O_test_ptr_number.pdf', 'polop_ol_O_test_ptr_number.pdf'),
(25, 1, 19, '2026-12-22', '2027-07-15', '17:00:00', 'WE REQUIRE ALL PATIENTS TO MONITOR HOME BP 2X A DAY AND LIST THEM DOWN.', '2026-12-22 03:37:46', '2026-12-22 04:37:46', '2026-12-22 03:37:49', NULL, '{\"doctor_id\":1,\"doctor_name\":\"GILBERT C. VILELA\",\"extensions\":\"M.D.,FPCP,FPCC\",\"specialty\":\"INTERNAL MEDICINE - CARDIOLOGY\",\"license_number\":\"53608\",\"ptr_number\":\"1227863\",\"created_at\":\"2026-12-17 10:08:37\",\"updated_at\":\"2026-12-22 11:25:09\",\"general_instructions\":null,\"prescription_header\":null,\"province_code\":null,\"province_name\":null,\"city_code\":null,\"city_name\":null,\"barangay_code\":null,\"barangay_name\":null,\"street_address\":null,\"building_or_subdivision\":null,\"postal_code\":null,\"latitude\":null,\"longitude\":null,\"clinic_name\":\"PHILIPPINE HEART CENTER\",\"clinic_address\":\"Philippines\",\"telephone_number\":\"928-0918\",\"mobile_number\":null}', '{\"patient_name\":\"forst O. RX logo testing\",\"date_of_birth\":\"2005-05-04\",\"age\":21,\"sex\":\"F\",\"address\":\"b9 s4 phase 2 pabahay 2000, Ibayo, Marilao, Bulacan, Philippines\",\"contact_number\":\"09945872684\"}', 'storage/app/public/prescriptions/2026/December/22/forst_O_RX_logo_testing.pdf', 'forst_O_RX_logo_testing.pdf');

-- --------------------------------------------------------

--
-- Table structure for table `prescription_documents`
--

CREATE TABLE `prescription_documents` (
  `document_id` int(10) UNSIGNED NOT NULL,
  `prescription_id` int(10) UNSIGNED NOT NULL,
  `version_number` smallint(5) UNSIGNED NOT NULL DEFAULT 1,
  `storage_path` varchar(500) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=armscii8 COLLATE=armscii8_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `prescription_items`
--

CREATE TABLE `prescription_items` (
  `prescription_item_id` int(10) UNSIGNED NOT NULL,
  `prescription_id` int(10) UNSIGNED NOT NULL,
  `medicine_id` int(10) UNSIGNED DEFAULT NULL,
  `quantity` int(10) UNSIGNED NOT NULL,
  `breakfast_dose` varchar(50) DEFAULT NULL,
  `lunch_dose` varchar(50) DEFAULT NULL,
  `dinner_dose` varchar(50) DEFAULT NULL,
  `item_instructions` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `medicine_name_snapshot` varchar(150) NOT NULL,
  `brand_name_snapshot` varchar(150) DEFAULT NULL,
  `strength_snapshot` varchar(80) DEFAULT NULL,
  `dosage_form_snapshot` varchar(80) DEFAULT NULL,
  `display_order` smallint(5) UNSIGNED NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=armscii8 COLLATE=armscii8_general_ci;

--
-- Dumping data for table `prescription_items`
--

INSERT INTO `prescription_items` (`prescription_item_id`, `prescription_id`, `medicine_id`, `quantity`, `breakfast_dose`, `lunch_dose`, `dinner_dose`, `item_instructions`, `created_at`, `medicine_name_snapshot`, `brand_name_snapshot`, `strength_snapshot`, `dosage_form_snapshot`, `display_order`) VALUES
(1, 1, NULL, 150, '0', '0', '1', NULL, '2026-12-17 03:36:20', 'TELMISARTAN 80 MG / AMLODIPINE 10 MG', 'VALUGAN', NULL, NULL, 1),
(2, 1, NULL, 150, '1/2', '0', '1/2', NULL, '2026-12-17 03:36:20', 'CARVEDILOL 25 MG', 'DILABLOC', NULL, NULL, 2),
(3, 1, NULL, 150, '0', '0', '1', NULL, '2026-12-17 03:36:20', 'PITAVASTATIN 2 MG / EZETIMIBE 10 MG', 'TONVASCA', NULL, NULL, 3),
(4, 2, NULL, 150, '0', '0', '1', NULL, '2026-12-17 04:25:40', 'TELMISARTAN 80 MG / AMLODIPINE 10 MG', 'VALUGAN', NULL, NULL, 1),
(5, 2, NULL, 150, '1/2', '0', '1/2', NULL, '2026-12-17 04:25:40', 'CARVEDILOL 25 MG', 'DILABLOC', NULL, NULL, 2),
(6, 2, NULL, 150, '0', '0', '1', NULL, '2026-12-17 04:25:40', 'PITAVASTATIN 2 MG / EZETIMIBE 10 MG', 'TONVASCA', NULL, NULL, 3),
(7, 3, NULL, 150, '0', '0', '1', NULL, '2026-12-17 04:27:22', 'TELMISARTAN 80 MG / AMLODIPINE 10 MG', 'VALUGAN', NULL, NULL, 1),
(8, 3, NULL, 150, '1/2', '0', '1/2', NULL, '2026-12-17 04:27:22', 'CARVEDILOL 25 MG', 'DILABLOC', NULL, NULL, 2),
(9, 3, NULL, 150, '0', '0', '1', NULL, '2026-12-17 04:27:22', 'PITAVASTATIN 2 MG / EZETIMIBE 10 MG', 'TONVASCA', NULL, NULL, 3),
(10, 4, NULL, 150, '0', '0', '1', NULL, '2026-12-17 04:27:24', 'TELMISARTAN 80 MG / AMLODIPINE 10 MG', 'VALUGAN', NULL, NULL, 1),
(11, 4, NULL, 150, '1/2', '0', '1/2', NULL, '2026-12-17 04:27:24', 'CARVEDILOL 25 MG', 'DILABLOC', NULL, NULL, 2),
(12, 4, NULL, 150, '0', '0', '1', NULL, '2026-12-17 04:27:24', 'PITAVASTATIN 2 MG / EZETIMIBE 10 MG', 'TONVASCA', NULL, NULL, 3),
(13, 5, NULL, 150, '0', '0', '1', NULL, '2026-12-17 05:39:14', 'TELMISARTAN 80 MG / AMLODIPINE 10 MG', 'VALUGAN', NULL, NULL, 1),
(14, 5, NULL, 150, '1/2', '0', '1/2', NULL, '2026-12-17 05:39:14', 'CARVEDILOL 25 MG', 'DILABLOC', NULL, NULL, 2),
(15, 5, NULL, 150, '0', '0', '1', NULL, '2026-12-17 05:39:14', 'PITAVASTATIN 2 MG / EZETIMIBE 10 MG', 'TONVASCA', NULL, NULL, 3),
(16, 6, NULL, 150, '0', '0', '1', NULL, '2026-12-17 05:41:35', 'TELMISARTAN 80 MG / AMLODIPINE 10 MG', 'VALUGAN', NULL, NULL, 1),
(17, 6, NULL, 150, '1/2', '0', '1/2', NULL, '2026-12-17 05:41:35', 'CARVEDILOL 25 MG', 'DILABLOC', NULL, NULL, 2),
(18, 6, NULL, 150, '0', '0', '1', NULL, '2026-12-17 05:41:35', 'PITAVASTATIN 2 MG / EZETIMIBE 10 MG', 'TONVASCA', NULL, NULL, 3),
(19, 6, NULL, 150, '0', '0', '0', NULL, '2026-12-17 05:41:35', 'ATORVASTATIN', 'Atorvastatin', NULL, NULL, 4),
(20, 7, NULL, 150, '1', '0', '0', NULL, '2026-12-18 07:00:44', 'AMLODIPINE 10 MG TABLET', 'VALUGAN', NULL, NULL, 1),
(21, 8, NULL, 150, '1', '0', '0', NULL, '2026-12-18 07:00:47', 'AMLODIPINE 10 MG TABLET', 'VALUGAN', NULL, NULL, 1),
(22, 9, NULL, 150, '1', '0', '0', NULL, '2026-12-18 07:00:50', 'AMLODIPINE 10 MG TABLET', 'VALUGAN', NULL, NULL, 1),
(23, 10, NULL, 150, '1', '0', '1', NULL, '2026-12-18 07:05:55', 'AMLODIPINE 10 MG TABLET', 'VALUGAN', NULL, NULL, 1),
(24, 11, NULL, 150, '1', '0', '0', NULL, '2026-12-21 01:22:23', 'TELMISARTAN 80 MG TABLET', 'VALUGAN', NULL, NULL, 1),
(25, 11, NULL, 150, '1', '0', '1', NULL, '2026-12-21 01:22:23', 'ROSUVASTATIN 20 MG TABLET', 'TORUS', NULL, NULL, 2),
(26, 11, NULL, 150, '1', '1', '1', NULL, '2026-12-21 01:22:23', 'PITAVASTATIN 2 MG TABLET', 'TONVASCA', NULL, NULL, 3),
(27, 12, NULL, 150, '1', '1', '1', NULL, '2026-12-21 05:43:14', 'AMIODARONE 200 MG', 'AMIODARONE', NULL, NULL, 1),
(28, 12, NULL, 150, '1', '1', '1', NULL, '2026-12-21 05:43:14', 'AMLODIPINE 5 MG', 'AMLODIPINE', NULL, NULL, 2),
(29, 12, NULL, 150, '1', '1', '1', NULL, '2026-12-21 05:43:14', 'ASPIRIN 100 MG', 'ASPIRIN', NULL, NULL, 3),
(30, 13, NULL, 150, '1', '1', '1', NULL, '2026-12-21 05:44:26', 'AMIODARONE 200 MG', 'AMIODARONE', NULL, NULL, 1),
(31, 13, NULL, 150, '1', '1', '1', NULL, '2026-12-21 05:44:26', 'AMLODIPINE 5 MG', 'AMLODIPINE', NULL, NULL, 2),
(32, 13, NULL, 150, '1', '1', '1', NULL, '2026-12-21 05:44:26', 'ASPIRIN 100 MG', 'ASPIRIN', NULL, NULL, 3),
(33, 14, NULL, 150, '0', '0', '0', NULL, '2026-12-21 05:56:36', 'AMBROXOL 30 MG', 'MUCOSOLVAN', NULL, NULL, 1),
(34, 15, NULL, 150, '0', '0', '0', NULL, '2026-12-21 06:12:25', 'ASPIRIN 80 MG', 'ASPIRIN', NULL, NULL, 1),
(35, 16, NULL, 150, '0', '0', '0', NULL, '2026-12-21 06:26:29', 'APIXABAN 5 MG', 'URANIA', NULL, NULL, 1),
(36, 16, NULL, 150, '0', '0', '0', NULL, '2026-12-21 06:26:29', 'ASPIRIN 80 MG', 'ASPIRIN', NULL, NULL, 2),
(37, 17, NULL, 150, '1', '1', '1', NULL, '2026-12-21 06:44:42', 'AMBROXOL 30 MG', 'MUCOSOLVAN', NULL, NULL, 1),
(38, 17, NULL, 150, '1', '1', '1', NULL, '2026-12-21 06:44:42', 'AMIODARONE 200 MG', 'AMIRON', NULL, NULL, 2),
(39, 17, NULL, 150, '1', '1', '1', NULL, '2026-12-21 06:44:42', 'APIXABAN 2.5 MG', 'URANIA', NULL, NULL, 3),
(40, 17, NULL, 150, '1', '1', '1', NULL, '2026-12-21 06:44:42', 'AMOXICILLIN / CLAVULANATE ( CLAVUCLAV ) 500/125', 'AMOXICILLIN / CLAVULANATE ( CLAVUCLAV ) 500/125', NULL, NULL, 4),
(41, 18, NULL, 150, '1', '1', '1', NULL, '2026-12-21 07:00:49', 'AMLODIPINE 10 MG / 160 MG', 'VALIANZ', NULL, NULL, 1),
(42, 18, NULL, 150, '1', '1', '1', NULL, '2026-12-21 07:00:49', 'AMLODIPINE 5 MG / 160 MG', 'VALIANZ', NULL, NULL, 2),
(43, 18, NULL, 150, '1', '1', '1', NULL, '2026-12-21 07:00:49', 'AMLODIPINE 5 MG / 80 MG', 'VALSARAM', NULL, NULL, 3),
(44, 19, NULL, 150, '1', '1', '1', NULL, '2026-12-21 07:07:37', 'ALPHAMETHRIN 10% E.C.', 'ALPHASURE', NULL, NULL, 1),
(45, 19, NULL, 150, '1', '0', '0', NULL, '2026-12-21 07:07:37', 'AMIODARONE 200 MG', 'AMIODARONE', NULL, NULL, 2),
(46, 19, NULL, 150, '0', '1', '0', NULL, '2026-12-21 07:07:37', 'AMLODIPINE 10 MG', 'AMLODIPINE', NULL, NULL, 3),
(47, 19, NULL, 150, '0', '0', '1', NULL, '2026-12-21 07:07:37', 'ASPIRIN 100 MG', 'ASPIRIN', NULL, NULL, 4),
(48, 21, NULL, 150, '1', '1', '0', NULL, '2026-12-22 02:24:46', 'AMBROXOL 30 MG', 'MUCOSOLVAN', NULL, NULL, 1),
(49, 21, NULL, 150, '1', '0', '1', NULL, '2026-12-22 02:24:46', 'AMIODARONE 200 MG', 'AMIRON', NULL, NULL, 2),
(50, 22, NULL, 150, '1', '0', '1', NULL, '2026-12-22 02:59:19', 'AMIODARONE 200 MG', 'AMIODARONE', NULL, NULL, 1),
(51, 23, NULL, 150, '1', '0', '1', NULL, '2026-12-22 02:59:25', 'AMIODARONE 200 MG', 'AMIODARONE', NULL, NULL, 1),
(52, 24, NULL, 150, '0', '0', '0', NULL, '2026-12-22 03:24:26', 'AMIODARONE 200 MG', 'AMIRON', NULL, NULL, 1);

-- --------------------------------------------------------

--
-- Table structure for table `prescription_templates`
--

CREATE TABLE `prescription_templates` (
  `template_id` int(10) UNSIGNED NOT NULL,
  `doctor_id` int(10) UNSIGNED NOT NULL,
  `template_name` varchar(150) NOT NULL,
  `template_instructions` text DEFAULT NULL,
  `is_shared` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=armscii8 COLLATE=armscii8_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `prescription_template_items`
--

CREATE TABLE `prescription_template_items` (
  `template_item_id` int(10) UNSIGNED NOT NULL,
  `template_id` int(10) UNSIGNED NOT NULL,
  `medicine_id` int(10) UNSIGNED DEFAULT NULL,
  `medicine_name_snapshot` varchar(150) NOT NULL,
  `brand_name_snapshot` varchar(150) DEFAULT NULL,
  `strength_snapshot` varchar(80) DEFAULT NULL,
  `dosage_form_snapshot` varchar(80) DEFAULT NULL,
  `quantity` int(10) UNSIGNED NOT NULL,
  `breakfast_dose` varchar(50) DEFAULT NULL,
  `lunch_dose` varchar(50) DEFAULT NULL,
  `dinner_dose` varchar(50) DEFAULT NULL,
  `item_instructions` text DEFAULT NULL,
  `display_order` smallint(5) UNSIGNED NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=armscii8 COLLATE=armscii8_general_ci;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `doctors`
--
ALTER TABLE `doctors`
  ADD PRIMARY KEY (`doctor_id`),
  ADD UNIQUE KEY `uq_doctors_license_number` (`license_number`),
  ADD KEY `idx_doctors_province_code` (`province_code`),
  ADD KEY `idx_doctors_city_code` (`city_code`),
  ADD KEY `idx_doctors_barangay_code` (`barangay_code`);

--
-- Indexes for table `doctor_clinics`
--
ALTER TABLE `doctor_clinics`
  ADD PRIMARY KEY (`clinic_id`),
  ADD KEY `idx_doctor_clinics_doctor` (`doctor_id`);

--
-- Indexes for table `doctor_clinic_schedules`
--
ALTER TABLE `doctor_clinic_schedules`
  ADD PRIMARY KEY (`schedule_id`),
  ADD UNIQUE KEY `uq_clinic_schedule_day` (`clinic_id`,`day_of_week`);

--
-- Indexes for table `medicines`
--
ALTER TABLE `medicines`
  ADD PRIMARY KEY (`medicine_id`),
  ADD KEY `idx_medicines_name` (`medicine_name`),
  ADD KEY `idx_medicines_active_name` (`is_active`,`medicine_name`);

--
-- Indexes for table `patients`
--
ALTER TABLE `patients`
  ADD PRIMARY KEY (`patient_id`),
  ADD KEY `idx_patients_name` (`patient_name`),
  ADD KEY `idx_patients_province_code` (`province_code`),
  ADD KEY `idx_patients_city_code` (`city_code`),
  ADD KEY `idx_patients_barangay_code` (`barangay_code`),
  ADD KEY `idx_patients_surname` (`surname`),
  ADD KEY `idx_patients_first_name` (`first_name`),
  ADD KEY `idx_patients_search_name` (`patient_name`);

--
-- Indexes for table `prescriptions`
--
ALTER TABLE `prescriptions`
  ADD PRIMARY KEY (`prescription_id`),
  ADD UNIQUE KEY `uq_prescriptions_reference_number` (`reference_number`),
  ADD KEY `idx_prescriptions_doctor` (`doctor_id`),
  ADD KEY `idx_prescriptions_patient_date` (`patient_id`,`prescription_date`);

--
-- Indexes for table `prescription_documents`
--
ALTER TABLE `prescription_documents`
  ADD PRIMARY KEY (`document_id`),
  ADD UNIQUE KEY `uq_prescription_document_version` (`prescription_id`,`version_number`);

--
-- Indexes for table `prescription_items`
--
ALTER TABLE `prescription_items`
  ADD PRIMARY KEY (`prescription_item_id`),
  ADD KEY `idx_prescription_items_prescription` (`prescription_id`),
  ADD KEY `idx_prescription_items_medicine` (`medicine_id`),
  ADD KEY `idx_prescription_items_prescription_order` (`prescription_id`,`display_order`);

--
-- Indexes for table `prescription_templates`
--
ALTER TABLE `prescription_templates`
  ADD PRIMARY KEY (`template_id`),
  ADD KEY `idx_prescription_templates_doctor` (`doctor_id`),
  ADD KEY `idx_prescription_templates_shared` (`is_shared`,`template_name`);

--
-- Indexes for table `prescription_template_items`
--
ALTER TABLE `prescription_template_items`
  ADD PRIMARY KEY (`template_item_id`),
  ADD KEY `idx_template_items_template_order` (`template_id`,`display_order`),
  ADD KEY `idx_template_items_medicine` (`medicine_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `doctors`
--
ALTER TABLE `doctors`
  MODIFY `doctor_id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `doctor_clinics`
--
ALTER TABLE `doctor_clinics`
  MODIFY `clinic_id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `doctor_clinic_schedules`
--
ALTER TABLE `doctor_clinic_schedules`
  MODIFY `schedule_id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `medicines`
--
ALTER TABLE `medicines`
  MODIFY `medicine_id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=1020;

--
-- AUTO_INCREMENT for table `patients`
--
ALTER TABLE `patients`
  MODIFY `patient_id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=20;

--
-- AUTO_INCREMENT for table `prescriptions`
--
ALTER TABLE `prescriptions`
  MODIFY `prescription_id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=26;

--
-- AUTO_INCREMENT for table `prescription_documents`
--
ALTER TABLE `prescription_documents`
  MODIFY `document_id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `prescription_items`
--
ALTER TABLE `prescription_items`
  MODIFY `prescription_item_id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=53;

--
-- AUTO_INCREMENT for table `prescription_templates`
--
ALTER TABLE `prescription_templates`
  MODIFY `template_id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `prescription_template_items`
--
ALTER TABLE `prescription_template_items`
  MODIFY `template_item_id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `doctor_clinics`
--
ALTER TABLE `doctor_clinics`
  ADD CONSTRAINT `fk_doctor_clinics_doctor` FOREIGN KEY (`doctor_id`) REFERENCES `doctors` (`doctor_id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `doctor_clinic_schedules`
--
ALTER TABLE `doctor_clinic_schedules`
  ADD CONSTRAINT `fk_doctor_clinic_schedules_clinic` FOREIGN KEY (`clinic_id`) REFERENCES `doctor_clinics` (`clinic_id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `prescriptions`
--
ALTER TABLE `prescriptions`
  ADD CONSTRAINT `fk_prescriptions_doctor` FOREIGN KEY (`doctor_id`) REFERENCES `doctors` (`doctor_id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_prescriptions_patient` FOREIGN KEY (`patient_id`) REFERENCES `patients` (`patient_id`) ON UPDATE CASCADE;

--
-- Constraints for table `prescription_documents`
--
ALTER TABLE `prescription_documents`
  ADD CONSTRAINT `fk_prescription_documents_prescription` FOREIGN KEY (`prescription_id`) REFERENCES `prescriptions` (`prescription_id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `prescription_items`
--
ALTER TABLE `prescription_items`
  ADD CONSTRAINT `fk_prescription_items_medicine` FOREIGN KEY (`medicine_id`) REFERENCES `medicines` (`medicine_id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_prescription_items_prescription` FOREIGN KEY (`prescription_id`) REFERENCES `prescriptions` (`prescription_id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `prescription_templates`
--
ALTER TABLE `prescription_templates`
  ADD CONSTRAINT `fk_prescription_templates_doctor` FOREIGN KEY (`doctor_id`) REFERENCES `doctors` (`doctor_id`) ON UPDATE CASCADE;

--
-- Constraints for table `prescription_template_items`
--
ALTER TABLE `prescription_template_items`
  ADD CONSTRAINT `fk_template_items_medicine` FOREIGN KEY (`medicine_id`) REFERENCES `medicines` (`medicine_id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_template_items_template` FOREIGN KEY (`template_id`) REFERENCES `prescription_templates` (`template_id`) ON DELETE CASCADE ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
