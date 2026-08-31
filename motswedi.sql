-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: localhost
-- Generation Time: Aug 06, 2026 at 09:57 PM
-- Server version: 10.4.28-MariaDB
-- PHP Version: 8.2.4

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `motswedi`
--

-- --------------------------------------------------------

--
-- Table structure for table `accounting_period`
--

CREATE TABLE `accounting_period` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `period_code` varchar(7) NOT NULL,
  `start_date` date NOT NULL,
  `end_date` date NOT NULL,
  `status` enum('open','closed') NOT NULL DEFAULT 'open',
  `closed_by` bigint(20) UNSIGNED DEFAULT NULL,
  `closed_at` datetime DEFAULT NULL,
  `reopened_by` bigint(20) UNSIGNED DEFAULT NULL,
  `reopened_at` datetime DEFAULT NULL,
  `reopen_reason` varchar(500) DEFAULT NULL,
  `notes` varchar(500) DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `announcement`
--

CREATE TABLE `announcement` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(200) NOT NULL,
  `body` text NOT NULL,
  `category` varchar(60) DEFAULT NULL,
  `publish_from` datetime DEFAULT NULL,
  `publish_to` datetime DEFAULT NULL,
  `is_published` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `created_by` bigint(20) UNSIGNED DEFAULT NULL,
  `updated_by` bigint(20) UNSIGNED DEFAULT NULL,
  `deleted_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `announcement`
--

INSERT INTO `announcement` (`id`, `title`, `body`, `category`, `publish_from`, `publish_to`, `is_published`, `created_at`, `updated_at`, `created_by`, `updated_by`, `deleted_at`) VALUES
(1, 'Goledzwa loan season opens October 2026', 'The seasonal Goledzwa loan (up to P15,000) will be available from October 2026 through to March 2027. Members must have an active Ordinary Savings account to qualify.', 'Loans', '2026-06-01 00:00:00', NULL, 1, '2026-08-02 18:07:33', '2026-08-02 18:07:33', NULL, NULL, NULL),
(2, 'Updated Products & Rates Booklet now available', 'The latest Products & Rates Booklet has been published. Visit our Forms page to download a copy, or collect one from the Society office.', 'Notice', '2026-05-01 00:00:00', NULL, 1, '2026-08-02 18:07:33', '2026-08-02 18:07:33', NULL, NULL, NULL),
(3, 'AGM 2026 — save the date', 'The Annual General Meeting for 2026 will be announced shortly. All members are encouraged to attend. Contact the Society for details.', 'Events', '2026-04-01 00:00:00', NULL, 1, '2026-08-02 18:07:33', '2026-08-02 18:07:33', NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `api_token`
--

CREATE TABLE `api_token` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `staff_user_id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(120) NOT NULL,
  `token_hash` char(64) NOT NULL,
  `token_prefix` varchar(12) NOT NULL,
  `last_used_at` datetime DEFAULT NULL,
  `expires_at` datetime DEFAULT NULL,
  `revoked_at` datetime DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `created_by` bigint(20) UNSIGNED DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `audience`
--

CREATE TABLE `audience` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `code` varchar(40) NOT NULL,
  `name` varchar(120) NOT NULL,
  `description` varchar(500) DEFAULT NULL,
  `display_order` int(10) UNSIGNED NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `audience`
--

INSERT INTO `audience` (`id`, `code`, `name`, `description`, `display_order`) VALUES
(1, 'individual', 'Individuals', 'For members saving or borrowing in their own name.', 1),
(2, 'business', 'Businesses', 'For registered businesses, co-operatives and societies.', 2);

-- --------------------------------------------------------

--
-- Table structure for table `audit_log`
--

CREATE TABLE `audit_log` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `actor_type` enum('staff','member','system','guest') NOT NULL DEFAULT 'system',
  `actor_id` bigint(20) UNSIGNED DEFAULT NULL,
  `actor_name` varchar(160) DEFAULT NULL,
  `action` enum('create','read','update','delete','login','logout','approve','reject','post','reverse','export','other') NOT NULL,
  `entity_type` varchar(60) DEFAULT NULL,
  `entity_id` bigint(20) UNSIGNED DEFAULT NULL,
  `description` varchar(255) DEFAULT NULL,
  `old_values` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`old_values`)),
  `new_values` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`new_values`)),
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` varchar(255) DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `audit_log`
--

INSERT INTO `audit_log` (`id`, `actor_type`, `actor_id`, `actor_name`, `action`, `entity_type`, `entity_id`, `description`, `old_values`, `new_values`, `ip_address`, `user_agent`, `created_at`) VALUES
(1, 'staff', 1, 'System Administrator', 'create', 'journal_entry', NULL, 'Direct INSERT on journal_entry', NULL, '{\"sql\":\"INSERT INTO journal_entry (entry_no, entry_date, description, source_type, source_id, status, created_by) VALUES (?, ?, ?, ?, ?, ?, ?)\",\"params\":[\"JE00000001\",\"2026-07-26\",\"Opening balance — Operating Account\",\"bank_account\",1,\"posted\",1]}', NULL, NULL, '2026-08-02 18:07:33'),
(2, 'staff', 1, 'System Administrator', 'create', 'journal_line', NULL, 'Direct INSERT on journal_line', NULL, '{\"sql\":\"INSERT INTO journal_line (journal_entry_id, account_id, debit, credit, description) VALUES (?,?,?,?,?)\",\"params\":[1,6,1000000,0,\"Balance on hand at 2026-07-26\"]}', NULL, NULL, '2026-08-02 18:07:33'),
(3, 'staff', 1, 'System Administrator', 'create', 'journal_line', NULL, 'Direct INSERT on journal_line', NULL, '{\"sql\":\"INSERT INTO journal_line (journal_entry_id, account_id, debit, credit, description) VALUES (?,?,?,?,?)\",\"params\":[1,30,0,1000000,\"Opening balance, Operating Account\"]}', NULL, NULL, '2026-08-02 18:07:33'),
(4, 'staff', 1, 'System Administrator', 'update', 'staff_user', NULL, 'Direct UPDATE on staff_user', NULL, '{\"sql\":\"UPDATE staff_user SET must_change_password=0 WHERE employee_no=?\",\"params\":\"[redacted]\"}', NULL, NULL, '2026-08-02 18:07:33'),
(5, 'guest', NULL, 'Probe Tester', 'create', 'enquiry', 1, NULL, NULL, '{\"name\":\"Probe Tester\",\"email\":\"probe@example.com\",\"phone\":null,\"member_no\":null,\"subject\":\"Test\",\"message\":\"Checking the split contact page.\",\"ip_address\":\"::1\",\"ref_no\":\"ENQ000001\",\"source\":\"website\",\"status\":\"new\",\"created_at\":\"2026-08-02 18:57:15\",\"updated_at\":\"2026-08-02 18:57:15\"}', '::1', 'curl/8.7.1', '2026-08-02 18:57:15'),
(6, 'guest', NULL, 'Probe Tester', 'create', 'notification', NULL, 'Direct INSERT on notification', NULL, '{\"sql\":\"INSERT INTO notification (channel, recipient_type, recipient_id, recipient_addr, subject, body, related_type, related_id) VALUES (?,?,?,?,?,?,?,?)\",\"params\":[\"system\",\"staff\",null,null,\"New website enquiry: Test\",\"Probe Tester <probe@example.com> — Checking the split contact page.\",\"enquiry\",null]}', '::1', 'curl/8.7.1', '2026-08-02 18:57:15'),
(7, 'guest', NULL, 'Probe Redesign', 'create', 'enquiry', 2, NULL, NULL, '{\"name\":\"Probe Redesign\",\"email\":\"probe.redesign@example.com\",\"phone\":null,\"member_no\":null,\"subject\":\"Loan enquiry\",\"message\":\"Post-redesign probe\",\"ip_address\":\"::1\",\"ref_no\":\"ENQ000002\",\"source\":\"website\",\"status\":\"new\",\"created_at\":\"2026-08-02 19:16:28\",\"updated_at\":\"2026-08-02 19:16:28\"}', '::1', 'curl/8.7.1', '2026-08-02 19:16:28'),
(8, 'guest', NULL, 'Probe Redesign', 'create', 'notification', NULL, 'Direct INSERT on notification', NULL, '{\"sql\":\"INSERT INTO notification (channel, recipient_type, recipient_id, recipient_addr, subject, body, related_type, related_id) VALUES (?,?,?,?,?,?,?,?)\",\"params\":[\"system\",\"staff\",null,null,\"New website enquiry: Loan enquiry\",\"Probe Redesign <probe.redesign@example.com> — Post-redesign probe\",\"enquiry\",null]}', '::1', 'curl/8.7.1', '2026-08-02 19:16:28'),
(9, 'staff', 1, 'Test setup', 'create', 'member', 1, NULL, NULL, '{\"first_name\":\"Test\",\"last_name\":\"Member\",\"citizenship\":\"citizen\",\"national_id\":\"000000000TEST\",\"gender\":\"female\",\"date_of_birth\":\"1990-01-01\",\"status\":\"active\",\"membership_no\":\"MEM000001\",\"join_date\":\"2026-08-02\",\"created_at\":\"2026-08-02 21:56:00\",\"updated_at\":\"2026-08-02 21:56:00\",\"created_by\":1}', '127.0.0.1', NULL, '2026-08-02 21:56:00'),
(10, 'staff', 1, 'Test setup', 'create', 'member_portal_account', NULL, 'Direct INSERT on member_portal_account', NULL, '{\"sql\":\"INSERT INTO member_portal_account (member_id, username, password_hash, status) VALUES (?,?,?,\'active\')\",\"params\":\"[redacted]\"}', '127.0.0.1', NULL, '2026-08-02 21:56:00'),
(11, 'system', NULL, 'bootstrap', 'update', 'member_portal_account', NULL, 'Direct UPDATE on member_portal_account', NULL, '{\"sql\":\"UPDATE `member_portal_account` SET failed_attempts = 0, locked_until = NULL, last_login_at = ? WHERE id = ?\",\"params\":[\"2026-08-02 21:56:09\",1]}', NULL, NULL, '2026-08-02 21:56:09'),
(12, 'system', NULL, 'bootstrap', 'update', 'member_portal_account', NULL, 'Direct UPDATE on member_portal_account', NULL, '{\"sql\":\"UPDATE `member_portal_account` SET failed_attempts = ?, locked_until = ? WHERE id = ?\",\"params\":[1,null,1]}', NULL, NULL, '2026-08-02 21:56:09'),
(13, 'system', NULL, 'bootstrap', 'update', 'member_portal_account', NULL, 'Direct UPDATE on member_portal_account', NULL, '{\"sql\":\"UPDATE `member_portal_account` SET failed_attempts = 0, locked_until = NULL, last_login_at = ? WHERE id = ?\",\"params\":[\"2026-08-02 21:56:44\",1]}', NULL, 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Claude/1.24012.9 Chrome/148.0.7778.280 Electron/42.7.0 Safari/537.36', '2026-08-02 21:56:44'),
(14, 'system', NULL, 'bootstrap', 'update', 'member_portal_account', NULL, 'Direct UPDATE on member_portal_account', NULL, '{\"sql\":\"UPDATE `member_portal_account` SET failed_attempts = 0, locked_until = NULL, last_login_at = ? WHERE id = ?\",\"params\":[\"2026-08-02 21:59:00\",1]}', NULL, 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.6 Safari/605.1.15', '2026-08-02 21:59:00'),
(15, 'system', NULL, 'bootstrap', 'update', 'member_portal_account', NULL, 'Direct UPDATE on member_portal_account', NULL, '{\"sql\":\"UPDATE `member_portal_account` SET failed_attempts = 0, locked_until = NULL, last_login_at = ? WHERE id = ?\",\"params\":[\"2026-08-02 22:05:54\",1]}', NULL, 'curl/8.7.1', '2026-08-02 22:05:54'),
(16, 'system', NULL, 'bootstrap', 'update', 'member_portal_account', NULL, 'Direct UPDATE on member_portal_account', NULL, '{\"sql\":\"UPDATE `member_portal_account` SET failed_attempts = 0, locked_until = NULL, last_login_at = ? WHERE id = ?\",\"params\":[\"2026-08-02 22:12:00\",1]}', NULL, 'curl/8.7.1', '2026-08-02 22:12:00'),
(17, 'system', NULL, 'bootstrap', 'update', 'member_portal_account', NULL, 'Direct UPDATE on member_portal_account', NULL, '{\"sql\":\"UPDATE `member_portal_account` SET failed_attempts = 0, locked_until = NULL, last_login_at = ? WHERE id = ?\",\"params\":[\"2026-08-02 23:07:29\",1]}', NULL, 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.6 Safari/605.1.15', '2026-08-02 23:07:29'),
(18, 'system', NULL, 'bootstrap', 'update', 'member_portal_account', NULL, 'Direct UPDATE on member_portal_account', NULL, '{\"sql\":\"UPDATE `member_portal_account` SET failed_attempts = 0, locked_until = NULL, last_login_at = ? WHERE id = ?\",\"params\":[\"2026-08-03 00:04:37\",1]}', NULL, 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.6 Safari/605.1.15', '2026-08-03 00:04:37'),
(19, 'member', 1, 'Test Member', 'create', 'product_application', 1, NULL, NULL, '{\"reference\":\"PA000001\",\"member_id\":1,\"product_id\":1,\"status\":\"submitted\",\"submitted_at\":\"2026-08-03 00:27:41\",\"created_at\":\"2026-08-03 00:27:41\",\"updated_at\":\"2026-08-03 00:27:41\"}', '127.0.0.1', NULL, '2026-08-03 00:27:41'),
(20, 'member', 1, 'Test Member', 'create', 'product_application_answer', NULL, 'Direct INSERT on product_application_answer', NULL, '{\"sql\":\"INSERT INTO product_application_answer (application_id, field_key, value) VALUES (?,?,?)\",\"params\":[1,\"monthly_contribution\",\"1500.00\"]}', '127.0.0.1', NULL, '2026-08-03 00:27:41'),
(21, 'member', 1, 'Test Member', 'create', 'product_application_answer', NULL, 'Direct INSERT on product_application_answer', NULL, '{\"sql\":\"INSERT INTO product_application_answer (application_id, field_key, value) VALUES (?,?,?)\",\"params\":[1,\"funding_source\",\"salary_deduction\"]}', '127.0.0.1', NULL, '2026-08-03 00:27:41'),
(22, 'member', 1, 'Test Member', 'create', 'product_application_answer', NULL, 'Direct INSERT on product_application_answer', NULL, '{\"sql\":\"INSERT INTO product_application_answer (application_id, field_key, value) VALUES (?,?,?)\",\"params\":[1,\"purpose\",\"School fees\"]}', '127.0.0.1', NULL, '2026-08-03 00:27:41'),
(23, 'member', 1, 'Test Member', 'create', 'product_application', 1, 'Product application submitted: PA000001', NULL, NULL, '127.0.0.1', NULL, '2026-08-03 00:27:41'),
(24, 'member', 1, 'Test Member', 'create', 'notification', NULL, 'Direct INSERT on notification', NULL, '{\"sql\":\"INSERT INTO notification (channel, recipient_type, recipient_id, recipient_addr, subject, body, related_type, related_id) VALUES (?,?,?,?,?,?,?,?)\",\"params\":[\"system\",\"staff\",null,null,\"New product application: PA000001\",\"Test Member applied for Ordinary Savings.\",\"product_application\",1]}', '127.0.0.1', NULL, '2026-08-03 00:27:41'),
(25, 'member', 1, 'Test Member', 'create', 'product_application', 2, NULL, NULL, '{\"reference\":\"PA000002\",\"member_id\":1,\"product_id\":6,\"status\":\"submitted\",\"submitted_at\":\"2026-08-03 00:27:41\",\"created_at\":\"2026-08-03 00:27:41\",\"updated_at\":\"2026-08-03 00:27:41\"}', '127.0.0.1', NULL, '2026-08-03 00:27:41'),
(26, 'member', 1, 'Test Member', 'create', 'product_application_answer', NULL, 'Direct INSERT on product_application_answer', NULL, '{\"sql\":\"INSERT INTO product_application_answer (application_id, field_key, value) VALUES (?,?,?)\",\"params\":[2,\"amount_requested\",\"50000.00\"]}', '127.0.0.1', NULL, '2026-08-03 00:27:41'),
(27, 'member', 1, 'Test Member', 'create', 'product_application_answer', NULL, 'Direct INSERT on product_application_answer', NULL, '{\"sql\":\"INSERT INTO product_application_answer (application_id, field_key, value) VALUES (?,?,?)\",\"params\":[2,\"term_months\",\"24\"]}', '127.0.0.1', NULL, '2026-08-03 00:27:41'),
(28, 'member', 1, 'Test Member', 'create', 'product_application_answer', NULL, 'Direct INSERT on product_application_answer', NULL, '{\"sql\":\"INSERT INTO product_application_answer (application_id, field_key, value) VALUES (?,?,?)\",\"params\":[2,\"purpose\",\"Home improvement\"]}', '127.0.0.1', NULL, '2026-08-03 00:27:41'),
(29, 'member', 1, 'Test Member', 'create', 'product_application_answer', NULL, 'Direct INSERT on product_application_answer', NULL, '{\"sql\":\"INSERT INTO product_application_answer (application_id, field_key, value) VALUES (?,?,?)\",\"params\":[2,\"monthly_income\",\"12000.00\"]}', '127.0.0.1', NULL, '2026-08-03 00:27:41'),
(30, 'member', 1, 'Test Member', 'create', 'product_application_answer', NULL, 'Direct INSERT on product_application_answer', NULL, '{\"sql\":\"INSERT INTO product_application_answer (application_id, field_key, value) VALUES (?,?,?)\",\"params\":[2,\"other_deductions\",\"800.00\"]}', '127.0.0.1', NULL, '2026-08-03 00:27:41'),
(31, 'member', 1, 'Test Member', 'create', 'product_application', 2, 'Product application submitted: PA000002', NULL, NULL, '127.0.0.1', NULL, '2026-08-03 00:27:41'),
(32, 'member', 1, 'Test Member', 'create', 'notification', NULL, 'Direct INSERT on notification', NULL, '{\"sql\":\"INSERT INTO notification (channel, recipient_type, recipient_id, recipient_addr, subject, body, related_type, related_id) VALUES (?,?,?,?,?,?,?,?)\",\"params\":[\"system\",\"staff\",null,null,\"New product application: PA000002\",\"Test Member applied for Makgonatsotlhe (Ordinary).\",\"product_application\",2]}', '127.0.0.1', NULL, '2026-08-03 00:27:41'),
(33, 'member', 1, 'Test Member', 'create', 'product_application', 3, NULL, NULL, '{\"reference\":\"PA000003\",\"member_id\":1,\"product_id\":12,\"status\":\"submitted\",\"submitted_at\":\"2026-08-03 00:27:41\",\"created_at\":\"2026-08-03 00:27:41\",\"updated_at\":\"2026-08-03 00:27:41\"}', '127.0.0.1', NULL, '2026-08-03 00:27:41'),
(34, 'member', 1, 'Test Member', 'create', 'product_application_answer', NULL, 'Direct INSERT on product_application_answer', NULL, '{\"sql\":\"INSERT INTO product_application_answer (application_id, field_key, value) VALUES (?,?,?)\",\"params\":[3,\"dependants\",\"3\"]}', '127.0.0.1', NULL, '2026-08-03 00:27:41'),
(35, 'member', 1, 'Test Member', 'create', 'product_application_answer', NULL, 'Direct INSERT on product_application_answer', NULL, '{\"sql\":\"INSERT INTO product_application_answer (application_id, field_key, value) VALUES (?,?,?)\",\"params\":[3,\"cover_for\",\"member_family\"]}', '127.0.0.1', NULL, '2026-08-03 00:27:41'),
(36, 'member', 1, 'Test Member', 'create', 'product_application_answer', NULL, 'Direct INSERT on product_application_answer', NULL, '{\"sql\":\"INSERT INTO product_application_answer (application_id, field_key, value) VALUES (?,?,?)\",\"params\":[3,\"health_declaration\",\"1\"]}', '127.0.0.1', NULL, '2026-08-03 00:27:41'),
(37, 'member', 1, 'Test Member', 'create', 'product_application', 3, 'Product application submitted: PA000003', NULL, NULL, '127.0.0.1', NULL, '2026-08-03 00:27:41'),
(38, 'member', 1, 'Test Member', 'create', 'notification', NULL, 'Direct INSERT on notification', NULL, '{\"sql\":\"INSERT INTO notification (channel, recipient_type, recipient_id, recipient_addr, subject, body, related_type, related_id) VALUES (?,?,?,?,?,?,?,?)\",\"params\":[\"system\",\"staff\",null,null,\"New product application: PA000003\",\"Test Member applied for Group Funeral Cover — Option 1.\",\"product_application\",3]}', '127.0.0.1', NULL, '2026-08-03 00:27:41'),
(39, 'staff', 1, 'Test Officer', 'update', 'product_application', 1, NULL, '{\"id\":1,\"reference\":\"PA000001\",\"member_id\":1,\"product_id\":1,\"status\":\"submitted\",\"submitted_at\":\"2026-08-03 00:27:41\",\"decided_at\":null,\"decided_by\":null,\"decision_notes\":null,\"rejection_reason\":null,\"fulfilled_type\":null,\"fulfilled_id\":null,\"fulfilled_ref\":null,\"fulfilled_at\":null,\"created_at\":\"2026-08-03 00:27:41\",\"updated_at\":\"2026-08-03 00:27:41\",\"created_by\":null,\"updated_by\":null,\"deleted_at\":null}', '{\"status\":\"approved\",\"decided_at\":\"2026-08-03 00:27:59\",\"decided_by\":1,\"decision_notes\":\"Verified against payslip.\",\"updated_at\":\"2026-08-03 00:27:59\",\"updated_by\":1}', '127.0.0.1', NULL, '2026-08-03 00:27:59'),
(40, 'staff', 1, 'Test Officer', 'create', 'savings_account', 1, NULL, NULL, '{\"member_id\":1,\"product_id\":1,\"status\":\"pending_verification\",\"account_no\":\"SAV00000001\",\"opened_date\":\"2026-08-03\",\"created_at\":\"2026-08-03 00:27:59\",\"updated_at\":\"2026-08-03 00:27:59\",\"created_by\":1}', '127.0.0.1', NULL, '2026-08-03 00:27:59'),
(41, 'staff', 1, 'Test Officer', 'update', 'product_application', 1, NULL, '{\"id\":1,\"reference\":\"PA000001\",\"member_id\":1,\"product_id\":1,\"status\":\"approved\",\"submitted_at\":\"2026-08-03 00:27:41\",\"decided_at\":\"2026-08-03 00:27:59\",\"decided_by\":1,\"decision_notes\":\"Verified against payslip.\",\"rejection_reason\":null,\"fulfilled_type\":null,\"fulfilled_id\":null,\"fulfilled_ref\":null,\"fulfilled_at\":null,\"created_at\":\"2026-08-03 00:27:41\",\"updated_at\":\"2026-08-03 00:27:59\",\"created_by\":null,\"updated_by\":1,\"deleted_at\":null}', '{\"status\":\"fulfilled\",\"fulfilled_type\":\"savings_account\",\"fulfilled_id\":1,\"fulfilled_ref\":\"SAV00000001\",\"fulfilled_at\":\"2026-08-03 00:27:59\",\"updated_at\":\"2026-08-03 00:27:59\",\"updated_by\":1}', '127.0.0.1', NULL, '2026-08-03 00:27:59'),
(42, 'staff', 1, 'Test Officer', 'update', 'product_application', 1, 'Application approved: PA000001 — provisioned savings_account SAV00000001', NULL, NULL, '127.0.0.1', NULL, '2026-08-03 00:27:59'),
(43, 'staff', 1, 'Test Officer', 'create', 'notification', NULL, 'Direct INSERT on notification', NULL, '{\"sql\":\"INSERT INTO notification (channel, recipient_type, recipient_id, recipient_addr, subject, body, related_type, related_id) VALUES (?,?,?,?,?,?,?,?)\",\"params\":[\"system\",\"member\",1,null,\"Your application PA000001 was approved\",\"Your Ordinary Savings account SAV00000001 has been opened and is awaiting verification.\",\"product_application\",1]}', '127.0.0.1', NULL, '2026-08-03 00:27:59'),
(44, 'staff', 1, 'Test Officer', 'update', 'product_application', 2, NULL, '{\"id\":2,\"reference\":\"PA000002\",\"member_id\":1,\"product_id\":6,\"status\":\"submitted\",\"submitted_at\":\"2026-08-03 00:27:41\",\"decided_at\":null,\"decided_by\":null,\"decision_notes\":null,\"rejection_reason\":null,\"fulfilled_type\":null,\"fulfilled_id\":null,\"fulfilled_ref\":null,\"fulfilled_at\":null,\"created_at\":\"2026-08-03 00:27:41\",\"updated_at\":\"2026-08-03 00:27:41\",\"created_by\":null,\"updated_by\":null,\"deleted_at\":null}', '{\"status\":\"approved\",\"decided_at\":\"2026-08-03 00:27:59\",\"decided_by\":1,\"decision_notes\":\"Verified against payslip.\",\"updated_at\":\"2026-08-03 00:27:59\",\"updated_by\":1}', '127.0.0.1', NULL, '2026-08-03 00:27:59'),
(45, 'staff', 1, 'Test Officer', 'create', 'loan_application', 1, NULL, NULL, '{\"application_no\":\"LAP000001\",\"member_id\":1,\"product_id\":1,\"amount_requested\":50000,\"term_months\":24,\"interest_method\":\"reducing\",\"purpose\":\"Home improvement\",\"status\":\"submitted\",\"submitted_at\":\"2026-08-03 00:27:59\",\"created_at\":\"2026-08-03 00:27:59\",\"updated_at\":\"2026-08-03 00:27:59\",\"created_by\":1}', '127.0.0.1', NULL, '2026-08-03 00:27:59'),
(46, 'staff', 1, 'Test Officer', 'update', 'product_application', 2, NULL, '{\"id\":2,\"reference\":\"PA000002\",\"member_id\":1,\"product_id\":6,\"status\":\"approved\",\"submitted_at\":\"2026-08-03 00:27:41\",\"decided_at\":\"2026-08-03 00:27:59\",\"decided_by\":1,\"decision_notes\":\"Verified against payslip.\",\"rejection_reason\":null,\"fulfilled_type\":null,\"fulfilled_id\":null,\"fulfilled_ref\":null,\"fulfilled_at\":null,\"created_at\":\"2026-08-03 00:27:41\",\"updated_at\":\"2026-08-03 00:27:59\",\"created_by\":null,\"updated_by\":1,\"deleted_at\":null}', '{\"status\":\"fulfilled\",\"fulfilled_type\":\"loan_application\",\"fulfilled_id\":1,\"fulfilled_ref\":\"LAP000001\",\"fulfilled_at\":\"2026-08-03 00:27:59\",\"updated_at\":\"2026-08-03 00:27:59\",\"updated_by\":1}', '127.0.0.1', NULL, '2026-08-03 00:27:59'),
(47, 'staff', 1, 'Test Officer', 'update', 'product_application', 2, 'Application approved: PA000002 — provisioned loan_application LAP000001', NULL, NULL, '127.0.0.1', NULL, '2026-08-03 00:27:59'),
(48, 'staff', 1, 'Test Officer', 'create', 'notification', NULL, 'Direct INSERT on notification', NULL, '{\"sql\":\"INSERT INTO notification (channel, recipient_type, recipient_id, recipient_addr, subject, body, related_type, related_id) VALUES (?,?,?,?,?,?,?,?)\",\"params\":[\"system\",\"member\",1,null,\"Your application PA000002 was approved\",\"Your request for Makgonatsotlhe (Ordinary) has been accepted as loan application LAP000001 and is now with the loans team for assessment.\",\"product_application\",2]}', '127.0.0.1', NULL, '2026-08-03 00:27:59'),
(49, 'staff', 1, 'Test Officer', 'update', 'product_application', 3, NULL, '{\"id\":3,\"reference\":\"PA000003\",\"member_id\":1,\"product_id\":12,\"status\":\"submitted\",\"submitted_at\":\"2026-08-03 00:27:41\",\"decided_at\":null,\"decided_by\":null,\"decision_notes\":null,\"rejection_reason\":null,\"fulfilled_type\":null,\"fulfilled_id\":null,\"fulfilled_ref\":null,\"fulfilled_at\":null,\"created_at\":\"2026-08-03 00:27:41\",\"updated_at\":\"2026-08-03 00:27:41\",\"created_by\":null,\"updated_by\":null,\"deleted_at\":null}', '{\"status\":\"approved\",\"decided_at\":\"2026-08-03 00:27:59\",\"decided_by\":1,\"decision_notes\":\"Verified against payslip.\",\"updated_at\":\"2026-08-03 00:27:59\",\"updated_by\":1}', '127.0.0.1', NULL, '2026-08-03 00:27:59'),
(50, 'staff', 1, 'Test Officer', 'create', 'funeral_policy', 1, NULL, NULL, '{\"member_id\":1,\"scheme_id\":1,\"cover_amount\":10000,\"premium\":20.85,\"policy_no\":\"FP000001\",\"start_date\":\"2026-08-03\",\"status\":\"active\",\"created_at\":\"2026-08-03 00:27:59\",\"updated_at\":\"2026-08-03 00:27:59\",\"created_by\":1}', '127.0.0.1', NULL, '2026-08-03 00:27:59'),
(51, 'staff', 1, 'Test Officer', 'update', 'product_application', 3, NULL, '{\"id\":3,\"reference\":\"PA000003\",\"member_id\":1,\"product_id\":12,\"status\":\"approved\",\"submitted_at\":\"2026-08-03 00:27:41\",\"decided_at\":\"2026-08-03 00:27:59\",\"decided_by\":1,\"decision_notes\":\"Verified against payslip.\",\"rejection_reason\":null,\"fulfilled_type\":null,\"fulfilled_id\":null,\"fulfilled_ref\":null,\"fulfilled_at\":null,\"created_at\":\"2026-08-03 00:27:41\",\"updated_at\":\"2026-08-03 00:27:59\",\"created_by\":null,\"updated_by\":1,\"deleted_at\":null}', '{\"status\":\"fulfilled\",\"fulfilled_type\":\"funeral_policy\",\"fulfilled_id\":1,\"fulfilled_ref\":\"FP000001\",\"fulfilled_at\":\"2026-08-03 00:27:59\",\"updated_at\":\"2026-08-03 00:27:59\",\"updated_by\":1}', '127.0.0.1', NULL, '2026-08-03 00:27:59'),
(52, 'staff', 1, 'Test Officer', 'update', 'product_application', 3, 'Application approved: PA000003 — provisioned funeral_policy FP000001', NULL, NULL, '127.0.0.1', NULL, '2026-08-03 00:27:59'),
(53, 'staff', 1, 'Test Officer', 'create', 'notification', NULL, 'Direct INSERT on notification', NULL, '{\"sql\":\"INSERT INTO notification (channel, recipient_type, recipient_id, recipient_addr, subject, body, related_type, related_id) VALUES (?,?,?,?,?,?,?,?)\",\"params\":[\"system\",\"member\",1,null,\"Your application PA000003 was approved\",\"Your Group Funeral Cover — Option 1 policy FP000001 is active at P20.85 a month (member and family). A 6-month waiting period applies from today.\",\"product_application\",3]}', '127.0.0.1', NULL, '2026-08-03 00:27:59'),
(55, 'member', 1, 'Test Member', 'create', 'ticket', 2, NULL, NULL, '{\"reference\":\"TKT000001\",\"member_id\":1,\"subject\":\"When will my loan be assessed?\",\"category\":\"loans\",\"status\":\"awaiting_staff\",\"application_id\":null,\"last_message_at\":\"2026-08-03 00:30:44\",\"created_at\":\"2026-08-03 00:30:44\",\"updated_at\":\"2026-08-03 00:30:44\"}', '127.0.0.1', NULL, '2026-08-03 00:30:44'),
(56, 'member', 1, 'Test Member', 'create', 'ticket_message', 1, NULL, NULL, '{\"ticket_id\":2,\"author_type\":\"member\",\"author_member_id\":1,\"body\":\"I applied last week under LAP000001.\"}', '127.0.0.1', NULL, '2026-08-03 00:30:44'),
(57, 'member', 1, 'Test Member', 'create', 'ticket', 2, 'Support ticket opened: TKT000001', NULL, NULL, '127.0.0.1', NULL, '2026-08-03 00:30:44'),
(58, 'member', 1, 'Test Member', 'create', 'notification', NULL, 'Direct INSERT on notification', NULL, '{\"sql\":\"INSERT INTO notification (channel, recipient_type, recipient_id, recipient_addr, subject, body, related_type, related_id) VALUES (?,?,?,?,?,?,?,?)\",\"params\":[\"system\",\"staff\",null,null,\"New support ticket: TKT000001\",\"Test Member — When will my loan be assessed?\",\"ticket\",2]}', '127.0.0.1', NULL, '2026-08-03 00:30:44'),
(59, 'staff', 1, 'Test Officer', 'create', 'ticket_message', 2, NULL, NULL, '{\"ticket_id\":2,\"author_type\":\"staff\",\"author_staff_id\":1,\"body\":\"Assessments run on Tuesdays. Yours is in this week\'s batch.\"}', '127.0.0.1', NULL, '2026-08-03 00:30:44'),
(60, 'staff', 1, 'Test Officer', 'update', 'ticket', 2, NULL, '{\"id\":2,\"reference\":\"TKT000001\",\"member_id\":1,\"subject\":\"When will my loan be assessed?\",\"category\":\"loans\",\"status\":\"awaiting_staff\",\"priority\":\"normal\",\"assigned_to\":null,\"application_id\":null,\"last_message_at\":\"2026-08-03 00:30:44\",\"closed_at\":null,\"closed_by\":null,\"created_at\":\"2026-08-03 00:30:44\",\"updated_at\":\"2026-08-03 00:30:44\",\"deleted_at\":null}', '{\"status\":\"awaiting_member\",\"last_message_at\":\"2026-08-03 00:30:44\",\"assigned_to\":1,\"updated_at\":\"2026-08-03 00:30:44\"}', '127.0.0.1', NULL, '2026-08-03 00:30:44'),
(61, 'staff', 1, 'Test Officer', 'update', 'ticket', 2, 'Staff replied on ticket TKT000001', NULL, NULL, '127.0.0.1', NULL, '2026-08-03 00:30:44'),
(62, 'staff', 1, 'Test Officer', 'create', 'notification', NULL, 'Direct INSERT on notification', NULL, '{\"sql\":\"INSERT INTO notification (channel, recipient_type, recipient_id, recipient_addr, subject, body, related_type, related_id) VALUES (?,?,?,?,?,?,?,?)\",\"params\":[\"system\",\"member\",1,null,\"Reply to your query TKT000001\",\"The Society has replied to \\\"When will my loan be assessed?\\\".\",\"ticket\",2]}', '127.0.0.1', NULL, '2026-08-03 00:30:44'),
(63, 'staff', 1, 'Test Officer', 'update', 'ticket_message', NULL, 'Direct UPDATE on ticket_message', NULL, '{\"sql\":\"UPDATE ticket_message SET read_at = ? WHERE ticket_id = ? AND author_type = ? AND read_at IS NULL\",\"params\":[\"2026-08-03 00:30:44\",2,\"staff\"]}', '127.0.0.1', NULL, '2026-08-03 00:30:44'),
(64, 'member', 1, 'Test Member', 'create', 'ticket_message', 3, NULL, NULL, '{\"ticket_id\":2,\"author_type\":\"member\",\"author_member_id\":1,\"body\":\"Thank you.\"}', '127.0.0.1', NULL, '2026-08-03 00:30:44'),
(65, 'member', 1, 'Test Member', 'update', 'ticket', 2, NULL, '{\"id\":2,\"reference\":\"TKT000001\",\"member_id\":1,\"subject\":\"When will my loan be assessed?\",\"category\":\"loans\",\"status\":\"awaiting_member\",\"priority\":\"normal\",\"assigned_to\":1,\"application_id\":null,\"last_message_at\":\"2026-08-03 00:30:44\",\"closed_at\":null,\"closed_by\":null,\"created_at\":\"2026-08-03 00:30:44\",\"updated_at\":\"2026-08-03 00:30:44\",\"deleted_at\":null}', '{\"status\":\"awaiting_staff\",\"last_message_at\":\"2026-08-03 00:30:44\",\"updated_at\":\"2026-08-03 00:30:44\"}', '127.0.0.1', NULL, '2026-08-03 00:30:44'),
(66, 'member', 1, 'Test Member', 'update', 'ticket', 2, 'Member replied on ticket TKT000001', NULL, NULL, '127.0.0.1', NULL, '2026-08-03 00:30:44'),
(67, 'member', 1, 'Test Member', 'create', 'notification', NULL, 'Direct INSERT on notification', NULL, '{\"sql\":\"INSERT INTO notification (channel, recipient_type, recipient_id, recipient_addr, subject, body, related_type, related_id) VALUES (?,?,?,?,?,?,?,?)\",\"params\":[\"system\",\"staff\",null,null,\"Member replied: TKT000001\",\"Test Member replied on \\\"When will my loan be assessed?\\\".\",\"ticket\",2]}', '127.0.0.1', NULL, '2026-08-03 00:30:44'),
(68, 'staff', 1, 'Test Officer', 'update', 'ticket', 2, NULL, '{\"id\":2,\"reference\":\"TKT000001\",\"member_id\":1,\"subject\":\"When will my loan be assessed?\",\"category\":\"loans\",\"status\":\"awaiting_staff\",\"priority\":\"normal\",\"assigned_to\":1,\"application_id\":null,\"last_message_at\":\"2026-08-03 00:30:44\",\"closed_at\":null,\"closed_by\":null,\"created_at\":\"2026-08-03 00:30:44\",\"updated_at\":\"2026-08-03 00:30:44\",\"deleted_at\":null}', '{\"status\":\"closed\",\"closed_at\":\"2026-08-03 00:30:44\",\"closed_by\":1,\"updated_at\":\"2026-08-03 00:30:44\"}', '127.0.0.1', NULL, '2026-08-03 00:30:44'),
(69, 'staff', 1, 'Test Officer', 'update', 'ticket', 2, 'Ticket closed: TKT000001', NULL, NULL, '127.0.0.1', NULL, '2026-08-03 00:30:44'),
(70, 'staff', 1, 'Test Officer', 'create', 'notification', NULL, 'Direct INSERT on notification', NULL, '{\"sql\":\"INSERT INTO notification (channel, recipient_type, recipient_id, recipient_addr, subject, body, related_type, related_id) VALUES (?,?,?,?,?,?,?,?)\",\"params\":[\"system\",\"member\",1,null,\"Your query TKT000001 has been closed\",\"If you need anything further, please open a new query.\",\"ticket\",2]}', '127.0.0.1', NULL, '2026-08-03 00:30:44'),
(71, 'staff', 1, 'Test Officer', 'update', 'ticket', 2, NULL, '{\"id\":2,\"reference\":\"TKT000001\",\"member_id\":1,\"subject\":\"When will my loan be assessed?\",\"category\":\"loans\",\"status\":\"closed\",\"priority\":\"normal\",\"assigned_to\":1,\"application_id\":null,\"last_message_at\":\"2026-08-03 00:30:44\",\"closed_at\":\"2026-08-03 00:30:44\",\"closed_by\":1,\"created_at\":\"2026-08-03 00:30:44\",\"updated_at\":\"2026-08-03 00:30:44\",\"deleted_at\":null}', '{\"status\":\"awaiting_staff\",\"closed_at\":null,\"closed_by\":null,\"updated_at\":\"2026-08-03 00:30:44\"}', '127.0.0.1', NULL, '2026-08-03 00:30:44'),
(72, 'staff', 1, 'Test Officer', 'update', 'ticket', 2, 'Ticket reopened: TKT000001', NULL, NULL, '127.0.0.1', NULL, '2026-08-03 00:30:44'),
(73, 'system', NULL, 'bootstrap', 'update', 'member_portal_account', NULL, 'Direct UPDATE on member_portal_account', NULL, '{\"sql\":\"UPDATE `member_portal_account` SET failed_attempts = 0, locked_until = NULL, last_login_at = ? WHERE id = ?\",\"params\":[\"2026-08-03 00:35:41\",1]}', NULL, 'curl/8.7.1', '2026-08-03 00:35:41'),
(74, 'member', 1, 'Test Member', 'create', 'product_application', 4, NULL, NULL, '{\"reference\":\"PA000004\",\"member_id\":1,\"product_id\":2,\"status\":\"submitted\",\"submitted_at\":\"2026-08-03 00:35:55\",\"created_at\":\"2026-08-03 00:35:55\",\"updated_at\":\"2026-08-03 00:35:55\"}', '::1', 'curl/8.7.1', '2026-08-03 00:35:55'),
(75, 'member', 1, 'Test Member', 'create', 'product_application_answer', NULL, 'Direct INSERT on product_application_answer', NULL, '{\"sql\":\"INSERT INTO product_application_answer (application_id, field_key, value) VALUES (?,?,?)\",\"params\":[4,\"monthly_contribution\",\"750.00\"]}', '::1', 'curl/8.7.1', '2026-08-03 00:35:55'),
(76, 'member', 1, 'Test Member', 'create', 'product_application_answer', NULL, 'Direct INSERT on product_application_answer', NULL, '{\"sql\":\"INSERT INTO product_application_answer (application_id, field_key, value) VALUES (?,?,?)\",\"params\":[4,\"funding_source\",\"debit_order\"]}', '::1', 'curl/8.7.1', '2026-08-03 00:35:55'),
(77, 'member', 1, 'Test Member', 'create', 'product_application_answer', NULL, 'Direct INSERT on product_application_answer', NULL, '{\"sql\":\"INSERT INTO product_application_answer (application_id, field_key, value) VALUES (?,?,?)\",\"params\":[4,\"purpose\",\"Saving for a car\"]}', '::1', 'curl/8.7.1', '2026-08-03 00:35:55'),
(78, 'member', 1, 'Test Member', 'create', 'product_application', 4, 'Product application submitted: PA000004', NULL, NULL, '::1', 'curl/8.7.1', '2026-08-03 00:35:55'),
(79, 'member', 1, 'Test Member', 'create', 'notification', NULL, 'Direct INSERT on notification', NULL, '{\"sql\":\"INSERT INTO notification (channel, recipient_type, recipient_id, recipient_addr, subject, body, related_type, related_id) VALUES (?,?,?,?,?,?,?,?)\",\"params\":[\"system\",\"staff\",null,null,\"New product application: PA000004\",\"Test Member applied for Save As You Earn (SAYE).\",\"product_application\",4]}', '::1', 'curl/8.7.1', '2026-08-03 00:35:55'),
(80, 'member', 1, 'Test Member', 'create', 'ticket', 3, NULL, NULL, '{\"reference\":\"TKT000002\",\"member_id\":1,\"subject\":\"Can I change my monthly contribution?\",\"category\":\"savings\",\"status\":\"awaiting_staff\",\"application_id\":null,\"last_message_at\":\"2026-08-03 00:36:16\",\"created_at\":\"2026-08-03 00:36:16\",\"updated_at\":\"2026-08-03 00:36:16\"}', '::1', 'curl/8.7.1', '2026-08-03 00:36:16'),
(81, 'member', 1, 'Test Member', 'create', 'ticket_message', 4, NULL, NULL, '{\"ticket_id\":3,\"author_type\":\"member\",\"author_member_id\":1,\"body\":\"I would like to increase it from P750 to P1,000 from next month.\"}', '::1', 'curl/8.7.1', '2026-08-03 00:36:16'),
(82, 'member', 1, 'Test Member', 'create', 'ticket', 3, 'Support ticket opened: TKT000002', NULL, NULL, '::1', 'curl/8.7.1', '2026-08-03 00:36:16'),
(83, 'member', 1, 'Test Member', 'create', 'notification', NULL, 'Direct INSERT on notification', NULL, '{\"sql\":\"INSERT INTO notification (channel, recipient_type, recipient_id, recipient_addr, subject, body, related_type, related_id) VALUES (?,?,?,?,?,?,?,?)\",\"params\":[\"system\",\"staff\",null,null,\"New support ticket: TKT000002\",\"Test Member — Can I change my monthly contribution?\",\"ticket\",3]}', '::1', 'curl/8.7.1', '2026-08-03 00:36:16'),
(84, 'staff', 1, 'Officer', 'create', 'ticket_message', 5, NULL, NULL, '{\"ticket_id\":3,\"author_type\":\"staff\",\"author_staff_id\":1,\"body\":\"Yes — we will action it from the 1st. No form needed.\"}', '127.0.0.1', NULL, '2026-08-03 00:36:16'),
(85, 'staff', 1, 'Officer', 'update', 'ticket', 3, NULL, '{\"id\":3,\"reference\":\"TKT000002\",\"member_id\":1,\"subject\":\"Can I change my monthly contribution?\",\"category\":\"savings\",\"status\":\"awaiting_staff\",\"priority\":\"normal\",\"assigned_to\":null,\"application_id\":null,\"last_message_at\":\"2026-08-03 00:36:16\",\"closed_at\":null,\"closed_by\":null,\"created_at\":\"2026-08-03 00:36:16\",\"updated_at\":\"2026-08-03 00:36:16\",\"deleted_at\":null}', '{\"status\":\"awaiting_member\",\"last_message_at\":\"2026-08-03 00:36:16\",\"assigned_to\":1,\"updated_at\":\"2026-08-03 00:36:16\"}', '127.0.0.1', NULL, '2026-08-03 00:36:16'),
(86, 'staff', 1, 'Officer', 'update', 'ticket', 3, 'Staff replied on ticket TKT000002', NULL, NULL, '127.0.0.1', NULL, '2026-08-03 00:36:16'),
(87, 'staff', 1, 'Officer', 'create', 'notification', NULL, 'Direct INSERT on notification', NULL, '{\"sql\":\"INSERT INTO notification (channel, recipient_type, recipient_id, recipient_addr, subject, body, related_type, related_id) VALUES (?,?,?,?,?,?,?,?)\",\"params\":[\"system\",\"member\",1,null,\"Reply to your query TKT000002\",\"The Society has replied to \\\"Can I change my monthly contribution?\\\".\",\"ticket\",3]}', '127.0.0.1', NULL, '2026-08-03 00:36:16'),
(88, 'member', 1, 'Test Member', 'update', 'ticket_message', NULL, 'Direct UPDATE on ticket_message', NULL, '{\"sql\":\"UPDATE ticket_message SET read_at = ? WHERE ticket_id = ? AND author_type = ? AND read_at IS NULL\",\"params\":[\"2026-08-03 00:36:16\",3,\"staff\"]}', '::1', 'curl/8.7.1', '2026-08-03 00:36:16'),
(89, 'member', 1, 'Test Member', 'create', 'ticket_message', 6, NULL, NULL, '{\"ticket_id\":3,\"author_type\":\"member\",\"author_member_id\":1,\"body\":\"Sent from the page, no reload.\"}', '::1', 'curl/8.7.1', '2026-08-03 07:43:02'),
(90, 'member', 1, 'Test Member', 'update', 'ticket', 3, NULL, '{\"id\":3,\"reference\":\"TKT000002\",\"member_id\":1,\"subject\":\"Can I change my monthly contribution?\",\"category\":\"savings\",\"status\":\"awaiting_member\",\"priority\":\"normal\",\"assigned_to\":1,\"application_id\":null,\"last_message_at\":\"2026-08-03 00:36:16\",\"closed_at\":null,\"closed_by\":null,\"created_at\":\"2026-08-03 00:36:16\",\"updated_at\":\"2026-08-03 00:36:16\",\"deleted_at\":null}', '{\"status\":\"awaiting_staff\",\"last_message_at\":\"2026-08-03 07:43:02\",\"updated_at\":\"2026-08-03 07:43:02\"}', '::1', 'curl/8.7.1', '2026-08-03 07:43:02'),
(91, 'member', 1, 'Test Member', 'update', 'ticket', 3, 'Member replied on ticket TKT000002', NULL, NULL, '::1', 'curl/8.7.1', '2026-08-03 07:43:02'),
(92, 'member', 1, 'Test Member', 'create', 'notification', NULL, 'Direct INSERT on notification', NULL, '{\"sql\":\"INSERT INTO notification (channel, recipient_type, recipient_id, recipient_addr, subject, body, related_type, related_id) VALUES (?,?,?,?,?,?,?,?)\",\"params\":[\"system\",\"staff\",null,null,\"Member replied: TKT000002\",\"Test Member replied on \\\"Can I change my monthly contribution?\\\".\",\"ticket\",3]}', '::1', 'curl/8.7.1', '2026-08-03 07:43:02'),
(93, 'member', 1, 'Test Member', 'create', 'ticket_message', 7, NULL, NULL, '{\"ticket_id\":3,\"author_type\":\"member\",\"author_member_id\":1,\"body\":\"Sent the old way.\"}', '::1', 'curl/8.7.1', '2026-08-03 07:43:02'),
(94, 'member', 1, 'Test Member', 'update', 'ticket', 3, 'Member replied on ticket TKT000002', NULL, NULL, '::1', 'curl/8.7.1', '2026-08-03 07:43:02'),
(95, 'member', 1, 'Test Member', 'create', 'notification', NULL, 'Direct INSERT on notification', NULL, '{\"sql\":\"INSERT INTO notification (channel, recipient_type, recipient_id, recipient_addr, subject, body, related_type, related_id) VALUES (?,?,?,?,?,?,?,?)\",\"params\":[\"system\",\"staff\",null,null,\"Member replied: TKT000002\",\"Test Member replied on \\\"Can I change my monthly contribution?\\\".\",\"ticket\",3]}', '::1', 'curl/8.7.1', '2026-08-03 07:43:02'),
(96, 'member', 1, 'Test Member', 'create', 'ticket_message', 8, NULL, NULL, '{\"ticket_id\":3,\"author_type\":\"member\",\"author_member_id\":1,\"body\":\"Sent from the page itself — no reload.\"}', '::1', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Claude/1.24012.9 Chrome/148.0.7778.280 Electron/42.7.0 Safari/537.36', '2026-08-03 07:46:35'),
(97, 'member', 1, 'Test Member', 'update', 'ticket', 3, NULL, '{\"id\":3,\"reference\":\"TKT000002\",\"member_id\":1,\"subject\":\"Can I change my monthly contribution?\",\"category\":\"savings\",\"status\":\"awaiting_staff\",\"priority\":\"normal\",\"assigned_to\":1,\"application_id\":null,\"last_message_at\":\"2026-08-03 07:43:02\",\"closed_at\":null,\"closed_by\":null,\"created_at\":\"2026-08-03 00:36:16\",\"updated_at\":\"2026-08-03 07:43:02\",\"deleted_at\":null}', '{\"status\":\"awaiting_staff\",\"last_message_at\":\"2026-08-03 07:46:35\",\"updated_at\":\"2026-08-03 07:46:35\"}', '::1', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Claude/1.24012.9 Chrome/148.0.7778.280 Electron/42.7.0 Safari/537.36', '2026-08-03 07:46:35'),
(98, 'member', 1, 'Test Member', 'update', 'ticket', 3, 'Member replied on ticket TKT000002', NULL, NULL, '::1', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Claude/1.24012.9 Chrome/148.0.7778.280 Electron/42.7.0 Safari/537.36', '2026-08-03 07:46:35'),
(99, 'member', 1, 'Test Member', 'create', 'notification', NULL, 'Direct INSERT on notification', NULL, '{\"sql\":\"INSERT INTO notification (channel, recipient_type, recipient_id, recipient_addr, subject, body, related_type, related_id) VALUES (?,?,?,?,?,?,?,?)\",\"params\":[\"system\",\"staff\",null,null,\"Member replied: TKT000002\",\"Test Member replied on \\\"Can I change my monthly contribution?\\\".\",\"ticket\",3]}', '::1', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Claude/1.24012.9 Chrome/148.0.7778.280 Electron/42.7.0 Safari/537.36', '2026-08-03 07:46:35'),
(100, 'member', 1, 'Test Member', 'create', 'ticket_message', 9, NULL, NULL, '{\"ticket_id\":3,\"author_type\":\"member\",\"author_member_id\":1,\"body\":\"regression check\"}', '::1', 'curl/8.7.1', '2026-08-03 10:35:20'),
(101, 'member', 1, 'Test Member', 'update', 'ticket', 3, NULL, '{\"id\":3,\"reference\":\"TKT000002\",\"member_id\":1,\"subject\":\"Can I change my monthly contribution?\",\"category\":\"savings\",\"status\":\"awaiting_staff\",\"priority\":\"normal\",\"assigned_to\":1,\"application_id\":null,\"last_message_at\":\"2026-08-03 07:46:35\",\"closed_at\":null,\"closed_by\":null,\"created_at\":\"2026-08-03 00:36:16\",\"updated_at\":\"2026-08-03 07:46:35\",\"deleted_at\":null}', '{\"status\":\"awaiting_staff\",\"last_message_at\":\"2026-08-03 10:35:20\",\"updated_at\":\"2026-08-03 10:35:20\"}', '::1', 'curl/8.7.1', '2026-08-03 10:35:20'),
(102, 'member', 1, 'Test Member', 'update', 'ticket', 3, 'Member replied on ticket TKT000002', NULL, NULL, '::1', 'curl/8.7.1', '2026-08-03 10:35:20'),
(103, 'member', 1, 'Test Member', 'create', 'notification', NULL, 'Direct INSERT on notification', NULL, '{\"sql\":\"INSERT INTO notification (channel, recipient_type, recipient_id, recipient_addr, subject, body, related_type, related_id) VALUES (?,?,?,?,?,?,?,?)\",\"params\":[\"system\",\"staff\",null,null,\"Member replied: TKT000002\",\"Test Member replied on \\\"Can I change my monthly contribution?\\\".\",\"ticket\",3]}', '::1', 'curl/8.7.1', '2026-08-03 10:35:20'),
(104, 'member', 1, 'Test Member', 'other', NULL, NULL, 'API access denied: missing permission \"member.approve\"', NULL, NULL, NULL, NULL, '2026-08-03 10:57:07'),
(105, 'member', 1, 'Test Member', 'other', NULL, NULL, 'API access denied: missing permission \"member.read\"', NULL, NULL, NULL, NULL, '2026-08-03 10:57:25'),
(106, 'member', 1, 'Test Member', 'other', NULL, NULL, 'API access denied: missing permission \"member.read\"', NULL, NULL, NULL, NULL, '2026-08-03 10:57:25'),
(107, 'member', 1, 'Test Member', 'other', NULL, NULL, 'API access denied: missing permission \"member.read\"', NULL, NULL, NULL, NULL, '2026-08-03 10:57:25'),
(108, 'member', 1, 'Test Member', 'other', NULL, NULL, 'API access denied: missing permission \"member.read\"', NULL, NULL, NULL, NULL, '2026-08-03 10:57:25'),
(109, 'member', 1, 'Test Member', 'other', NULL, NULL, 'API access denied: missing permission \"member.read\"', NULL, NULL, NULL, NULL, '2026-08-03 10:57:25'),
(110, 'member', 1, 'Test Member', 'other', NULL, NULL, 'API access denied: missing permission \"member.read\"', NULL, NULL, NULL, NULL, '2026-08-03 10:57:25'),
(111, 'member', 1, 'Test Member', 'other', NULL, NULL, 'API access denied: missing permission \"member.create\"', NULL, NULL, NULL, NULL, '2026-08-03 10:57:25'),
(112, 'member', 1, 'Test Member', 'create', 'ticket_message', 10, NULL, NULL, '{\"ticket_id\":3,\"author_type\":\"member\",\"author_member_id\":1,\"body\":\"API-layer verification reply.\"}', NULL, NULL, '2026-08-03 10:58:25'),
(113, 'member', 1, 'Test Member', 'update', 'ticket', 3, NULL, '{\"id\":3,\"reference\":\"TKT000002\",\"member_id\":1,\"subject\":\"Can I change my monthly contribution?\",\"category\":\"savings\",\"status\":\"awaiting_staff\",\"priority\":\"normal\",\"assigned_to\":1,\"application_id\":null,\"last_message_at\":\"2026-08-03 10:35:20\",\"closed_at\":null,\"closed_by\":null,\"created_at\":\"2026-08-03 00:36:16\",\"updated_at\":\"2026-08-03 10:35:20\",\"deleted_at\":null}', '{\"status\":\"awaiting_staff\",\"last_message_at\":\"2026-08-03 10:58:25\",\"updated_at\":\"2026-08-03 10:58:25\"}', NULL, NULL, '2026-08-03 10:58:25'),
(114, 'member', 1, 'Test Member', 'update', 'ticket', 3, 'Member replied on ticket TKT000002', NULL, NULL, NULL, NULL, '2026-08-03 10:58:25'),
(115, 'member', 1, 'Test Member', 'create', 'notification', NULL, 'Direct INSERT on notification', NULL, '{\"sql\":\"INSERT INTO notification (channel, recipient_type, recipient_id, recipient_addr, subject, body, related_type, related_id) VALUES (?,?,?,?,?,?,?,?)\",\"params\":[\"system\",\"staff\",null,null,\"Member replied: TKT000002\",\"Test Member replied on \\\"Can I change my monthly contribution?\\\".\",\"ticket\",3]}', NULL, NULL, '2026-08-03 10:58:25'),
(116, 'member', 1, 'Test Member', 'create', 'product_application', 5, NULL, NULL, '{\"reference\":\"PA000005\",\"member_id\":1,\"product_id\":1,\"status\":\"submitted\",\"submitted_at\":\"2026-08-03 11:27:42\",\"created_at\":\"2026-08-03 11:27:42\",\"updated_at\":\"2026-08-03 11:27:42\"}', '::1', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.6 Safari/605.1.15', '2026-08-03 11:27:42'),
(117, 'member', 1, 'Test Member', 'create', 'product_application_answer', NULL, 'Direct INSERT on product_application_answer', NULL, '{\"sql\":\"INSERT INTO product_application_answer (application_id, field_key, value) VALUES (?,?,?)\",\"params\":[5,\"monthly_contribution\",\"100.00\"]}', '::1', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.6 Safari/605.1.15', '2026-08-03 11:27:42'),
(118, 'member', 1, 'Test Member', 'create', 'product_application_answer', NULL, 'Direct INSERT on product_application_answer', NULL, '{\"sql\":\"INSERT INTO product_application_answer (application_id, field_key, value) VALUES (?,?,?)\",\"params\":[5,\"funding_source\",\"salary_deduction\"]}', '::1', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.6 Safari/605.1.15', '2026-08-03 11:27:42'),
(119, 'member', 1, 'Test Member', 'create', 'product_application', 5, 'Product application submitted: PA000005', NULL, NULL, '::1', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.6 Safari/605.1.15', '2026-08-03 11:27:42'),
(120, 'member', 1, 'Test Member', 'create', 'notification', NULL, 'Direct INSERT on notification', NULL, '{\"sql\":\"INSERT INTO notification (channel, recipient_type, recipient_id, recipient_addr, subject, body, related_type, related_id) VALUES (?,?,?,?,?,?,?,?)\",\"params\":[\"system\",\"staff\",null,null,\"New product application: PA000005\",\"Test Member applied for Ordinary Savings.\",\"product_application\",5]}', '::1', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.6 Safari/605.1.15', '2026-08-03 11:27:42'),
(121, 'member', 1, 'Test Member', 'create', 'ticket_message', 11, NULL, NULL, '{\"ticket_id\":3,\"author_type\":\"member\",\"author_member_id\":1,\"body\":\"jgjkg\"}', '::1', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.6 Safari/605.1.15', '2026-08-03 11:28:38'),
(122, 'member', 1, 'Test Member', 'update', 'ticket', 3, NULL, '{\"id\":3,\"reference\":\"TKT000002\",\"member_id\":1,\"subject\":\"Can I change my monthly contribution?\",\"category\":\"savings\",\"status\":\"awaiting_member\",\"priority\":\"normal\",\"assigned_to\":1,\"application_id\":null,\"last_message_at\":\"2026-08-03 10:58:25\",\"closed_at\":null,\"closed_by\":null,\"created_at\":\"2026-08-03 00:36:16\",\"updated_at\":\"2026-08-03 10:58:39\",\"deleted_at\":null}', '{\"status\":\"awaiting_staff\",\"last_message_at\":\"2026-08-03 11:28:38\",\"updated_at\":\"2026-08-03 11:28:38\"}', '::1', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.6 Safari/605.1.15', '2026-08-03 11:28:38'),
(123, 'member', 1, 'Test Member', 'update', 'ticket', 3, 'Member replied on ticket TKT000002', NULL, NULL, '::1', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.6 Safari/605.1.15', '2026-08-03 11:28:38'),
(124, 'member', 1, 'Test Member', 'create', 'notification', NULL, 'Direct INSERT on notification', NULL, '{\"sql\":\"INSERT INTO notification (channel, recipient_type, recipient_id, recipient_addr, subject, body, related_type, related_id) VALUES (?,?,?,?,?,?,?,?)\",\"params\":[\"system\",\"staff\",null,null,\"Member replied: TKT000002\",\"Test Member replied on \\\"Can I change my monthly contribution?\\\".\",\"ticket\",3]}', '::1', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.6 Safari/605.1.15', '2026-08-03 11:28:38'),
(125, 'member', 1, 'Test Member', 'create', 'ticket_message', 12, NULL, NULL, '{\"ticket_id\":3,\"author_type\":\"member\",\"author_member_id\":1,\"body\":\"nvmhvhm,\"}', '::1', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.6 Safari/605.1.15', '2026-08-03 11:53:21'),
(126, 'member', 1, 'Test Member', 'update', 'ticket', 3, NULL, '{\"id\":3,\"reference\":\"TKT000002\",\"member_id\":1,\"subject\":\"Can I change my monthly contribution?\",\"category\":\"savings\",\"status\":\"awaiting_staff\",\"priority\":\"normal\",\"assigned_to\":1,\"application_id\":null,\"last_message_at\":\"2026-08-03 11:28:38\",\"closed_at\":null,\"closed_by\":null,\"created_at\":\"2026-08-03 00:36:16\",\"updated_at\":\"2026-08-03 11:28:38\",\"deleted_at\":null}', '{\"status\":\"awaiting_staff\",\"last_message_at\":\"2026-08-03 11:53:21\",\"updated_at\":\"2026-08-03 11:53:21\"}', '::1', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.6 Safari/605.1.15', '2026-08-03 11:53:21'),
(127, 'member', 1, 'Test Member', 'update', 'ticket', 3, 'Member replied on ticket TKT000002', NULL, NULL, '::1', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.6 Safari/605.1.15', '2026-08-03 11:53:21'),
(128, 'member', 1, 'Test Member', 'create', 'notification', NULL, 'Direct INSERT on notification', NULL, '{\"sql\":\"INSERT INTO notification (channel, recipient_type, recipient_id, recipient_addr, subject, body, related_type, related_id) VALUES (?,?,?,?,?,?,?,?)\",\"params\":[\"system\",\"staff\",null,null,\"Member replied: TKT000002\",\"Test Member replied on \\\"Can I change my monthly contribution?\\\".\",\"ticket\",3]}', '::1', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.6 Safari/605.1.15', '2026-08-03 11:53:21'),
(129, 'system', NULL, 'bootstrap', 'create', 'product_application', 6, NULL, NULL, '{\"reference\":\"PA000006\",\"member_id\":1,\"product_id\":3,\"status\":\"submitted\",\"submitted_at\":\"2026-08-03 12:08:04\",\"created_at\":\"2026-08-03 12:08:04\",\"updated_at\":\"2026-08-03 12:08:04\"}', NULL, NULL, '2026-08-03 12:08:04'),
(130, 'system', NULL, 'bootstrap', 'create', 'product_application_answer', NULL, 'Direct INSERT on product_application_answer', NULL, '{\"sql\":\"INSERT INTO product_application_answer (application_id, field_key, value) VALUES (?,?,?)\",\"params\":[6,\"monthly_contribution\",\"250.00\"]}', NULL, NULL, '2026-08-03 12:08:04'),
(131, 'system', NULL, 'bootstrap', 'create', 'product_application_answer', NULL, 'Direct INSERT on product_application_answer', NULL, '{\"sql\":\"INSERT INTO product_application_answer (application_id, field_key, value) VALUES (?,?,?)\",\"params\":[6,\"funding_source\",\"salary_deduction\"]}', NULL, NULL, '2026-08-03 12:08:04'),
(132, 'system', NULL, 'bootstrap', 'create', 'product_application_answer', NULL, 'Direct INSERT on product_application_answer', NULL, '{\"sql\":\"INSERT INTO product_application_answer (application_id, field_key, value) VALUES (?,?,?)\",\"params\":[6,\"purpose\",\"Probe — delete\"]}', NULL, NULL, '2026-08-03 12:08:04'),
(133, 'system', NULL, 'bootstrap', 'create', 'product_application', 6, 'Product application submitted: PA000006', NULL, NULL, NULL, NULL, '2026-08-03 12:08:04');
INSERT INTO `audit_log` (`id`, `actor_type`, `actor_id`, `actor_name`, `action`, `entity_type`, `entity_id`, `description`, `old_values`, `new_values`, `ip_address`, `user_agent`, `created_at`) VALUES
(134, 'system', NULL, 'bootstrap', 'create', 'notification', NULL, 'Direct INSERT on notification', NULL, '{\"sql\":\"INSERT INTO notification (channel, recipient_type, recipient_id, recipient_addr, subject, body, related_type, related_id) VALUES (?,?,?,?,?,?,?,?)\",\"params\":[\"system\",\"staff\",null,null,\"New product application: PA000006\",\"Test Member applied for Festive Savings.\",\"product_application\",6]}', NULL, NULL, '2026-08-03 12:08:04'),
(135, 'system', NULL, 'bootstrap', 'create', 'product_application', 7, NULL, NULL, '{\"reference\":\"PA000007\",\"member_id\":1,\"product_id\":3,\"status\":\"submitted\",\"submitted_at\":\"2026-08-03 12:08:04\",\"created_at\":\"2026-08-03 12:08:04\",\"updated_at\":\"2026-08-03 12:08:04\"}', NULL, NULL, '2026-08-03 12:08:04'),
(136, 'system', NULL, 'bootstrap', 'create', 'product_application_answer', NULL, 'Direct INSERT on product_application_answer', NULL, '{\"sql\":\"INSERT INTO product_application_answer (application_id, field_key, value) VALUES (?,?,?)\",\"params\":[7,\"monthly_contribution\",\"250.00\"]}', NULL, NULL, '2026-08-03 12:08:04'),
(137, 'system', NULL, 'bootstrap', 'create', 'product_application_answer', NULL, 'Direct INSERT on product_application_answer', NULL, '{\"sql\":\"INSERT INTO product_application_answer (application_id, field_key, value) VALUES (?,?,?)\",\"params\":[7,\"funding_source\",\"salary_deduction\"]}', NULL, NULL, '2026-08-03 12:08:04'),
(138, 'system', NULL, 'bootstrap', 'create', 'product_application_answer', NULL, 'Direct INSERT on product_application_answer', NULL, '{\"sql\":\"INSERT INTO product_application_answer (application_id, field_key, value) VALUES (?,?,?)\",\"params\":[7,\"purpose\",\"Probe — delete\"]}', NULL, NULL, '2026-08-03 12:08:04'),
(139, 'system', NULL, 'bootstrap', 'create', 'product_application', 7, 'Product application submitted: PA000007', NULL, NULL, NULL, NULL, '2026-08-03 12:08:04'),
(140, 'system', NULL, 'bootstrap', 'create', 'notification', NULL, 'Direct INSERT on notification', NULL, '{\"sql\":\"INSERT INTO notification (channel, recipient_type, recipient_id, recipient_addr, subject, body, related_type, related_id) VALUES (?,?,?,?,?,?,?,?)\",\"params\":[\"system\",\"staff\",null,null,\"New product application: PA000007\",\"Test Member applied for Festive Savings.\",\"product_application\",7]}', NULL, NULL, '2026-08-03 12:08:04'),
(141, 'member', 1, 'Test Member', 'create', 'product_application', 8, NULL, NULL, '{\"reference\":\"PA000008\",\"member_id\":1,\"product_id\":3,\"status\":\"submitted\",\"submitted_at\":\"2026-08-03 15:34:42\",\"terms_agreed_at\":\"2026-08-03 15:34:42\",\"created_at\":\"2026-08-03 15:34:42\",\"updated_at\":\"2026-08-03 15:34:42\"}', NULL, NULL, '2026-08-03 15:34:42'),
(142, 'member', 1, 'Test Member', 'create', 'product_application_answer', NULL, 'Direct INSERT on product_application_answer', NULL, '{\"sql\":\"INSERT INTO product_application_answer (application_id, field_key, value) VALUES (?,?,?)\",\"params\":[8,\"monthly_contribution\",\"250.00\"]}', NULL, NULL, '2026-08-03 15:34:42'),
(143, 'member', 1, 'Test Member', 'create', 'product_application_answer', NULL, 'Direct INSERT on product_application_answer', NULL, '{\"sql\":\"INSERT INTO product_application_answer (application_id, field_key, value) VALUES (?,?,?)\",\"params\":[8,\"funding_source\",\"salary_deduction\"]}', NULL, NULL, '2026-08-03 15:34:42'),
(144, 'member', 1, 'Test Member', 'create', 'product_application_answer', NULL, 'Direct INSERT on product_application_answer', NULL, '{\"sql\":\"INSERT INTO product_application_answer (application_id, field_key, value) VALUES (?,?,?)\",\"params\":[8,\"purpose\",\"Probe — delete\"]}', NULL, NULL, '2026-08-03 15:34:42'),
(145, 'member', 1, 'Test Member', 'create', 'product_application', 8, 'Product application submitted: PA000008', NULL, NULL, NULL, NULL, '2026-08-03 15:34:42'),
(146, 'member', 1, 'Test Member', 'create', 'notification', NULL, 'Direct INSERT on notification', NULL, '{\"sql\":\"INSERT INTO notification (channel, recipient_type, recipient_id, recipient_addr, subject, body, related_type, related_id) VALUES (?,?,?,?,?,?,?,?)\",\"params\":[\"system\",\"staff\",null,null,\"New product application: PA000008\",\"Test Member applied for Festive Savings.\",\"product_application\",8]}', NULL, NULL, '2026-08-03 15:34:42'),
(147, 'system', NULL, 'bootstrap', 'update', 'staff_user', NULL, 'Direct UPDATE on staff_user', NULL, '{\"sql\":\"UPDATE `staff_user` SET failed_attempts = ?, locked_until = ? WHERE id = ?\",\"params\":[1,null,1]}', NULL, 'curl/8.7.1', '2026-08-04 00:02:28'),
(148, 'guest', NULL, 'admin@motswedisaccos.co.bw', 'login', NULL, NULL, 'Failed sign-in attempt for \"admin@motswedisaccos.co.bw\"', NULL, NULL, '::1', 'curl/8.7.1', '2026-08-04 00:02:28'),
(149, 'system', NULL, 'bootstrap', 'update', 'staff_user', NULL, 'Direct UPDATE on staff_user', NULL, '{\"sql\":\"UPDATE `staff_user` SET failed_attempts = ?, locked_until = ? WHERE id = ?\",\"params\":[2,null,1]}', NULL, NULL, '2026-08-04 00:02:44'),
(150, 'system', NULL, 'bootstrap', 'update', 'member_portal_account', NULL, 'Direct UPDATE on member_portal_account', NULL, '{\"sql\":\"UPDATE `member_portal_account` SET failed_attempts = ?, locked_until = ? WHERE id = ?\",\"params\":[1,null,1]}', NULL, NULL, '2026-08-04 00:02:44'),
(151, 'system', NULL, 'bootstrap', 'update', 'staff_user', NULL, 'Direct UPDATE on staff_user', NULL, '{\"sql\":\"UPDATE `staff_user` SET failed_attempts = 0, locked_until = NULL, last_login_at = ? WHERE id = ?\",\"params\":[\"2026-08-04 00:03:06\",1]}', NULL, NULL, '2026-08-04 00:03:06'),
(152, 'system', NULL, 'bootstrap', 'update', 'member_portal_account', NULL, 'Direct UPDATE on member_portal_account', NULL, '{\"sql\":\"UPDATE `member_portal_account` SET failed_attempts = 0, locked_until = NULL, last_login_at = ? WHERE id = ?\",\"params\":[\"2026-08-04 00:03:06\",1]}', NULL, NULL, '2026-08-04 00:03:06'),
(153, 'staff', 1, 'System Administrator', 'login', 'staff_user', 1, 'Signed in', NULL, NULL, '::1', 'curl/8.7.1', '2026-08-04 00:03:06'),
(154, 'system', NULL, 'bootstrap', 'update', 'staff_user', NULL, 'Direct UPDATE on staff_user', NULL, '{\"sql\":\"UPDATE `staff_user` SET failed_attempts = 0, locked_until = NULL, last_login_at = ? WHERE id = ?\",\"params\":[\"2026-08-04 00:07:05\",1]}', NULL, NULL, '2026-08-04 00:07:05'),
(155, 'system', NULL, 'bootstrap', 'update', 'member_portal_account', NULL, 'Direct UPDATE on member_portal_account', NULL, '{\"sql\":\"UPDATE `member_portal_account` SET failed_attempts = 0, locked_until = NULL, last_login_at = ? WHERE id = ?\",\"params\":[\"2026-08-04 00:07:05\",1]}', NULL, NULL, '2026-08-04 00:07:05'),
(156, 'system', NULL, 'bootstrap', 'update', 'staff_user', NULL, 'Direct UPDATE on staff_user', NULL, '{\"sql\":\"UPDATE `staff_user` SET failed_attempts = 0, locked_until = NULL, last_login_at = ? WHERE id = ?\",\"params\":[\"2026-08-04 00:07:14\",1]}', NULL, 'curl/8.7.1', '2026-08-04 00:07:14'),
(157, 'staff', 1, 'System Administrator', 'login', 'staff_user', 1, 'Signed in', NULL, NULL, '::1', 'curl/8.7.1', '2026-08-04 00:07:14'),
(158, 'system', NULL, 'bootstrap', 'update', 'member_portal_account', NULL, 'Direct UPDATE on member_portal_account', NULL, '{\"sql\":\"UPDATE `member_portal_account` SET failed_attempts = 0, locked_until = NULL, last_login_at = ? WHERE id = ?\",\"params\":[\"2026-08-04 00:07:14\",1]}', NULL, 'curl/8.7.1', '2026-08-04 00:07:14'),
(159, 'system', NULL, 'bootstrap', 'update', 'staff_user', NULL, 'Direct UPDATE on staff_user', NULL, '{\"sql\":\"UPDATE `staff_user` SET failed_attempts = ?, locked_until = ? WHERE id = ?\",\"params\":[1,null,1]}', NULL, 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.6 Safari/605.1.15', '2026-08-04 00:11:30'),
(160, 'guest', NULL, 'admin@motswedisaccos.co.bw', 'login', NULL, NULL, 'Failed sign-in attempt for \"admin@motswedisaccos.co.bw\"', NULL, NULL, '::1', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.6 Safari/605.1.15', '2026-08-04 00:11:30'),
(161, 'system', NULL, 'bootstrap', 'update', 'staff_user', NULL, 'Direct UPDATE on staff_user', NULL, '{\"sql\":\"UPDATE `staff_user` SET failed_attempts = 0, locked_until = NULL, last_login_at = ? WHERE id = ?\",\"params\":[\"2026-08-04 00:12:51\",1]}', NULL, 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.6 Safari/605.1.15', '2026-08-04 00:12:51'),
(162, 'staff', 1, 'System Administrator', 'login', 'staff_user', 1, 'Signed in', NULL, NULL, '::1', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.6 Safari/605.1.15', '2026-08-04 00:12:51'),
(163, 'system', NULL, 'bootstrap', 'update', 'staff_user', NULL, 'Direct UPDATE on staff_user', NULL, '{\"sql\":\"UPDATE `staff_user` SET failed_attempts = 0, locked_until = NULL, last_login_at = ? WHERE id = ?\",\"params\":[\"2026-08-04 00:17:01\",1]}', NULL, 'curl/8.7.1', '2026-08-04 00:17:01'),
(164, 'staff', 1, 'System Administrator', 'login', 'staff_user', 1, 'Signed in', NULL, NULL, '::1', 'curl/8.7.1', '2026-08-04 00:17:01'),
(165, 'guest', NULL, 'me@yahoo.com', 'create', 'newsletter_subscriber', 1, NULL, NULL, '{\"email\":\"me@yahoo.com\",\"name\":null,\"source\":\"website\",\"status\":\"subscribed\",\"token\":\"[redacted]\",\"subscribed_at\":\"2026-08-04 00:20:23\"}', '127.0.0.1', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:153.0) Gecko/20100101 Firefox/153.0', '2026-08-04 00:20:23'),
(166, 'system', NULL, 'bootstrap', 'update', 'staff_user', NULL, 'Direct UPDATE on staff_user', NULL, '{\"sql\":\"UPDATE `staff_user` SET failed_attempts = 0, locked_until = NULL, last_login_at = ? WHERE id = ?\",\"params\":[\"2026-08-04 00:29:44\",1]}', NULL, 'curl/8.7.1', '2026-08-04 00:29:44'),
(167, 'staff', 1, 'System Administrator', 'login', 'staff_user', 1, 'Signed in', NULL, NULL, '::1', 'curl/8.7.1', '2026-08-04 00:29:44'),
(168, 'system', NULL, 'bootstrap', 'update', 'staff_user', NULL, 'Direct UPDATE on staff_user', NULL, '{\"sql\":\"UPDATE `staff_user` SET failed_attempts = 0, locked_until = NULL, last_login_at = ? WHERE id = ?\",\"params\":[\"2026-08-04 00:30:32\",1]}', NULL, 'curl/8.7.1', '2026-08-04 00:30:32'),
(169, 'staff', 1, 'System Administrator', 'login', 'staff_user', 1, 'Signed in', NULL, NULL, '::1', 'curl/8.7.1', '2026-08-04 00:30:32'),
(170, 'system', NULL, 'bootstrap', 'update', 'staff_user', NULL, 'Direct UPDATE on staff_user', NULL, '{\"sql\":\"UPDATE `staff_user` SET failed_attempts = 0, locked_until = NULL, last_login_at = ? WHERE id = ?\",\"params\":[\"2026-08-04 00:31:36\",1]}', NULL, 'curl/8.7.1', '2026-08-04 00:31:36'),
(171, 'staff', 1, 'System Administrator', 'login', 'staff_user', 1, 'Signed in', NULL, NULL, '::1', 'curl/8.7.1', '2026-08-04 00:31:36'),
(172, 'system', NULL, 'bootstrap', 'update', 'staff_user', NULL, 'Direct UPDATE on staff_user', NULL, '{\"sql\":\"UPDATE `staff_user` SET failed_attempts = 0, locked_until = NULL, last_login_at = ? WHERE id = ?\",\"params\":[\"2026-08-04 00:34:59\",1]}', NULL, 'curl/8.7.1', '2026-08-04 00:34:59'),
(173, 'staff', 1, 'System Administrator', 'login', 'staff_user', 1, 'Signed in', NULL, NULL, '::1', 'curl/8.7.1', '2026-08-04 00:34:59'),
(174, 'system', NULL, 'bootstrap', 'update', 'staff_user', NULL, 'Direct UPDATE on staff_user', NULL, '{\"sql\":\"UPDATE `staff_user` SET failed_attempts = 0, locked_until = NULL, last_login_at = ? WHERE id = ?\",\"params\":[\"2026-08-04 00:38:00\",1]}', NULL, 'curl/8.7.1', '2026-08-04 00:38:00'),
(175, 'staff', 1, 'System Administrator', 'login', 'staff_user', 1, 'Signed in', NULL, NULL, '::1', 'curl/8.7.1', '2026-08-04 00:38:00'),
(176, 'system', NULL, 'bootstrap', 'update', 'staff_user', NULL, 'Direct UPDATE on staff_user', NULL, '{\"sql\":\"UPDATE `staff_user` SET failed_attempts = 0, locked_until = NULL, last_login_at = ? WHERE id = ?\",\"params\":[\"2026-08-04 00:43:10\",1]}', NULL, 'curl/8.7.1', '2026-08-04 00:43:10'),
(177, 'staff', 1, 'System Administrator', 'login', 'staff_user', 1, 'Signed in', NULL, NULL, '::1', 'curl/8.7.1', '2026-08-04 00:43:10'),
(178, 'system', NULL, 'bootstrap', 'update', 'staff_user', NULL, 'Direct UPDATE on staff_user', NULL, '{\"sql\":\"UPDATE `staff_user` SET failed_attempts = 0, locked_until = NULL, last_login_at = ? WHERE id = ?\",\"params\":[\"2026-08-04 00:43:42\",1]}', NULL, 'curl/8.7.1', '2026-08-04 00:43:42'),
(179, 'staff', 1, 'System Administrator', 'login', 'staff_user', 1, 'Signed in', NULL, NULL, '::1', 'curl/8.7.1', '2026-08-04 00:43:42'),
(180, 'system', NULL, 'bootstrap', 'update', 'staff_user', NULL, 'Direct UPDATE on staff_user', NULL, '{\"sql\":\"UPDATE `staff_user` SET failed_attempts = 0, locked_until = NULL, last_login_at = ? WHERE id = ?\",\"params\":[\"2026-08-04 00:49:09\",1]}', NULL, 'curl/8.7.1', '2026-08-04 00:49:09'),
(181, 'staff', 1, 'System Administrator', 'login', 'staff_user', 1, 'Signed in', NULL, NULL, '::1', 'curl/8.7.1', '2026-08-04 00:49:09'),
(182, 'system', NULL, 'bootstrap', 'update', 'staff_user', NULL, 'Direct UPDATE on staff_user', NULL, '{\"sql\":\"UPDATE `staff_user` SET failed_attempts = 0, locked_until = NULL, last_login_at = ? WHERE id = ?\",\"params\":[\"2026-08-04 00:50:16\",1]}', NULL, 'curl/8.7.1', '2026-08-04 00:50:16'),
(183, 'staff', 1, 'System Administrator', 'login', 'staff_user', 1, 'Signed in', NULL, NULL, '::1', 'curl/8.7.1', '2026-08-04 00:50:16'),
(184, 'system', NULL, 'bootstrap', 'update', 'staff_user', NULL, 'Direct UPDATE on staff_user', NULL, '{\"sql\":\"UPDATE `staff_user` SET failed_attempts = 0, locked_until = NULL, last_login_at = ? WHERE id = ?\",\"params\":[\"2026-08-04 00:55:20\",1]}', NULL, 'curl/8.7.1', '2026-08-04 00:55:20'),
(185, 'staff', 1, 'System Administrator', 'login', 'staff_user', 1, 'Signed in', NULL, NULL, '::1', 'curl/8.7.1', '2026-08-04 00:55:20'),
(186, 'system', NULL, 'bootstrap', 'update', 'staff_user', NULL, 'Direct UPDATE on staff_user', NULL, '{\"sql\":\"UPDATE `staff_user` SET failed_attempts = 0, locked_until = NULL, last_login_at = ? WHERE id = ?\",\"params\":[\"2026-08-04 00:55:32\",1]}', NULL, 'curl/8.7.1', '2026-08-04 00:55:32'),
(187, 'staff', 1, 'System Administrator', 'login', 'staff_user', 1, 'Signed in', NULL, NULL, '::1', 'curl/8.7.1', '2026-08-04 00:55:32'),
(188, 'system', NULL, 'bootstrap', 'update', 'staff_user', NULL, 'Direct UPDATE on staff_user', NULL, '{\"sql\":\"UPDATE `staff_user` SET failed_attempts = 0, locked_until = NULL, last_login_at = ? WHERE id = ?\",\"params\":[\"2026-08-04 00:58:08\",1]}', NULL, 'curl/8.7.1', '2026-08-04 00:58:08'),
(189, 'staff', 1, 'System Administrator', 'login', 'staff_user', 1, 'Signed in', NULL, NULL, '::1', 'curl/8.7.1', '2026-08-04 00:58:08'),
(190, 'system', NULL, 'bootstrap', 'update', 'staff_user', NULL, 'Direct UPDATE on staff_user', NULL, '{\"sql\":\"UPDATE `staff_user` SET failed_attempts = 0, locked_until = NULL, last_login_at = ? WHERE id = ?\",\"params\":[\"2026-08-04 01:00:26\",1]}', NULL, 'curl/8.7.1', '2026-08-04 01:00:26'),
(191, 'staff', 1, 'System Administrator', 'login', 'staff_user', 1, 'Signed in', NULL, NULL, '::1', 'curl/8.7.1', '2026-08-04 01:00:26'),
(192, 'system', NULL, 'bootstrap', 'update', 'staff_user', NULL, 'Direct UPDATE on staff_user', NULL, '{\"sql\":\"UPDATE `staff_user` SET failed_attempts = 0, locked_until = NULL, last_login_at = ? WHERE id = ?\",\"params\":[\"2026-08-04 01:04:06\",1]}', NULL, 'curl/8.7.1', '2026-08-04 01:04:06'),
(193, 'staff', 1, 'System Administrator', 'login', 'staff_user', 1, 'Signed in', NULL, NULL, '::1', 'curl/8.7.1', '2026-08-04 01:04:06'),
(194, 'system', NULL, 'bootstrap', 'update', 'staff_user', NULL, 'Direct UPDATE on staff_user', NULL, '{\"sql\":\"UPDATE `staff_user` SET failed_attempts = 0, locked_until = NULL, last_login_at = ? WHERE id = ?\",\"params\":[\"2026-08-04 01:11:14\",1]}', NULL, 'curl/8.7.1', '2026-08-04 01:11:14'),
(195, 'staff', 1, 'System Administrator', 'login', 'staff_user', 1, 'Signed in', NULL, NULL, '::1', 'curl/8.7.1', '2026-08-04 01:11:14'),
(196, 'system', NULL, 'bootstrap', 'update', 'staff_user', NULL, 'Direct UPDATE on staff_user', NULL, '{\"sql\":\"UPDATE `staff_user` SET failed_attempts = 0, locked_until = NULL, last_login_at = ? WHERE id = ?\",\"params\":[\"2026-08-04 01:14:02\",1]}', NULL, 'curl/8.7.1', '2026-08-04 01:14:02'),
(197, 'staff', 1, 'System Administrator', 'login', 'staff_user', 1, 'Signed in', NULL, NULL, '::1', 'curl/8.7.1', '2026-08-04 01:14:02'),
(198, 'system', NULL, 'bootstrap', 'update', 'staff_user', NULL, 'Direct UPDATE on staff_user', NULL, '{\"sql\":\"UPDATE `staff_user` SET failed_attempts = 0, locked_until = NULL, last_login_at = ? WHERE id = ?\",\"params\":[\"2026-08-04 01:17:01\",1]}', NULL, 'curl/8.7.1', '2026-08-04 01:17:01'),
(199, 'staff', 1, 'System Administrator', 'login', 'staff_user', 1, 'Signed in', NULL, NULL, '::1', 'curl/8.7.1', '2026-08-04 01:17:01'),
(200, 'system', NULL, 'bootstrap', 'update', 'staff_user', NULL, 'Direct UPDATE on staff_user', NULL, '{\"sql\":\"UPDATE `staff_user` SET failed_attempts = 0, locked_until = NULL, last_login_at = ? WHERE id = ?\",\"params\":[\"2026-08-04 01:18:00\",1]}', NULL, 'curl/8.7.1', '2026-08-04 01:18:00'),
(201, 'staff', 1, 'System Administrator', 'login', 'staff_user', 1, 'Signed in', NULL, NULL, '::1', 'curl/8.7.1', '2026-08-04 01:18:00'),
(202, 'system', NULL, 'bootstrap', 'update', 'staff_user', NULL, 'Direct UPDATE on staff_user', NULL, '{\"sql\":\"UPDATE `staff_user` SET failed_attempts = 0, locked_until = NULL, last_login_at = ? WHERE id = ?\",\"params\":[\"2026-08-04 01:26:26\",1]}', NULL, 'curl/8.7.1', '2026-08-04 01:26:26'),
(203, 'staff', 1, 'System Administrator', 'login', 'staff_user', 1, 'Signed in', NULL, NULL, '::1', 'curl/8.7.1', '2026-08-04 01:26:26'),
(204, 'system', NULL, 'bootstrap', 'update', 'staff_user', NULL, 'Direct UPDATE on staff_user', NULL, '{\"sql\":\"UPDATE `staff_user` SET failed_attempts = 0, locked_until = NULL, last_login_at = ? WHERE id = ?\",\"params\":[\"2026-08-04 01:27:09\",1]}', NULL, 'curl/8.7.1', '2026-08-04 01:27:09'),
(205, 'staff', 1, 'System Administrator', 'login', 'staff_user', 1, 'Signed in', NULL, NULL, '::1', 'curl/8.7.1', '2026-08-04 01:27:09'),
(206, 'system', NULL, 'bootstrap', 'update', 'staff_user', NULL, 'Direct UPDATE on staff_user', NULL, '{\"sql\":\"UPDATE `staff_user` SET failed_attempts = 0, locked_until = NULL, last_login_at = ? WHERE id = ?\",\"params\":[\"2026-08-04 01:34:23\",1]}', NULL, 'curl/8.7.1', '2026-08-04 01:34:23'),
(207, 'staff', 1, 'System Administrator', 'login', 'staff_user', 1, 'Signed in', NULL, NULL, '::1', 'curl/8.7.1', '2026-08-04 01:34:23'),
(208, 'system', NULL, 'bootstrap', 'update', 'member_portal_account', NULL, 'Direct UPDATE on member_portal_account', NULL, '{\"sql\":\"UPDATE `member_portal_account` SET failed_attempts = 0, locked_until = NULL, last_login_at = ? WHERE id = ?\",\"params\":[\"2026-08-04 01:34:35\",1]}', NULL, 'curl/8.7.1', '2026-08-04 01:34:35'),
(209, 'system', NULL, 'bootstrap', 'update', 'member_portal_account', NULL, 'Direct UPDATE on member_portal_account', NULL, '{\"sql\":\"UPDATE `member_portal_account` SET failed_attempts = 0, locked_until = NULL, last_login_at = ? WHERE id = ?\",\"params\":[\"2026-08-04 08:44:06\",1]}', NULL, 'curl/8.7.1', '2026-08-04 08:44:06');

-- --------------------------------------------------------

--
-- Table structure for table `bank_account`
--

CREATE TABLE `bank_account` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(120) NOT NULL,
  `bank_name` varchar(120) NOT NULL,
  `branch_name` varchar(120) DEFAULT NULL,
  `branch_code` varchar(20) DEFAULT NULL,
  `account_number` varchar(40) NOT NULL,
  `account_type` enum('current','savings','call','fixed') NOT NULL DEFAULT 'current',
  `currency_code` char(3) NOT NULL DEFAULT 'BWP',
  `gl_account_code` varchar(10) NOT NULL,
  `is_default` tinyint(1) NOT NULL DEFAULT 0,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `default_flag` tinyint(1) GENERATED ALWAYS AS (if(`is_default` = 1,1,NULL)) VIRTUAL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `bank_account`
--

INSERT INTO `bank_account` (`id`, `name`, `bank_name`, `branch_name`, `branch_code`, `account_number`, `account_type`, `currency_code`, `gl_account_code`, `is_default`, `is_active`, `created_at`, `updated_at`) VALUES
(1, 'Operating Account', 'First National Bank Botswana', 'Main Mall', NULL, '0000000000', 'current', 'BWP', '1020', 1, 1, '2026-08-02 18:07:33', '2026-08-02 18:07:33');

-- --------------------------------------------------------

--
-- Table structure for table `bank_statement_line`
--

CREATE TABLE `bank_statement_line` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `bank_account_id` bigint(20) UNSIGNED NOT NULL,
  `statement_date` date NOT NULL,
  `description` varchar(255) NOT NULL,
  `reference` varchar(120) DEFAULT NULL,
  `amount` decimal(15,2) NOT NULL,
  `status` enum('unmatched','matched','ignored') NOT NULL DEFAULT 'unmatched',
  `journal_line_id` bigint(20) UNSIGNED DEFAULT NULL,
  `reconciled_by` bigint(20) UNSIGNED DEFAULT NULL,
  `reconciled_at` datetime DEFAULT NULL,
  `notes` varchar(500) DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `billing`
--

CREATE TABLE `billing` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `invoice_no` varchar(24) NOT NULL,
  `fee_type_id` bigint(20) UNSIGNED NOT NULL,
  `member_id` bigint(20) UNSIGNED DEFAULT NULL,
  `related_type` varchar(60) DEFAULT NULL,
  `related_id` bigint(20) UNSIGNED DEFAULT NULL,
  `description` varchar(255) NOT NULL,
  `base_amount` decimal(15,2) NOT NULL DEFAULT 0.00,
  `net_amount` decimal(15,2) NOT NULL,
  `tax_rate` decimal(5,2) NOT NULL DEFAULT 0.00,
  `tax_amount` decimal(15,2) NOT NULL DEFAULT 0.00,
  `total_amount` decimal(15,2) NOT NULL,
  `status` enum('unpaid','paid','void') NOT NULL DEFAULT 'paid',
  `billed_date` date NOT NULL,
  `paid_date` date DEFAULT NULL,
  `journal_entry_id` bigint(20) UNSIGNED DEFAULT NULL,
  `created_by` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `cash_movement`
--

CREATE TABLE `cash_movement` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `reference` varchar(24) NOT NULL,
  `movement_type` enum('till_to_bank','bank_to_till','bank_to_bank') NOT NULL,
  `from_till_id` bigint(20) UNSIGNED DEFAULT NULL,
  `from_bank_id` bigint(20) UNSIGNED DEFAULT NULL,
  `to_till_id` bigint(20) UNSIGNED DEFAULT NULL,
  `to_bank_id` bigint(20) UNSIGNED DEFAULT NULL,
  `amount` decimal(15,2) NOT NULL,
  `status` enum('pending','authorised','rejected') NOT NULL DEFAULT 'pending',
  `captured_by` bigint(20) UNSIGNED DEFAULT NULL,
  `authorised_by` bigint(20) UNSIGNED DEFAULT NULL,
  `authorised_at` datetime DEFAULT NULL,
  `decision_notes` varchar(500) DEFAULT NULL,
  `notes` varchar(500) DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `deduction_type`
--

CREATE TABLE `deduction_type` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `code` varchar(40) NOT NULL,
  `name` varchar(120) NOT NULL,
  `is_statutory` tinyint(1) NOT NULL DEFAULT 0,
  `is_tax` tinyint(1) NOT NULL DEFAULT 0,
  `calc_method` enum('fixed','percent_of_basic','computed') NOT NULL DEFAULT 'fixed',
  `amount` decimal(15,2) DEFAULT NULL,
  `gl_account_code` varchar(20) DEFAULT NULL,
  `status` enum('active','inactive') NOT NULL DEFAULT 'active',
  `display_order` int(10) UNSIGNED NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `deduction_type`
--

INSERT INTO `deduction_type` (`id`, `code`, `name`, `is_statutory`, `is_tax`, `calc_method`, `amount`, `gl_account_code`, `status`, `display_order`) VALUES
(1, 'paye', 'PAYE', 1, 1, 'computed', NULL, '2910', 'active', 1),
(2, 'pension', 'Pension Contribution', 1, 0, 'percent_of_basic', 5.00, '2930', 'active', 2),
(3, 'staff_loan', 'Staff Loan Repayment', 0, 0, 'fixed', NULL, '1100', 'active', 3),
(4, 'savings', 'Voluntary Savings', 0, 0, 'fixed', NULL, '2000', 'active', 4);

-- --------------------------------------------------------

--
-- Table structure for table `depreciation_charge`
--

CREATE TABLE `depreciation_charge` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `fixed_asset_id` bigint(20) UNSIGNED NOT NULL,
  `period_month` char(7) NOT NULL,
  `amount` decimal(15,2) NOT NULL,
  `journal_entry_id` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `created_by` bigint(20) UNSIGNED DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `document`
--

CREATE TABLE `document` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `doc_no` varchar(24) NOT NULL,
  `owner_type` enum('member','loan_application','loan','staff','supplier') NOT NULL,
  `owner_id` bigint(20) UNSIGNED NOT NULL,
  `doc_type` varchar(60) NOT NULL,
  `title` varchar(160) NOT NULL,
  `file_path` varchar(255) NOT NULL,
  `original_filename` varchar(255) DEFAULT NULL,
  `mime_type` varchar(100) DEFAULT NULL,
  `file_size` int(10) UNSIGNED DEFAULT NULL,
  `status` enum('pending','verified','rejected') NOT NULL DEFAULT 'pending',
  `uploaded_by_type` enum('staff','member') NOT NULL DEFAULT 'staff',
  `uploaded_by_id` bigint(20) UNSIGNED DEFAULT NULL,
  `verified_by` bigint(20) UNSIGNED DEFAULT NULL,
  `verified_at` datetime DEFAULT NULL,
  `rejection_reason` varchar(255) DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `deleted_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `earning_type`
--

CREATE TABLE `earning_type` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `code` varchar(40) NOT NULL,
  `name` varchar(120) NOT NULL,
  `is_taxable` tinyint(1) NOT NULL DEFAULT 1,
  `is_basic` tinyint(1) NOT NULL DEFAULT 0,
  `gl_account_code` varchar(20) DEFAULT NULL,
  `status` enum('active','inactive') NOT NULL DEFAULT 'active',
  `display_order` int(10) UNSIGNED NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `earning_type`
--

INSERT INTO `earning_type` (`id`, `code`, `name`, `is_taxable`, `is_basic`, `gl_account_code`, `status`, `display_order`) VALUES
(1, 'basic', 'Basic Salary', 1, 1, '5300', 'active', 1),
(2, 'housing_allowance', 'Housing Allowance', 1, 0, '5300', 'active', 2),
(3, 'transport_allowance', 'Transport Allowance', 1, 0, '5300', 'active', 3),
(4, 'overtime', 'Overtime', 1, 0, '5300', 'active', 4),
(5, 'bonus', 'Bonus', 1, 0, '5300', 'active', 5);

-- --------------------------------------------------------

--
-- Table structure for table `employer`
--

CREATE TABLE `employer` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(150) NOT NULL,
  `type` enum('government','parastatal','private','other') NOT NULL DEFAULT 'government',
  `contact_person` varchar(150) DEFAULT NULL,
  `contact_email` varchar(150) DEFAULT NULL,
  `contact_phone` varchar(30) DEFAULT NULL,
  `remittance_day` tinyint(3) UNSIGNED NOT NULL DEFAULT 25,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `employer_remittance`
--

CREATE TABLE `employer_remittance` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `reference` varchar(24) NOT NULL,
  `employer_id` bigint(20) UNSIGNED NOT NULL,
  `period_month` char(7) NOT NULL,
  `due_date` date NOT NULL,
  `expected_amount` decimal(15,2) NOT NULL DEFAULT 0.00,
  `received_amount` decimal(15,2) NOT NULL DEFAULT 0.00,
  `received_date` date DEFAULT NULL,
  `status` enum('draft','sent','part_received','received','closed','cancelled') NOT NULL DEFAULT 'draft',
  `notes` varchar(500) DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `created_by` bigint(20) UNSIGNED DEFAULT NULL,
  `updated_by` bigint(20) UNSIGNED DEFAULT NULL,
  `deleted_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `employer_remittance_line`
--

CREATE TABLE `employer_remittance_line` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `remittance_id` bigint(20) UNSIGNED NOT NULL,
  `member_id` bigint(20) UNSIGNED NOT NULL,
  `savings_account_id` bigint(20) UNSIGNED DEFAULT NULL,
  `loan_id` bigint(20) UNSIGNED DEFAULT NULL,
  `savings_expected` decimal(15,2) NOT NULL DEFAULT 0.00,
  `loan_expected` decimal(15,2) NOT NULL DEFAULT 0.00,
  `savings_received` decimal(15,2) NOT NULL DEFAULT 0.00,
  `loan_received` decimal(15,2) NOT NULL DEFAULT 0.00,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `enquiry`
--

CREATE TABLE `enquiry` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `ref_no` varchar(24) NOT NULL,
  `member_no` varchar(20) DEFAULT NULL,
  `name` varchar(160) NOT NULL,
  `email` varchar(150) NOT NULL,
  `phone` varchar(30) DEFAULT NULL,
  `subject` varchar(160) NOT NULL,
  `message` text NOT NULL,
  `status` enum('new','in_progress','resolved','spam','closed') NOT NULL DEFAULT 'new',
  `assigned_to` bigint(20) UNSIGNED DEFAULT NULL,
  `response` text DEFAULT NULL,
  `responded_at` datetime DEFAULT NULL,
  `responded_by` bigint(20) UNSIGNED DEFAULT NULL,
  `source` enum('website','phone','email','walk_in') NOT NULL DEFAULT 'website',
  `ip_address` varchar(45) DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `fee_type`
--

CREATE TABLE `fee_type` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `code` varchar(40) NOT NULL,
  `name` varchar(120) NOT NULL,
  `calc_method` enum('fixed','percent_of_amount') NOT NULL DEFAULT 'fixed',
  `amount` decimal(15,2) NOT NULL DEFAULT 0.00,
  `is_taxable` tinyint(1) NOT NULL DEFAULT 1,
  `applies_to` enum('loan_disbursement','loan_application','savings_account','membership','general') NOT NULL DEFAULT 'general',
  `income_account_code` varchar(10) NOT NULL DEFAULT '4100',
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `fee_type`
--

INSERT INTO `fee_type` (`id`, `code`, `name`, `calc_method`, `amount`, `is_taxable`, `applies_to`, `income_account_code`, `is_active`, `created_at`, `updated_at`) VALUES
(1, 'loan_app_fee', 'Loan Application Fee', 'fixed', 50.00, 1, 'loan_application', '4100', 1, '2026-08-02 18:07:33', '2026-08-02 18:07:33'),
(2, 'loan_processing_fee', 'Loan Processing Fee', 'percent_of_amount', 1.00, 1, 'loan_disbursement', '4100', 1, '2026-08-02 18:07:33', '2026-08-02 18:07:33'),
(3, 'membership_fee', 'New Membership Fee', 'fixed', 100.00, 0, 'membership', '4100', 1, '2026-08-02 18:07:33', '2026-08-02 18:07:33'),
(4, 'savings_withdrawal_fee', 'Savings Withdrawal Fee', 'fixed', 20.00, 1, 'savings_account', '4100', 1, '2026-08-02 18:07:33', '2026-08-02 18:07:33');

-- --------------------------------------------------------

--
-- Table structure for table `fixed_asset`
--

CREATE TABLE `fixed_asset` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `asset_tag` varchar(24) NOT NULL,
  `name` varchar(150) NOT NULL,
  `category` enum('land_buildings','motor_vehicles','furniture_fittings','office_equipment','computer_equipment','other') NOT NULL DEFAULT 'other',
  `description` varchar(500) DEFAULT NULL,
  `location` varchar(150) DEFAULT NULL,
  `serial_number` varchar(80) DEFAULT NULL,
  `supplier_id` bigint(20) UNSIGNED DEFAULT NULL,
  `acquired_on` date NOT NULL,
  `cost` decimal(15,2) NOT NULL,
  `residual_value` decimal(15,2) NOT NULL DEFAULT 0.00,
  `useful_life_months` int(10) UNSIGNED NOT NULL,
  `accumulated_depreciation` decimal(15,2) NOT NULL DEFAULT 0.00,
  `depreciated_to` date DEFAULT NULL,
  `status` enum('active','fully_depreciated','disposed','written_off') NOT NULL DEFAULT 'active',
  `disposed_on` date DEFAULT NULL,
  `disposal_proceeds` decimal(15,2) DEFAULT NULL,
  `disposal_note` varchar(255) DEFAULT NULL,
  `cost_account_code` varchar(10) NOT NULL,
  `accum_dep_account_code` varchar(10) NOT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `created_by` bigint(20) UNSIGNED DEFAULT NULL,
  `updated_by` bigint(20) UNSIGNED DEFAULT NULL,
  `deleted_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `form_category`
--

CREATE TABLE `form_category` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `code` varchar(40) NOT NULL,
  `name` varchar(120) NOT NULL,
  `display_order` int(10) UNSIGNED NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `form_category`
--

INSERT INTO `form_category` (`id`, `code`, `name`, `display_order`) VALUES
(1, 'membership', 'Membership forms', 1),
(2, 'loans', 'Loan application forms', 2),
(3, 'claims', 'Claims forms', 3);

-- --------------------------------------------------------

--
-- Table structure for table `form_document`
--

CREATE TABLE `form_document` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `category_id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(200) NOT NULL,
  `description` varchar(500) DEFAULT NULL,
  `file_path` varchar(255) NOT NULL,
  `file_type` varchar(20) DEFAULT NULL,
  `file_size` int(10) UNSIGNED DEFAULT NULL,
  `version` varchar(20) DEFAULT NULL,
  `download_count` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `is_published` tinyint(1) NOT NULL DEFAULT 1,
  `display_order` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `created_by` bigint(20) UNSIGNED DEFAULT NULL,
  `updated_by` bigint(20) UNSIGNED DEFAULT NULL,
  `deleted_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `form_document`
--

INSERT INTO `form_document` (`id`, `category_id`, `title`, `description`, `file_path`, `file_type`, `file_size`, `version`, `download_count`, `is_published`, `display_order`, `created_at`, `updated_at`, `created_by`, `updated_by`, `deleted_at`) VALUES
(1, 1, 'Membership Application Form', 'For new members joining the Society. Requires payroll countersignature and copy of Omang.', 'forms/membership-application.pdf', 'pdf', NULL, NULL, 0, 1, 1, '2026-08-02 18:07:33', '2026-08-02 18:07:33', NULL, NULL, NULL),
(2, 1, 'Next of Kin / Beneficiary Nomination', 'Nominate your beneficiary for savings and funeral cover proceeds.', 'forms/nominee-update.pdf', 'pdf', NULL, NULL, 0, 1, 2, '2026-08-02 18:07:33', '2026-08-02 18:07:33', NULL, NULL, NULL),
(3, 1, 'Change of Personal Details', 'Update your contact details, address, employer or payroll information.', 'forms/change-of-details.pdf', 'pdf', NULL, NULL, 0, 1, 3, '2026-08-02 18:07:33', '2026-08-02 18:07:33', NULL, NULL, NULL),
(4, 1, 'Withdrawal / Resignation Form', 'For members wishing to withdraw from the Society and claim their savings balance.', 'forms/withdrawal-resignation.pdf', 'pdf', NULL, NULL, 0, 1, 4, '2026-08-02 18:07:33', '2026-08-02 18:07:33', NULL, NULL, NULL),
(5, 2, 'Makgonatsotlhe Loan Application', 'Ordinary loan — up to P600,000 over 10 years at 11% p.a. Assessed Tuesdays.', 'forms/loan-makgonatsotlhe.pdf', 'pdf', NULL, NULL, 0, 1, 1, '2026-08-02 18:07:33', '2026-08-02 18:07:33', NULL, NULL, NULL),
(6, 2, 'Lemepe (Quick) Loan Application', 'Quick loan — up to P100,000 over 5 years at 12% p.a. Processed within 24 hours.', 'forms/loan-lemepe.pdf', 'pdf', NULL, NULL, 0, 1, 2, '2026-08-02 18:07:33', '2026-08-02 18:07:33', NULL, NULL, NULL),
(7, 2, 'Thaba Tshwane Emergency Loan Application', 'Emergency loan — up to P50,000 over 5 years at 11% p.a. Based on ability to pay.', 'forms/loan-thabatshwane.pdf', 'pdf', NULL, NULL, 0, 1, 3, '2026-08-02 18:07:33', '2026-08-02 18:07:33', NULL, NULL, NULL),
(8, 2, 'Monana Loan Application', 'Once-off loan for members aged 40 and under — up to P60,000 at 9% p.a.', 'forms/loan-monana.pdf', 'pdf', NULL, NULL, 0, 1, 4, '2026-08-02 18:07:33', '2026-08-02 18:07:33', NULL, NULL, NULL),
(9, 2, 'Goledzwa Loan Application', 'Seasonal loan (Oct–Mar) — up to P15,000 over 12 months at 9% p.a.', 'forms/loan-goledzwa.pdf', 'pdf', NULL, NULL, 0, 1, 5, '2026-08-02 18:07:33', '2026-08-02 18:07:33', NULL, NULL, NULL),
(10, 2, 'Petty Cash (Instant Funds) Application', 'Up to P5,000 over 6 months at 8.5% p.m. flat rate. Direct debit required.', 'forms/loan-pettycash.pdf', 'pdf', NULL, NULL, 0, 1, 6, '2026-08-02 18:07:33', '2026-08-02 18:07:33', NULL, NULL, NULL),
(11, 3, 'Group Funeral Cover Claim Form', 'Attach certified copy of death certificate and member\'s Omang. Claims paid within 48 hours.', 'forms/funeral-cover-claim.pdf', 'pdf', NULL, NULL, 0, 1, 1, '2026-08-02 18:07:33', '2026-08-02 18:07:33', NULL, NULL, NULL),
(12, 3, 'Deceased Member Savings Claim', 'For nominated beneficiaries claiming the savings balance of a deceased member.', 'forms/deceased-savings-claim.pdf', 'pdf', NULL, NULL, 0, 1, 2, '2026-08-02 18:07:33', '2026-08-02 18:07:33', NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `funeral_claim`
--

CREATE TABLE `funeral_claim` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `claim_no` varchar(24) NOT NULL,
  `policy_id` bigint(20) UNSIGNED NOT NULL,
  `deceased_name` varchar(160) NOT NULL,
  `deceased_relationship` varchar(60) NOT NULL,
  `date_of_death` date NOT NULL,
  `claim_amount` decimal(15,2) NOT NULL,
  `status` enum('submitted','under_review','approved','paid','rejected') NOT NULL DEFAULT 'submitted',
  `override_reason` varchar(500) DEFAULT NULL,
  `override_by` bigint(20) UNSIGNED DEFAULT NULL,
  `override_at` datetime DEFAULT NULL,
  `submitted_at` datetime DEFAULT NULL,
  `decided_by` bigint(20) UNSIGNED DEFAULT NULL,
  `paid_by` bigint(20) UNSIGNED DEFAULT NULL,
  `paid_at` datetime DEFAULT NULL,
  `notes` varchar(500) DEFAULT NULL,
  `created_by` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `funeral_dependent`
--

CREATE TABLE `funeral_dependent` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `policy_id` bigint(20) UNSIGNED NOT NULL,
  `full_name` varchar(160) NOT NULL,
  `relationship` varchar(60) NOT NULL,
  `date_of_birth` date DEFAULT NULL,
  `national_id` varchar(20) DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `override_reason` varchar(500) DEFAULT NULL,
  `override_by` bigint(20) UNSIGNED DEFAULT NULL,
  `override_at` datetime DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `funeral_policy`
--

CREATE TABLE `funeral_policy` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `policy_no` varchar(24) NOT NULL,
  `member_id` bigint(20) UNSIGNED NOT NULL,
  `scheme_id` bigint(20) UNSIGNED NOT NULL,
  `cover_amount` decimal(15,2) NOT NULL,
  `premium` decimal(15,2) NOT NULL,
  `start_date` date NOT NULL,
  `end_date` date DEFAULT NULL,
  `status` enum('pending','active','lapsed','cancelled','claimed') NOT NULL DEFAULT 'active',
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `created_by` bigint(20) UNSIGNED DEFAULT NULL,
  `updated_by` bigint(20) UNSIGNED DEFAULT NULL,
  `deleted_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `funeral_policy`
--

INSERT INTO `funeral_policy` (`id`, `policy_no`, `member_id`, `scheme_id`, `cover_amount`, `premium`, `start_date`, `end_date`, `status`, `created_at`, `updated_at`, `created_by`, `updated_by`, `deleted_at`) VALUES
(1, 'FP000001', 1, 1, 10000.00, 20.85, '2026-08-03', NULL, 'active', '2026-08-03 00:27:59', '2026-08-03 00:27:59', 1, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `funeral_premium_payment`
--

CREATE TABLE `funeral_premium_payment` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `policy_id` bigint(20) UNSIGNED NOT NULL,
  `amount` decimal(15,2) NOT NULL,
  `period_month` date NOT NULL,
  `paid_date` date NOT NULL,
  `channel` enum('cash','stop_order','eft','payroll','direct_debit') NOT NULL DEFAULT 'stop_order',
  `status` enum('posted','reversed') NOT NULL DEFAULT 'posted',
  `posted_by` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `funeral_scheme`
--

CREATE TABLE `funeral_scheme` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `code` varchar(40) NOT NULL,
  `name` varchar(120) NOT NULL,
  `description` text DEFAULT NULL,
  `cover_amount` decimal(15,2) NOT NULL,
  `monthly_premium` decimal(15,2) NOT NULL,
  `family_premium` decimal(15,2) DEFAULT NULL,
  `waiting_period_months` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `max_dependents` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `status` enum('active','inactive') NOT NULL DEFAULT 'active',
  `display_order` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `catalogue_id` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `funeral_scheme`
--

INSERT INTO `funeral_scheme` (`id`, `code`, `name`, `description`, `cover_amount`, `monthly_premium`, `family_premium`, `waiting_period_months`, `max_dependents`, `status`, `display_order`, `catalogue_id`, `created_at`, `updated_at`) VALUES
(1, 'option1', 'Group Funeral Cover — Option 1', 'P10,000 of cover from P12.50 a month, underwritten by Botswana Life. Member only P12.50/mo; member & family P20.85/mo. Six-month waiting period; claims paid within 48 hours.', 10000.00, 12.50, 20.85, 6, 6, 'active', 1, 12, '2026-08-02 18:07:33', '2026-08-03 00:26:16'),
(2, 'option2', 'Group Funeral Cover — Option 2', 'P20,000 of cover from P25.00 a month, underwritten by Botswana Life. Member only P25.00/mo; member & family P41.70/mo. Six-month waiting period; claims paid within 48 hours.', 20000.00, 25.00, 41.70, 6, 6, 'active', 2, 13, '2026-08-02 18:07:33', '2026-08-03 00:26:16'),
(3, 'option3', 'Group Funeral Cover — Option 3', 'P30,000 of cover from P37.50 a month, underwritten by Botswana Life. Member only P37.50/mo; member & family P62.50/mo. Six-month waiting period; claims paid within 48 hours.', 30000.00, 37.50, 62.50, 6, 6, 'active', 3, 14, '2026-08-02 18:07:33', '2026-08-03 00:26:16'),
(4, 'option4', 'Group Funeral Cover — Option 4', 'P40,000 of cover from P50.00 a month, underwritten by Botswana Life. Member only P50.00/mo; member & family P83.35/mo. Six-month waiting period; claims paid within 48 hours.', 40000.00, 50.00, 83.35, 6, 6, 'active', 4, 15, '2026-08-02 18:07:33', '2026-08-03 00:26:16');

-- --------------------------------------------------------

--
-- Table structure for table `gallery_category`
--

CREATE TABLE `gallery_category` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `code` varchar(40) NOT NULL,
  `name` varchar(120) NOT NULL,
  `display_order` int(10) UNSIGNED NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `gallery_category`
--

INSERT INTO `gallery_category` (`id`, `code`, `name`, `display_order`) VALUES
(1, 'branch', 'Branch', 1),
(2, 'events', 'Events', 2),
(3, 'members', 'Members', 3),
(4, 'community', 'Community', 4);

-- --------------------------------------------------------

--
-- Table structure for table `gallery_image`
--

CREATE TABLE `gallery_image` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `category_id` bigint(20) UNSIGNED DEFAULT NULL,
  `title` varchar(200) DEFAULT NULL,
  `caption` varchar(300) DEFAULT NULL,
  `image_path` varchar(255) NOT NULL,
  `alt_text` varchar(200) DEFAULT NULL,
  `event_date` date DEFAULT NULL,
  `display_order` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `is_published` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `created_by` bigint(20) UNSIGNED DEFAULT NULL,
  `updated_by` bigint(20) UNSIGNED DEFAULT NULL,
  `deleted_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `gallery_image`
--

INSERT INTO `gallery_image` (`id`, `category_id`, `title`, `caption`, `image_path`, `alt_text`, `event_date`, `display_order`, `is_published`, `created_at`, `updated_at`, `created_by`, `updated_by`, `deleted_at`) VALUES
(1, 1, 'Branch exterior', 'Motswedi SACCOS — Zambezi Towers, Gaborone CBD', 'images/gallery/branch-exterior.jpg', 'Branch exterior', NULL, 1, 1, '2026-08-02 18:07:33', '2026-08-02 18:07:33', NULL, NULL, NULL),
(2, 1, 'Reception', 'Member services reception', 'images/gallery/branch-reception.jpg', 'Reception', NULL, 2, 1, '2026-08-02 18:07:33', '2026-08-02 18:07:33', NULL, NULL, NULL),
(3, 1, 'Office', 'Society office, 5th Floor', 'images/gallery/branch-office.jpg', 'Office', NULL, 3, 1, '2026-08-02 18:07:33', '2026-08-02 18:07:33', NULL, NULL, NULL),
(4, 2, 'AGM 2024', 'Annual General Meeting 2024', 'images/gallery/agm-2024.jpg', 'AGM 2024', NULL, 4, 1, '2026-08-02 18:07:33', '2026-08-02 18:07:33', NULL, NULL, NULL),
(5, 2, 'AGM — Board panel', 'Board of Directors address at the 2024 AGM', 'images/gallery/agm-panel.jpg', 'AGM — Board panel', NULL, 5, 1, '2026-08-02 18:07:33', '2026-08-02 18:07:33', NULL, NULL, NULL),
(6, 2, 'Awards 2024', 'Long-service member recognition, 2024', 'images/gallery/awards-2024.jpg', 'Awards 2024', NULL, 6, 1, '2026-08-02 18:07:33', '2026-08-02 18:07:33', NULL, NULL, NULL),
(7, 2, 'Co-operatives Day', 'International Co-operatives Day celebrations', 'images/gallery/cooperatives-day.jpg', 'Co-operatives Day', NULL, 7, 1, '2026-08-02 18:07:33', '2026-08-02 18:07:33', NULL, NULL, NULL),
(8, 3, 'Member service', 'Member being assisted at the counter', 'images/gallery/member-service.jpg', 'Member service', NULL, 8, 1, '2026-08-02 18:07:33', '2026-08-02 18:07:33', NULL, NULL, NULL),
(9, 3, 'Members', 'Motswedi members at a Society event', 'images/gallery/member-group.jpg', 'Members', NULL, 9, 1, '2026-08-02 18:07:33', '2026-08-02 18:07:33', NULL, NULL, NULL),
(10, 3, 'Financial education', 'Member financial education workshop', 'images/gallery/member-education.jpg', 'Financial education', NULL, 10, 1, '2026-08-02 18:07:33', '2026-08-02 18:07:33', NULL, NULL, NULL),
(11, 4, 'Community activity', 'Society community outreach programme', 'images/gallery/community-1.jpg', 'Community activity', NULL, 11, 1, '2026-08-02 18:07:33', '2026-08-02 18:07:33', NULL, NULL, NULL),
(12, 4, 'Community activity', 'Motswedi SACCOS in the community', 'images/gallery/community-2.jpg', 'Community activity', NULL, 12, 1, '2026-08-02 18:07:33', '2026-08-02 18:07:33', NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `gl_account`
--

CREATE TABLE `gl_account` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `code` varchar(10) NOT NULL,
  `name` varchar(120) NOT NULL,
  `type` enum('asset','liability','equity','income','expense') NOT NULL,
  `normal_balance` enum('debit','credit') NOT NULL,
  `description` varchar(255) DEFAULT NULL,
  `cash_flow_category` enum('operating','investing','financing') DEFAULT NULL,
  `is_system` tinyint(1) NOT NULL DEFAULT 0,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `gl_account`
--

INSERT INTO `gl_account` (`id`, `code`, `name`, `type`, `normal_balance`, `description`, `cash_flow_category`, `is_system`, `is_active`, `created_at`, `updated_at`) VALUES
(1, '5300', 'Salaries and Wages', 'expense', 'debit', 'Gross staff remuneration', 'operating', 1, 1, '2026-08-02 18:07:33', '2026-08-02 18:07:33'),
(2, '2910', 'PAYE Payable', 'liability', 'credit', 'Employee tax withheld, owed to BURS', 'operating', 1, 1, '2026-08-02 18:07:33', '2026-08-02 18:07:33'),
(3, '2920', 'Net Salaries Payable', 'liability', 'credit', 'Net pay owed to staff until paid out', 'operating', 1, 1, '2026-08-02 18:07:33', '2026-08-02 18:07:33'),
(4, '2930', 'Pension Payable', 'liability', 'credit', 'Employee pension contributions withheld, owed to the fund', 'operating', 1, 1, '2026-08-02 18:07:33', '2026-08-02 18:07:33'),
(5, '1010', 'Cash on Hand', 'asset', 'debit', 'Control account — notes and coin held in tills (subsidiary ledger: till)', NULL, 1, 1, '2026-08-02 18:07:33', '2026-08-02 18:07:33'),
(6, '1020', 'Bank — Current Account', 'asset', 'debit', 'Default operating bank account (subsidiary ledger: bank_account)', NULL, 1, 1, '2026-08-02 18:07:33', '2026-08-02 18:07:33'),
(7, '1030', 'Cash in Transit', 'asset', 'debit', 'RESERVED — not currently posted to. Would hold a till banking between handover and the bank confirming it; transfers presently post straight from source to destination', NULL, 1, 1, '2026-08-02 18:07:33', '2026-08-02 18:07:33'),
(8, '1100', 'Loans Receivable', 'asset', 'debit', 'Outstanding principal owed by members on disbursed loans', 'operating', 1, 1, '2026-08-02 18:07:33', '2026-08-02 18:07:33'),
(9, '1040', 'Imprest and Petty Cash', 'asset', 'debit', 'Control account — fixed floats in custodians\' hands (subsidiary ledger: imprest_fund)', NULL, 1, 1, '2026-08-02 18:07:33', '2026-08-02 18:07:33'),
(10, '1600', 'Stores and Consumables', 'asset', 'debit', 'Control account — stationery and consumables bought but not yet used (subsidiary ledger: stock_item)', 'operating', 1, 1, '2026-08-02 18:07:33', '2026-08-02 18:07:33'),
(11, '1500', 'Land and Buildings — cost', 'asset', 'debit', 'Cost of land and buildings', 'investing', 1, 1, '2026-08-02 18:07:33', '2026-08-02 18:07:33'),
(12, '1505', 'Land and Buildings — acc. dep.', 'asset', 'credit', 'Accumulated depreciation on land and buildings', NULL, 1, 1, '2026-08-02 18:07:33', '2026-08-02 18:07:33'),
(13, '1510', 'Motor Vehicles — cost', 'asset', 'debit', 'Cost of motor vehicles', 'investing', 1, 1, '2026-08-02 18:07:33', '2026-08-02 18:07:33'),
(14, '1515', 'Motor Vehicles — acc. dep.', 'asset', 'credit', 'Accumulated depreciation on motor vehicles', NULL, 1, 1, '2026-08-02 18:07:33', '2026-08-02 18:07:33'),
(15, '1520', 'Furniture and Fittings — cost', 'asset', 'debit', 'Cost of furniture and fittings', 'investing', 1, 1, '2026-08-02 18:07:33', '2026-08-02 18:07:33'),
(16, '1525', 'Furniture and Fittings — acc. dep.', 'asset', 'credit', 'Accumulated depreciation on furniture and fittings', NULL, 1, 1, '2026-08-02 18:07:33', '2026-08-02 18:07:33'),
(17, '1530', 'Office Equipment — cost', 'asset', 'debit', 'Cost of office equipment', 'investing', 1, 1, '2026-08-02 18:07:33', '2026-08-02 18:07:33'),
(18, '1535', 'Office Equipment — acc. dep.', 'asset', 'credit', 'Accumulated depreciation on office equipment', NULL, 1, 1, '2026-08-02 18:07:33', '2026-08-02 18:07:33'),
(19, '1540', 'Computer Equipment — cost', 'asset', 'debit', 'Cost of computer equipment', 'investing', 1, 1, '2026-08-02 18:07:33', '2026-08-02 18:07:33'),
(20, '1545', 'Computer Equipment — acc. dep.', 'asset', 'credit', 'Accumulated depreciation on computer equipment', NULL, 1, 1, '2026-08-02 18:07:33', '2026-08-02 18:07:33'),
(21, '1590', 'Other Assets — cost', 'asset', 'debit', 'Cost of other fixed assets', 'investing', 1, 1, '2026-08-02 18:07:33', '2026-08-02 18:07:33'),
(22, '1595', 'Other Assets — acc. dep.', 'asset', 'credit', 'Accumulated depreciation on other fixed assets', NULL, 1, 1, '2026-08-02 18:07:33', '2026-08-02 18:07:33'),
(23, '1900', 'Other Assets', 'asset', 'debit', 'Miscellaneous assets not otherwise classified', 'operating', 0, 1, '2026-08-02 18:07:33', '2026-08-02 18:07:33'),
(24, '2000', 'Member Savings Deposits', 'liability', 'credit', 'Control account — total owed to members across all savings accounts (subsidiary ledger: savings_account)', 'operating', 1, 1, '2026-08-02 18:07:33', '2026-08-02 18:07:33'),
(25, '2900', 'VAT Payable', 'liability', 'credit', 'Output VAT collected on taxable fees, owed to BURS', 'operating', 1, 1, '2026-08-02 18:07:33', '2026-08-02 18:07:33'),
(26, '2950', 'Other Liabilities', 'liability', 'credit', 'Miscellaneous liabilities not otherwise classified', 'operating', 0, 1, '2026-08-02 18:07:33', '2026-08-02 18:07:33'),
(27, '2120', 'Staff Claims Payable', 'liability', 'credit', 'Control account — approved staff reimbursement claims not yet paid (subsidiary ledger: staff_claim)', 'operating', 1, 1, '2026-08-02 18:07:33', '2026-08-02 18:07:33'),
(28, '2100', 'Accounts Payable', 'liability', 'credit', 'Control account — approved supplier invoices not yet paid (subsidiary ledger: supplier_invoice)', 'operating', 1, 1, '2026-08-02 18:07:33', '2026-08-02 18:07:33'),
(29, '2960', 'Unallocated Remittances', 'liability', 'credit', 'Employer remittances received but not yet allocated to members — the Society holds the money but does not yet know whose it is', 'operating', 1, 1, '2026-08-02 18:07:33', '2026-08-02 18:07:33'),
(30, '3000', 'Accumulated Surplus', 'equity', 'credit', 'Retained earnings / accumulated surplus brought forward', 'financing', 1, 1, '2026-08-02 18:07:33', '2026-08-02 18:07:33'),
(31, '4000', 'Interest Income - Loans', 'income', 'credit', 'Interest earned on loan repayments (cash basis)', 'operating', 1, 1, '2026-08-02 18:07:33', '2026-08-02 18:07:33'),
(32, '4100', 'Fee Income', 'income', 'credit', 'Application, processing and service fees (net of VAT)', 'operating', 1, 1, '2026-08-02 18:07:33', '2026-08-02 18:07:33'),
(33, '4200', 'Funeral Premium Income', 'income', 'credit', 'Group funeral cover premiums collected from members', 'operating', 1, 1, '2026-08-02 18:07:33', '2026-08-02 18:07:33'),
(34, '4300', 'Penalty Income', 'income', 'credit', 'Late-payment penalty charges collected', 'operating', 1, 1, '2026-08-02 18:07:33', '2026-08-02 18:07:33'),
(35, '4900', 'Other Income', 'income', 'credit', 'Miscellaneous income not otherwise classified', 'operating', 0, 1, '2026-08-02 18:07:33', '2026-08-02 18:07:33'),
(36, '5000', 'Interest Expense - Savings', 'expense', 'debit', 'Interest credited to member savings accounts', 'operating', 1, 1, '2026-08-02 18:07:33', '2026-08-02 18:07:33'),
(37, '5100', 'Funeral Claims Expense', 'expense', 'debit', 'Funeral cover claims paid out to beneficiaries', 'operating', 1, 1, '2026-08-02 18:07:33', '2026-08-02 18:07:33'),
(38, '5200', 'Bad Debt Expense', 'expense', 'debit', 'Loan principal written off as uncollectable', 'operating', 1, 1, '2026-08-02 18:07:33', '2026-08-02 18:07:33'),
(39, '5400', 'Depreciation', 'expense', 'debit', 'Depreciation charged on fixed assets', NULL, 1, 1, '2026-08-02 18:07:33', '2026-08-02 18:07:33'),
(40, '5450', 'Loss on Disposal', 'expense', 'debit', 'Shortfall where an asset sold for less than its written-down value', 'operating', 1, 1, '2026-08-02 18:07:33', '2026-08-02 18:07:33'),
(41, '4950', 'Gain on Disposal', 'income', 'credit', 'Excess where an asset sold for more than its written-down value', 'operating', 1, 1, '2026-08-02 18:07:33', '2026-08-02 18:07:33'),
(42, '5900', 'Operating Expenses', 'expense', 'debit', 'General operating expenses (rent, salaries, utilities, etc.)', 'operating', 0, 1, '2026-08-02 18:07:33', '2026-08-02 18:07:33');

-- --------------------------------------------------------

--
-- Table structure for table `imprest_fund`
--

CREATE TABLE `imprest_fund` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(120) NOT NULL,
  `custodian_id` bigint(20) UNSIGNED NOT NULL,
  `float_amount` decimal(15,2) NOT NULL,
  `balance` decimal(15,2) NOT NULL DEFAULT 0.00,
  `status` enum('active','closed') NOT NULL DEFAULT 'active',
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `created_by` bigint(20) UNSIGNED DEFAULT NULL,
  `updated_by` bigint(20) UNSIGNED DEFAULT NULL,
  `deleted_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `imprest_movement`
--

CREATE TABLE `imprest_movement` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `fund_id` bigint(20) UNSIGNED NOT NULL,
  `movement_type` enum('establish','voucher','claim_payment','replenish','return') NOT NULL,
  `reference` varchar(24) DEFAULT NULL,
  `expense_account_code` varchar(10) DEFAULT NULL,
  `description` varchar(255) NOT NULL,
  `amount` decimal(15,2) NOT NULL,
  `journal_entry_id` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `created_by` bigint(20) UNSIGNED DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `job_application`
--

CREATE TABLE `job_application` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `vacancy_id` bigint(20) UNSIGNED NOT NULL,
  `applicant_name` varchar(160) NOT NULL,
  `email` varchar(150) NOT NULL,
  `phone` varchar(30) DEFAULT NULL,
  `national_id` varchar(20) DEFAULT NULL,
  `cv_path` varchar(255) DEFAULT NULL,
  `cover_note` text DEFAULT NULL,
  `status` enum('received','shortlisted','interviewed','offered','rejected','withdrawn') NOT NULL DEFAULT 'received',
  `submitted_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `journal_entry`
--

CREATE TABLE `journal_entry` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `entry_no` varchar(24) NOT NULL,
  `entry_date` date NOT NULL,
  `description` varchar(255) NOT NULL,
  `source_type` varchar(60) DEFAULT NULL,
  `source_id` bigint(20) UNSIGNED DEFAULT NULL,
  `status` enum('draft','posted','reversed') NOT NULL DEFAULT 'posted',
  `reverses_entry_id` bigint(20) UNSIGNED DEFAULT NULL,
  `created_by` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `journal_entry`
--

INSERT INTO `journal_entry` (`id`, `entry_no`, `entry_date`, `description`, `source_type`, `source_id`, `status`, `reverses_entry_id`, `created_by`, `created_at`) VALUES
(1, 'JE00000001', '2026-07-26', 'Opening balance — Operating Account', 'bank_account', 1, 'posted', NULL, 1, '2026-08-02 18:07:33');

-- --------------------------------------------------------

--
-- Table structure for table `journal_line`
--

CREATE TABLE `journal_line` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `journal_entry_id` bigint(20) UNSIGNED NOT NULL,
  `account_id` bigint(20) UNSIGNED NOT NULL,
  `debit` decimal(15,2) NOT NULL DEFAULT 0.00,
  `credit` decimal(15,2) NOT NULL DEFAULT 0.00,
  `description` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `journal_line`
--

INSERT INTO `journal_line` (`id`, `journal_entry_id`, `account_id`, `debit`, `credit`, `description`) VALUES
(1, 1, 6, 1000000.00, 0.00, 'Balance on hand at 2026-07-26'),
(2, 1, 30, 0.00, 1000000.00, 'Opening balance, Operating Account');

-- --------------------------------------------------------

--
-- Table structure for table `leave_application`
--

CREATE TABLE `leave_application` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `reference` varchar(24) NOT NULL,
  `staff_user_id` bigint(20) UNSIGNED NOT NULL,
  `leave_type_id` bigint(20) UNSIGNED NOT NULL,
  `start_date` date NOT NULL,
  `end_date` date NOT NULL,
  `days` decimal(6,2) NOT NULL,
  `reason` varchar(500) DEFAULT NULL,
  `status` enum('submitted','approved','rejected','cancelled') NOT NULL DEFAULT 'submitted',
  `decided_by` bigint(20) UNSIGNED DEFAULT NULL,
  `decided_at` datetime DEFAULT NULL,
  `decision_notes` varchar(500) DEFAULT NULL,
  `override_reason` varchar(500) DEFAULT NULL,
  `override_by` bigint(20) UNSIGNED DEFAULT NULL,
  `override_at` datetime DEFAULT NULL,
  `created_by` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `leave_balance`
--

CREATE TABLE `leave_balance` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `staff_user_id` bigint(20) UNSIGNED NOT NULL,
  `leave_type_id` bigint(20) UNSIGNED NOT NULL,
  `period_year` smallint(5) UNSIGNED NOT NULL,
  `entitled_days` decimal(6,2) NOT NULL DEFAULT 0.00,
  `carried_over` decimal(6,2) NOT NULL DEFAULT 0.00,
  `taken_days` decimal(6,2) NOT NULL DEFAULT 0.00,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `leave_type`
--

CREATE TABLE `leave_type` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `code` varchar(40) NOT NULL,
  `name` varchar(120) NOT NULL,
  `days_per_year` decimal(6,2) NOT NULL DEFAULT 0.00,
  `is_paid` tinyint(1) NOT NULL DEFAULT 1,
  `max_carry_over` decimal(6,2) NOT NULL DEFAULT 0.00,
  `requires_document` tinyint(1) NOT NULL DEFAULT 0,
  `is_statutory_minimum` tinyint(1) NOT NULL DEFAULT 0,
  `status` enum('active','inactive') NOT NULL DEFAULT 'active',
  `display_order` int(10) UNSIGNED NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `leave_type`
--

INSERT INTO `leave_type` (`id`, `code`, `name`, `days_per_year`, `is_paid`, `max_carry_over`, `requires_document`, `is_statutory_minimum`, `status`, `display_order`) VALUES
(1, 'annual', 'Annual Leave', 15.00, 1, 5.00, 0, 1, 'active', 1),
(2, 'sick', 'Sick Leave', 14.00, 1, 0.00, 1, 0, 'active', 2),
(3, 'maternity', 'Maternity Leave', 84.00, 1, 0.00, 1, 0, 'active', 3),
(4, 'paternity', 'Paternity Leave', 5.00, 1, 0.00, 0, 0, 'active', 4),
(5, 'compassionate', 'Compassionate Leave', 5.00, 1, 0.00, 0, 0, 'active', 5),
(6, 'unpaid', 'Unpaid Leave', 0.00, 0, 0.00, 0, 0, 'active', 6);

-- --------------------------------------------------------

--
-- Table structure for table `loan`
--

CREATE TABLE `loan` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `loan_no` varchar(24) NOT NULL,
  `application_id` bigint(20) UNSIGNED DEFAULT NULL,
  `member_id` bigint(20) UNSIGNED NOT NULL,
  `product_id` bigint(20) UNSIGNED NOT NULL,
  `principal_amount` decimal(15,2) NOT NULL,
  `interest_rate` decimal(7,4) NOT NULL,
  `rate_period` enum('annual','monthly') NOT NULL DEFAULT 'annual',
  `interest_method` enum('reducing','flat') NOT NULL DEFAULT 'reducing',
  `term_months` int(10) UNSIGNED NOT NULL,
  `installment_amount` decimal(15,2) NOT NULL DEFAULT 0.00,
  `total_interest` decimal(15,2) NOT NULL DEFAULT 0.00,
  `total_payable` decimal(15,2) NOT NULL DEFAULT 0.00,
  `disbursed_amount` decimal(15,2) NOT NULL DEFAULT 0.00,
  `disbursement_date` date DEFAULT NULL,
  `first_repayment_date` date DEFAULT NULL,
  `maturity_date` date DEFAULT NULL,
  `outstanding_balance` decimal(15,2) NOT NULL DEFAULT 0.00,
  `arrears_amount` decimal(15,2) NOT NULL DEFAULT 0.00,
  `arrears_days` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `penalty_accrued` decimal(15,2) NOT NULL DEFAULT 0.00,
  `written_off_amount` decimal(15,2) NOT NULL DEFAULT 0.00,
  `written_off_at` datetime DEFAULT NULL,
  `written_off_by` bigint(20) UNSIGNED DEFAULT NULL,
  `status` enum('pending_disbursement','active','in_arrears','settled','written_off','restructured','closed') NOT NULL DEFAULT 'pending_disbursement',
  `closed_date` date DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `created_by` bigint(20) UNSIGNED DEFAULT NULL,
  `updated_by` bigint(20) UNSIGNED DEFAULT NULL,
  `deleted_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `loan_application`
--

CREATE TABLE `loan_application` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `application_no` varchar(24) NOT NULL,
  `member_id` bigint(20) UNSIGNED NOT NULL,
  `product_id` bigint(20) UNSIGNED NOT NULL,
  `amount_requested` decimal(15,2) NOT NULL,
  `term_months` int(10) UNSIGNED NOT NULL,
  `interest_method` enum('reducing','flat') NOT NULL DEFAULT 'reducing',
  `purpose` varchar(255) DEFAULT NULL,
  `monthly_repayment_estimate` decimal(15,2) DEFAULT NULL,
  `status` enum('draft','submitted','under_review','approved','rejected','disbursed','withdrawn','cancelled') NOT NULL DEFAULT 'draft',
  `submitted_at` datetime DEFAULT NULL,
  `decided_at` datetime DEFAULT NULL,
  `decided_by` bigint(20) UNSIGNED DEFAULT NULL,
  `decision_notes` varchar(500) DEFAULT NULL,
  `rejection_reason` varchar(255) DEFAULT NULL,
  `limit_override_reason` varchar(500) DEFAULT NULL,
  `limit_override_by` bigint(20) UNSIGNED DEFAULT NULL,
  `limit_override_at` datetime DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `created_by` bigint(20) UNSIGNED DEFAULT NULL,
  `updated_by` bigint(20) UNSIGNED DEFAULT NULL,
  `deleted_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `loan_application`
--

INSERT INTO `loan_application` (`id`, `application_no`, `member_id`, `product_id`, `amount_requested`, `term_months`, `interest_method`, `purpose`, `monthly_repayment_estimate`, `status`, `submitted_at`, `decided_at`, `decided_by`, `decision_notes`, `rejection_reason`, `limit_override_reason`, `limit_override_by`, `limit_override_at`, `created_at`, `updated_at`, `created_by`, `updated_by`, `deleted_at`) VALUES
(1, 'LAP000001', 1, 1, 50000.00, 24, 'reducing', 'Home improvement', NULL, 'submitted', '2026-08-03 00:27:59', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-08-03 00:27:59', '2026-08-03 00:27:59', 1, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `loan_collateral`
--

CREATE TABLE `loan_collateral` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `loan_id` bigint(20) UNSIGNED NOT NULL,
  `type` enum('savings','asset','guarantor') NOT NULL DEFAULT 'savings',
  `savings_account_id` bigint(20) UNSIGNED DEFAULT NULL,
  `description` varchar(255) DEFAULT NULL,
  `pledged_value` decimal(15,2) NOT NULL DEFAULT 0.00,
  `status` enum('pledged','released') NOT NULL DEFAULT 'pledged',
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `loan_guarantor`
--

CREATE TABLE `loan_guarantor` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `application_id` bigint(20) UNSIGNED NOT NULL,
  `guarantor_member_id` bigint(20) UNSIGNED DEFAULT NULL,
  `full_name` varchar(160) NOT NULL,
  `national_id` varchar(20) DEFAULT NULL,
  `relationship` varchar(60) DEFAULT NULL,
  `amount_guaranteed` decimal(15,2) NOT NULL DEFAULT 0.00,
  `status` enum('pending','accepted','declined','released') NOT NULL DEFAULT 'pending',
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `loan_product`
--

CREATE TABLE `loan_product` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `code` varchar(40) NOT NULL,
  `name` varchar(120) NOT NULL,
  `description` text DEFAULT NULL,
  `min_amount` decimal(15,2) NOT NULL DEFAULT 0.00,
  `max_amount` decimal(15,2) NOT NULL,
  `min_term_months` int(10) UNSIGNED NOT NULL DEFAULT 1,
  `max_term_months` int(10) UNSIGNED NOT NULL,
  `interest_rate` decimal(7,4) NOT NULL,
  `rate_period` enum('annual','monthly') NOT NULL DEFAULT 'annual',
  `interest_method` enum('reducing','flat') NOT NULL DEFAULT 'reducing',
  `lending_ratio` decimal(5,2) NOT NULL DEFAULT 5.00,
  `requires_collateral` tinyint(1) NOT NULL DEFAULT 1,
  `guarantors_required` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `direct_debit_required` tinyint(1) NOT NULL DEFAULT 0,
  `notes` varchar(500) DEFAULT NULL,
  `status` enum('active','inactive') NOT NULL DEFAULT 'active',
  `display_order` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `application_fee` decimal(15,2) NOT NULL DEFAULT 0.00,
  `application_fee_is_percent` tinyint(1) NOT NULL DEFAULT 0,
  `penalty_charge_rate` decimal(7,4) NOT NULL DEFAULT 0.0000,
  `grace_period_days` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `days_past_due_npa_threshold` int(10) UNSIGNED NOT NULL DEFAULT 90,
  `auto_write_off_amount` decimal(15,2) NOT NULL DEFAULT 0.00,
  `moratorium_type` enum('none','emi','interest') NOT NULL DEFAULT 'none',
  `moratorium_tenure_months` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `tagline` varchar(140) DEFAULT NULL,
  `name_sub` varchar(80) DEFAULT NULL,
  `long_description` text DEFAULT NULL,
  `ledger` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`ledger`)),
  `highlights_title` varchar(60) DEFAULT NULL,
  `highlights` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`highlights`)),
  `cta_title` varchar(120) DEFAULT NULL,
  `cta_body` varchar(500) DEFAULT NULL,
  `cta_button` varchar(60) DEFAULT NULL,
  `cta_link` varchar(120) DEFAULT NULL,
  `is_published` tinyint(1) NOT NULL DEFAULT 0,
  `catalogue_id` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `created_by` bigint(20) UNSIGNED DEFAULT NULL,
  `updated_by` bigint(20) UNSIGNED DEFAULT NULL,
  `deleted_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `loan_product`
--

INSERT INTO `loan_product` (`id`, `code`, `name`, `description`, `min_amount`, `max_amount`, `min_term_months`, `max_term_months`, `interest_rate`, `rate_period`, `interest_method`, `lending_ratio`, `requires_collateral`, `guarantors_required`, `direct_debit_required`, `notes`, `status`, `display_order`, `application_fee`, `application_fee_is_percent`, `penalty_charge_rate`, `grace_period_days`, `days_past_due_npa_threshold`, `auto_write_off_amount`, `moratorium_type`, `moratorium_tenure_months`, `tagline`, `name_sub`, `long_description`, `ledger`, `highlights_title`, `highlights`, `cta_title`, `cta_body`, `cta_button`, `cta_link`, `is_published`, `catalogue_id`, `created_at`, `updated_at`, `created_by`, `updated_by`, `deleted_at`) VALUES
(1, 'makgonatsotlhe', 'Makgonatsotlhe (Ordinary)', 'The main loan — up to P600,000 over ten years. Interest is 11% a year on a reducing balance, and you may borrow up to five times your Ordinary Savings.', 0.00, 600000.00, 1, 120, 11.0000, 'annual', 'reducing', 5.00, 1, 0, 0, 'Assessed on Tuesdays only. Maximum loan is 5x the member\'s Ordinary Savings balance.', 'active', 1, 0.00, 0, 0.0000, 0, 90, 0.00, 'none', 0, 'Up to P 600,000 · 10 years', '(Ordinary Loan)', 'The Society\'s flagship long-term loan product — ideal for major purchases, home improvements or significant life expenses. The highest borrowing limit available, repayable over up to ten years.', '[{\"label\":\"Maximum loan\",\"value\":\"P 600,000.00\",\"highlight\":false},{\"label\":\"Maximum term\",\"value\":\"10 years (120 months)\",\"highlight\":false},{\"label\":\"Interest rate\",\"value\":\"11% p.a. (reducing balance)\",\"highlight\":true},{\"label\":\"Lending ratio\",\"value\":\"Up to 5× Ordinary Savings\",\"highlight\":false},{\"label\":\"Assessment day\",\"value\":\"Tuesdays only\",\"highlight\":false},{\"label\":\"Repayment method\",\"value\":\"Payroll deduction\",\"highlight\":false}]', 'Key details', '[\"Largest loan available — up to P 600,000\",\"Longest repayment term — up to 10 years\",\"Competitive 11% p.a. reducing balance rate\",\"Applications assessed every Tuesday\",\"Repaid via automatic payroll deduction\"]', 'Apply for this loan', 'Download the loan application form and bring it to the office by Monday for Tuesday assessment.', 'Get loan form', 'forms#loans', 1, 6, '2026-08-02 18:07:33', '2026-08-02 20:57:10', NULL, NULL, NULL),
(2, 'lemepe', 'Lemepe (Quick)', 'A quick loan processed within 24 hours, up to P100,000 over five years. Interest is 12% a year on a reducing balance.', 0.00, 100000.00, 1, 60, 12.0000, 'annual', 'reducing', 5.00, 1, 0, 0, '24-hour processing. Maximum loan is 5x the member\'s Ordinary Savings balance.', 'active', 2, 0.00, 0, 0.0000, 0, 90, 0.00, 'none', 0, '24-hour processing', '(Quick Loan)', 'When you need funds quickly, Lemepe delivers. Applications are processed within 24 hours — making it the Society\'s fastest loan product for urgent but planned expenses.', '[{\"label\":\"Maximum loan\",\"value\":\"P 100,000.00\",\"highlight\":false},{\"label\":\"Maximum term\",\"value\":\"5 years (60 months)\",\"highlight\":false},{\"label\":\"Interest rate\",\"value\":\"12% p.a. (reducing balance)\",\"highlight\":true},{\"label\":\"Lending ratio\",\"value\":\"Up to 5× Ordinary Savings\",\"highlight\":false},{\"label\":\"Processing time\",\"value\":\"24 hours\",\"highlight\":false},{\"label\":\"Repayment method\",\"value\":\"Payroll deduction\",\"highlight\":false}]', 'Key details', '[\"Processed within 24 hours of application\",\"Borrow up to P 100,000\",\"Repay over up to 5 years\",\"Subject to 1:5 lending ratio on Ordinary Savings\"]', 'Apply for Lemepe', 'Download the loan application form. Processing takes just 24 hours.', 'Get loan form', 'forms#loans', 1, 7, '2026-08-02 18:07:33', '2026-08-02 20:57:10', NULL, NULL, NULL),
(3, 'thabatshwane', 'Thaba Tshwane (Emergency)', 'Emergency borrowing of up to P50,000, sized to what you can afford to repay. Interest is 11% a year over up to five years.', 0.00, 50000.00, 1, 60, 11.0000, 'annual', 'reducing', 5.00, 1, 0, 0, 'Amount based on ability to pay.', 'active', 3, 0.00, 0, 0.0000, 0, 90, 0.00, 'none', 0, 'Emergency · Ability to pay', '(Emergency Loan)', 'Designed for genuine emergencies — medical expenses, urgent repairs or unexpected costs. Assessed on the member\'s ability to repay rather than strictly on savings balance, offering flexibility when you need it most.', '[{\"label\":\"Maximum loan\",\"value\":\"P 50,000.00\",\"highlight\":false},{\"label\":\"Maximum term\",\"value\":\"5 years (60 months)\",\"highlight\":false},{\"label\":\"Interest rate\",\"value\":\"11% p.a. (reducing balance)\",\"highlight\":true},{\"label\":\"Assessment basis\",\"value\":\"Ability to pay\",\"highlight\":false},{\"label\":\"Type\",\"value\":\"Emergency expenses\",\"highlight\":false},{\"label\":\"Repayment method\",\"value\":\"Payroll deduction\",\"highlight\":false}]', 'Key details', '[\"For genuine emergency expenses\",\"Assessed on ability to repay — not just savings balance\",\"Borrow up to P 50,000\",\"Same competitive 11% p.a. rate as Makgonatsotlhe\"]', 'Apply for Thaba Tshwane', 'Contact us or visit the office to discuss your emergency loan application.', 'Contact us', 'contact', 1, 8, '2026-08-02 18:07:33', '2026-08-02 20:57:10', NULL, NULL, NULL),
(4, 'monana', 'Monana', 'A once-off loan of up to P60,000 at 9% a year, for members aged 40 and under. Repayable over up to five years.', 0.00, 60000.00, 1, 60, 9.0000, 'annual', 'reducing', 5.00, 1, 0, 0, 'Once-off loan. Age limit: 40 years.', 'active', 4, 0.00, 0, 0.0000, 0, 90, 0.00, 'none', 0, 'Once-off · Age ≤ 40', NULL, 'A specially designed once-off loan for younger members up to the age of 40. Offered at one of the Society\'s lowest interest rates, Monana is designed to give younger members a meaningful head-start on major life goals.', '[{\"label\":\"Maximum loan\",\"value\":\"P 60,000.00\",\"highlight\":false},{\"label\":\"Maximum term\",\"value\":\"5 years (60 months)\",\"highlight\":false},{\"label\":\"Interest rate\",\"value\":\"9% p.a. (reducing balance)\",\"highlight\":true},{\"label\":\"Eligibility\",\"value\":\"Members aged 40 and under\",\"highlight\":false},{\"label\":\"Frequency\",\"value\":\"Once-off per member\",\"highlight\":false},{\"label\":\"Repayment method\",\"value\":\"Payroll deduction\",\"highlight\":false}]', 'Key details', '[\"Low 9% p.a. rate — among the Society\'s best\",\"Borrow up to P 60,000\",\"Available once per member lifetime\",\"Must be 40 years or younger at time of application\"]', 'Apply for Monana', 'This once-off loan is available to qualifying members aged 40 and under.', 'Get loan form', 'forms#loans', 1, 9, '2026-08-02 18:07:33', '2026-08-02 20:57:10', NULL, NULL, NULL),
(5, 'goledzwa', 'Goledzwa', 'A seasonal loan of up to P15,000, available October to March only. Repayable within twelve months at 9% a year.', 0.00, 15000.00, 1, 12, 9.0000, 'annual', 'reducing', 5.00, 1, 0, 0, 'Available October to March only.', 'active', 5, 0.00, 0, 0.0000, 0, 90, 0.00, 'none', 0, 'Seasonal · Oct – Mar only', NULL, 'A seasonal loan offered between October and March each year — timed to help members manage increased costs during the school year start and festive season. Available for a limited window each year, so plan ahead.', '[{\"label\":\"Maximum loan\",\"value\":\"P 15,000.00\",\"highlight\":false},{\"label\":\"Maximum term\",\"value\":\"12 months\",\"highlight\":false},{\"label\":\"Interest rate\",\"value\":\"9% p.a. (reducing balance)\",\"highlight\":true},{\"label\":\"Availability\",\"value\":\"October – March only\",\"highlight\":false},{\"label\":\"Repayment method\",\"value\":\"Payroll deduction\",\"highlight\":false},{\"label\":\"Account required\",\"value\":\"Active Ordinary Savings\",\"highlight\":false}]', 'Key details', '[\"Low 9% p.a. rate — same as Monana\",\"Short 12-month repayment term\",\"Available October to March only — apply early\",\"Ideal for school fees, festive costs and year-start expenses\"]', 'Apply for Goledzwa', 'Available October to March. Download the form and apply before the window closes.', 'Get loan form', 'forms#loans', 1, 10, '2026-08-02 18:07:33', '2026-08-02 20:57:10', NULL, NULL, NULL),
(6, 'pettycash', 'Petty Cash (Instant Funds)', 'Instant funds of up to P5,000 over six months, repaid by direct debit. A flat 8.5% a month, with no collateral required.', 0.00, 5000.00, 1, 6, 8.5000, 'monthly', 'flat', 5.00, 0, 0, 1, 'Monthly flat rate of 8.5%. Direct debit required. Default suspends account access for 3 months.', 'active', 6, 0.00, 0, 0.0000, 0, 90, 0.00, 'none', 0, 'Instant · Up to P 5,000', '(Instant Funds)', 'Fast, small-amount cash for day-to-day needs. The Petty Cash loan is the Society\'s quickest and smallest product — repaid over up to six months via direct debit. Note that this product uses a monthly flat rate, not a reducing balance.', '[{\"label\":\"Maximum loan\",\"value\":\"P 5,000.00\",\"highlight\":false},{\"label\":\"Maximum term\",\"value\":\"6 months\",\"highlight\":false},{\"label\":\"Interest rate\",\"value\":\"8.5% per month (flat rate)\",\"highlight\":true},{\"label\":\"Interest method\",\"value\":\"Flat rate (not reducing balance)\",\"highlight\":false},{\"label\":\"Repayment method\",\"value\":\"Direct debit\",\"highlight\":false},{\"label\":\"Default consequence\",\"value\":\"Account suspended for 3 months\",\"highlight\":false}]', 'Key details', '[\"Fastest access to funds — instant processing\",\"Borrow up to P 5,000 for short-term needs\",\"Repay over up to 6 months via direct debit\",\"Important: 8.5% is a monthly flat rate — the total interest is higher than a reducing-balance product\",\"Default results in 3-month suspension of account access\"]', 'Apply for Petty Cash', 'Quick access to up to P 5,000. Direct debit repayment required.', 'Get loan form', 'forms#loans', 1, 11, '2026-08-02 18:07:33', '2026-08-02 20:57:10', NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `loan_repayment`
--

CREATE TABLE `loan_repayment` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `receipt_no` varchar(30) NOT NULL,
  `loan_id` bigint(20) UNSIGNED NOT NULL,
  `schedule_id` bigint(20) UNSIGNED DEFAULT NULL,
  `amount` decimal(15,2) NOT NULL,
  `principal_component` decimal(15,2) NOT NULL DEFAULT 0.00,
  `interest_component` decimal(15,2) NOT NULL DEFAULT 0.00,
  `penalty_component` decimal(15,2) NOT NULL DEFAULT 0.00,
  `payment_date` date NOT NULL,
  `value_date` date NOT NULL,
  `channel` enum('cash','stop_order','eft','payroll','direct_debit','transfer') NOT NULL DEFAULT 'stop_order',
  `reference` varchar(80) DEFAULT NULL,
  `status` enum('posted','reversed') NOT NULL DEFAULT 'posted',
  `reverses_id` bigint(20) UNSIGNED DEFAULT NULL,
  `posted_by` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `loan_repayment_schedule`
--

CREATE TABLE `loan_repayment_schedule` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `loan_id` bigint(20) UNSIGNED NOT NULL,
  `installment_no` int(10) UNSIGNED NOT NULL,
  `due_date` date NOT NULL,
  `opening_balance` decimal(15,2) NOT NULL DEFAULT 0.00,
  `principal_due` decimal(15,2) NOT NULL DEFAULT 0.00,
  `interest_due` decimal(15,2) NOT NULL DEFAULT 0.00,
  `total_due` decimal(15,2) NOT NULL DEFAULT 0.00,
  `principal_paid` decimal(15,2) NOT NULL DEFAULT 0.00,
  `interest_paid` decimal(15,2) NOT NULL DEFAULT 0.00,
  `closing_balance` decimal(15,2) NOT NULL DEFAULT 0.00,
  `status` enum('pending','partial','paid','overdue','waived') NOT NULL DEFAULT 'pending',
  `paid_date` date DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `member`
--

CREATE TABLE `member` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `membership_no` varchar(20) NOT NULL,
  `citizenship` enum('citizen','non_citizen') NOT NULL DEFAULT 'citizen',
  `national_id` varchar(20) DEFAULT NULL,
  `passport_number` varchar(20) DEFAULT NULL,
  `title` varchar(10) DEFAULT NULL,
  `first_name` varchar(80) NOT NULL,
  `middle_name` varchar(80) DEFAULT NULL,
  `last_name` varchar(80) NOT NULL,
  `gender` enum('male','female','other') DEFAULT NULL,
  `date_of_birth` date DEFAULT NULL,
  `nationality` varchar(60) DEFAULT 'Motswana',
  `marital_status` enum('single','married','divorced','widowed') DEFAULT NULL,
  `place_of_birth` varchar(120) DEFAULT NULL,
  `id_expiry_date` date DEFAULT NULL,
  `join_date` date NOT NULL,
  `status` enum('prospect','active','dormant','suspended','exited','deceased') NOT NULL DEFAULT 'prospect',
  `exit_date` date DEFAULT NULL,
  `exit_reason` varchar(255) DEFAULT NULL,
  `photo_path` varchar(255) DEFAULT NULL,
  `approved_by` bigint(20) UNSIGNED DEFAULT NULL,
  `approved_at` datetime DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `created_by` bigint(20) UNSIGNED DEFAULT NULL,
  `updated_by` bigint(20) UNSIGNED DEFAULT NULL,
  `deleted_at` datetime DEFAULT NULL
) ;

--
-- Dumping data for table `member`
--

INSERT INTO `member` (`id`, `membership_no`, `citizenship`, `national_id`, `passport_number`, `title`, `first_name`, `middle_name`, `last_name`, `gender`, `date_of_birth`, `nationality`, `marital_status`, `place_of_birth`, `id_expiry_date`, `join_date`, `status`, `exit_date`, `exit_reason`, `photo_path`, `approved_by`, `approved_at`, `created_at`, `updated_at`, `created_by`, `updated_by`, `deleted_at`) VALUES
(1, 'MEM000001', 'citizen', '000000000TEST', NULL, NULL, 'Test', NULL, 'Member', 'female', '1990-01-01', 'Motswana', NULL, NULL, NULL, '2026-08-02', 'active', NULL, NULL, NULL, NULL, NULL, '2026-08-02 21:56:00', '2026-08-02 21:56:00', 1, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `member_address`
--

CREATE TABLE `member_address` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `member_id` bigint(20) UNSIGNED NOT NULL,
  `plot_number` varchar(40) DEFAULT NULL,
  `ward` varchar(80) DEFAULT NULL,
  `village_or_town` varchar(80) DEFAULT NULL,
  `district` varchar(80) DEFAULT NULL,
  `physical_address_line2` varchar(255) DEFAULT NULL,
  `postal_address` varchar(255) DEFAULT NULL,
  `postal_city` varchar(80) DEFAULT NULL,
  `country` varchar(60) NOT NULL DEFAULT 'Botswana',
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `member_contact`
--

CREATE TABLE `member_contact` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `member_id` bigint(20) UNSIGNED NOT NULL,
  `primary_email` varchar(150) DEFAULT NULL,
  `secondary_email` varchar(150) DEFAULT NULL,
  `primary_phone` varchar(30) DEFAULT NULL,
  `secondary_phone` varchar(30) DEFAULT NULL,
  `preferred_channel` enum('email','sms') DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `member_employment`
--

CREATE TABLE `member_employment` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `member_id` bigint(20) UNSIGNED NOT NULL,
  `employer_id` bigint(20) UNSIGNED DEFAULT NULL,
  `employment_type` enum('permanent','contract','self_employed','unemployed','retired') DEFAULT NULL,
  `job_title` varchar(120) DEFAULT NULL,
  `employee_no` varchar(40) DEFAULT NULL,
  `department` varchar(120) DEFAULT NULL,
  `employment_start_date` date DEFAULT NULL,
  `monthly_income` decimal(15,2) DEFAULT NULL,
  `monthly_savings_deduction` decimal(15,2) NOT NULL DEFAULT 0.00,
  `work_phone` varchar(30) DEFAULT NULL,
  `work_email` varchar(150) DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `member_identity_document`
--

CREATE TABLE `member_identity_document` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `member_id` bigint(20) UNSIGNED NOT NULL,
  `doc_type` enum('national_id','passport','drivers_license','birth_certificate') NOT NULL,
  `doc_number` varchar(30) NOT NULL,
  `issuing_country` varchar(60) DEFAULT 'Botswana',
  `issue_date` date DEFAULT NULL,
  `expiry_date` date DEFAULT NULL,
  `status` enum('current','expired','superseded','lost') NOT NULL DEFAULT 'current',
  `notes` varchar(255) DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `created_by` bigint(20) UNSIGNED DEFAULT NULL,
  `updated_by` bigint(20) UNSIGNED DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `member_nominee`
--

CREATE TABLE `member_nominee` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `member_id` bigint(20) UNSIGNED NOT NULL,
  `full_name` varchar(160) NOT NULL,
  `relationship` varchar(60) DEFAULT NULL,
  `national_id` varchar(20) DEFAULT NULL,
  `phone` varchar(30) DEFAULT NULL,
  `allocation_percent` decimal(5,2) NOT NULL DEFAULT 0.00,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ;

-- --------------------------------------------------------

--
-- Table structure for table `member_portal_account`
--

CREATE TABLE `member_portal_account` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `member_id` bigint(20) UNSIGNED NOT NULL,
  `username` varchar(30) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `email_verified` tinyint(1) NOT NULL DEFAULT 0,
  `status` enum('active','locked','disabled') NOT NULL DEFAULT 'active',
  `failed_attempts` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `locked_until` datetime DEFAULT NULL,
  `last_login_at` datetime DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `member_portal_account`
--

INSERT INTO `member_portal_account` (`id`, `member_id`, `username`, `password_hash`, `email_verified`, `status`, `failed_attempts`, `locked_until`, `last_login_at`, `created_at`, `updated_at`) VALUES
(1, 1, 'MEM000001', '$2y$10$VnyDk/lS2O2VY4sBjD6n2.E/fBQL6n8wXt.6kLGR5TNT1luuKt58S', 0, 'active', 0, NULL, '2026-08-04 08:44:06', '2026-08-02 21:56:00', '2026-08-04 08:44:06');

-- --------------------------------------------------------

--
-- Table structure for table `member_related_person`
--

CREATE TABLE `member_related_person` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `member_id` bigint(20) UNSIGNED NOT NULL,
  `role` enum('next_of_kin','emergency_contact') NOT NULL,
  `full_name` varchar(160) NOT NULL,
  `relationship` varchar(60) DEFAULT NULL,
  `national_id` varchar(20) DEFAULT NULL,
  `primary_phone` varchar(30) DEFAULT NULL,
  `secondary_phone` varchar(30) DEFAULT NULL,
  `email` varchar(150) DEFAULT NULL,
  `physical_address` varchar(255) DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `newsletter_subscriber`
--

CREATE TABLE `newsletter_subscriber` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `email` varchar(150) NOT NULL,
  `name` varchar(120) DEFAULT NULL,
  `status` enum('subscribed','unsubscribed','bounced') NOT NULL DEFAULT 'subscribed',
  `source` enum('website','import','staff') NOT NULL DEFAULT 'website',
  `token` char(40) DEFAULT NULL,
  `subscribed_at` datetime NOT NULL DEFAULT current_timestamp(),
  `unsubscribed_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `newsletter_subscriber`
--

INSERT INTO `newsletter_subscriber` (`id`, `email`, `name`, `status`, `source`, `token`, `subscribed_at`, `unsubscribed_at`) VALUES
(1, 'me@yahoo.com', NULL, 'subscribed', 'website', 'da704294223e684bd8077732c343c366', '2026-08-04 00:20:23', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `notification`
--

CREATE TABLE `notification` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `channel` enum('email','sms','system') NOT NULL DEFAULT 'system',
  `recipient_type` enum('member','staff','external') NOT NULL DEFAULT 'member',
  `recipient_id` bigint(20) UNSIGNED DEFAULT NULL,
  `recipient_addr` varchar(160) DEFAULT NULL,
  `subject` varchar(200) DEFAULT NULL,
  `body` text NOT NULL,
  `related_type` varchar(60) DEFAULT NULL,
  `related_id` bigint(20) UNSIGNED DEFAULT NULL,
  `status` enum('queued','sent','failed') NOT NULL DEFAULT 'queued',
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `sent_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `notification`
--

INSERT INTO `notification` (`id`, `channel`, `recipient_type`, `recipient_id`, `recipient_addr`, `subject`, `body`, `related_type`, `related_id`, `status`, `created_at`, `sent_at`) VALUES
(1, 'system', 'staff', NULL, NULL, 'New website enquiry: Test', 'Probe Tester <probe@example.com> — Checking the split contact page.', 'enquiry', NULL, 'queued', '2026-08-02 18:57:15', NULL),
(2, 'system', 'staff', NULL, NULL, 'New website enquiry: Loan enquiry', 'Probe Redesign <probe.redesign@example.com> — Post-redesign probe', 'enquiry', NULL, 'queued', '2026-08-02 19:16:28', NULL),
(3, 'system', 'staff', NULL, NULL, 'New product application: PA000001', 'Test Member applied for Ordinary Savings.', 'product_application', 1, 'queued', '2026-08-03 00:27:41', NULL),
(4, 'system', 'staff', NULL, NULL, 'New product application: PA000002', 'Test Member applied for Makgonatsotlhe (Ordinary).', 'product_application', 2, 'queued', '2026-08-03 00:27:41', NULL),
(5, 'system', 'staff', NULL, NULL, 'New product application: PA000003', 'Test Member applied for Group Funeral Cover — Option 1.', 'product_application', 3, 'queued', '2026-08-03 00:27:41', NULL),
(6, 'system', 'member', 1, NULL, 'Your application PA000001 was approved', 'Your Ordinary Savings account SAV00000001 has been opened and is awaiting verification.', 'product_application', 1, 'queued', '2026-08-03 00:27:59', NULL),
(7, 'system', 'member', 1, NULL, 'Your application PA000002 was approved', 'Your request for Makgonatsotlhe (Ordinary) has been accepted as loan application LAP000001 and is now with the loans team for assessment.', 'product_application', 2, 'queued', '2026-08-03 00:27:59', NULL),
(8, 'system', 'member', 1, NULL, 'Your application PA000003 was approved', 'Your Group Funeral Cover — Option 1 policy FP000001 is active at P20.85 a month (member and family). A 6-month waiting period applies from today.', 'product_application', 3, 'queued', '2026-08-03 00:27:59', NULL),
(9, 'system', 'staff', NULL, NULL, 'New support ticket: TKT000001', 'Test Member — When will my loan be assessed?', 'ticket', 2, 'queued', '2026-08-03 00:30:44', NULL),
(10, 'system', 'member', 1, NULL, 'Reply to your query TKT000001', 'The Society has replied to \"When will my loan be assessed?\".', 'ticket', 2, 'queued', '2026-08-03 00:30:44', NULL),
(11, 'system', 'staff', NULL, NULL, 'Member replied: TKT000001', 'Test Member replied on \"When will my loan be assessed?\".', 'ticket', 2, 'queued', '2026-08-03 00:30:44', NULL),
(12, 'system', 'member', 1, NULL, 'Your query TKT000001 has been closed', 'If you need anything further, please open a new query.', 'ticket', 2, 'queued', '2026-08-03 00:30:44', NULL),
(13, 'system', 'staff', NULL, NULL, 'New product application: PA000004', 'Test Member applied for Save As You Earn (SAYE).', 'product_application', 4, 'queued', '2026-08-03 00:35:55', NULL),
(14, 'system', 'staff', NULL, NULL, 'New support ticket: TKT000002', 'Test Member — Can I change my monthly contribution?', 'ticket', 3, 'queued', '2026-08-03 00:36:16', NULL),
(15, 'system', 'member', 1, NULL, 'Reply to your query TKT000002', 'The Society has replied to \"Can I change my monthly contribution?\".', 'ticket', 3, 'queued', '2026-08-03 00:36:16', NULL),
(16, 'system', 'staff', NULL, NULL, 'Member replied: TKT000002', 'Test Member replied on \"Can I change my monthly contribution?\".', 'ticket', 3, 'queued', '2026-08-03 07:43:02', NULL),
(17, 'system', 'staff', NULL, NULL, 'Member replied: TKT000002', 'Test Member replied on \"Can I change my monthly contribution?\".', 'ticket', 3, 'queued', '2026-08-03 07:43:02', NULL),
(18, 'system', 'staff', NULL, NULL, 'Member replied: TKT000002', 'Test Member replied on \"Can I change my monthly contribution?\".', 'ticket', 3, 'queued', '2026-08-03 07:46:35', NULL),
(19, 'system', 'staff', NULL, NULL, 'Member replied: TKT000002', 'Test Member replied on \"Can I change my monthly contribution?\".', 'ticket', 3, 'queued', '2026-08-03 10:35:20', NULL),
(20, 'system', 'staff', NULL, NULL, 'Member replied: TKT000002', 'Test Member replied on \"Can I change my monthly contribution?\".', 'ticket', 3, 'queued', '2026-08-03 10:58:25', NULL),
(21, 'system', 'staff', NULL, NULL, 'New product application: PA000005', 'Test Member applied for Ordinary Savings.', 'product_application', 5, 'queued', '2026-08-03 11:27:42', NULL),
(22, 'system', 'staff', NULL, NULL, 'Member replied: TKT000002', 'Test Member replied on \"Can I change my monthly contribution?\".', 'ticket', 3, 'queued', '2026-08-03 11:28:38', NULL),
(23, 'system', 'staff', NULL, NULL, 'Member replied: TKT000002', 'Test Member replied on \"Can I change my monthly contribution?\".', 'ticket', 3, 'queued', '2026-08-03 11:53:21', NULL),
(24, 'system', 'staff', NULL, NULL, 'New product application: PA000006', 'Test Member applied for Festive Savings.', 'product_application', 6, 'queued', '2026-08-03 12:08:04', NULL),
(25, 'system', 'staff', NULL, NULL, 'New product application: PA000007', 'Test Member applied for Festive Savings.', 'product_application', 7, 'queued', '2026-08-03 12:08:04', NULL),
(26, 'system', 'staff', NULL, NULL, 'New product application: PA000008', 'Test Member applied for Festive Savings.', 'product_application', 8, 'queued', '2026-08-03 15:34:42', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `number_sequence`
--

CREATE TABLE `number_sequence` (
  `name` varchar(50) NOT NULL,
  `prefix` varchar(20) NOT NULL DEFAULT '',
  `next_value` bigint(20) UNSIGNED NOT NULL DEFAULT 1,
  `padding` tinyint(3) UNSIGNED NOT NULL DEFAULT 6
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `number_sequence`
--

INSERT INTO `number_sequence` (`name`, `prefix`, `next_value`, `padding`) VALUES
('application_ref', 'PA', 9, 6),
('asset_tag', 'FA', 1, 5),
('cash_movement_ref', 'CM', 1, 8),
('document_no', 'DOC', 1, 8),
('employer_remittance_ref', 'ERM', 1, 6),
('enquiry_ref', 'ENQ', 3, 6),
('funeral_claim_no', 'FC', 1, 6),
('funeral_policy_no', 'FP', 2, 6),
('imprest_voucher_ref', 'IPV', 1, 6),
('invoice_no', 'INV', 1, 8),
('journal_entry_no', 'JE', 2, 8),
('leave_ref', 'LV', 1, 8),
('loan_application_no', 'LAP', 2, 6),
('loan_no', 'LN', 1, 6),
('loan_receipt', 'RCP', 1, 8),
('membership_no', 'MEM', 2, 6),
('payment_run_ref', 'PR', 1, 8),
('payslip_no', 'PS', 1, 8),
('receipt_no', 'REC', 1, 8),
('savings_account_no', 'SAV', 2, 8),
('savings_txn_ref', 'TXN', 1, 8),
('staff_claim_ref', 'SC', 1, 6),
('store_requisition_ref', 'REQ', 1, 5),
('supplier_invoice_ref', 'SINV', 1, 6),
('ticket_ref', 'TKT', 3, 6),
('till_session_ref', 'TS', 1, 8),
('vacancy_ref', 'VAC', 3, 4);

-- --------------------------------------------------------

--
-- Table structure for table `payment_run`
--

CREATE TABLE `payment_run` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `reference` varchar(24) NOT NULL,
  `run_type` enum('net_salaries','paye','pension','vat','other') NOT NULL,
  `liability_account_code` varchar(10) NOT NULL,
  `bank_account_id` bigint(20) UNSIGNED NOT NULL,
  `period_label` varchar(40) DEFAULT NULL,
  `amount` decimal(15,2) NOT NULL,
  `payee` varchar(160) DEFAULT NULL,
  `status` enum('draft','authorised','paid','rejected') NOT NULL DEFAULT 'draft',
  `prepared_by` bigint(20) UNSIGNED DEFAULT NULL,
  `authorised_by` bigint(20) UNSIGNED DEFAULT NULL,
  `authorised_at` datetime DEFAULT NULL,
  `paid_at` datetime DEFAULT NULL,
  `decision_notes` varchar(500) DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `payroll_period`
--

CREATE TABLE `payroll_period` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `period_code` varchar(20) NOT NULL,
  `period_start` date NOT NULL,
  `period_end` date NOT NULL,
  `pay_date` date DEFAULT NULL,
  `status` enum('open','processing','approved','paid','closed') NOT NULL DEFAULT 'open',
  `processed_by` bigint(20) UNSIGNED DEFAULT NULL,
  `processed_at` datetime DEFAULT NULL,
  `approved_by` bigint(20) UNSIGNED DEFAULT NULL,
  `approved_at` datetime DEFAULT NULL,
  `journal_entry_id` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `payroll_tax_band`
--

CREATE TABLE `payroll_tax_band` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `tax_year` smallint(5) UNSIGNED NOT NULL,
  `band_order` tinyint(3) UNSIGNED NOT NULL,
  `lower_bound` decimal(15,2) NOT NULL,
  `upper_bound` decimal(15,2) DEFAULT NULL,
  `rate_percent` decimal(7,4) NOT NULL,
  `cumulative_tax_at_lower` decimal(15,2) NOT NULL DEFAULT 0.00,
  `is_placeholder` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `payroll_tax_band`
--

INSERT INTO `payroll_tax_band` (`id`, `tax_year`, `band_order`, `lower_bound`, `upper_bound`, `rate_percent`, `cumulative_tax_at_lower`, `is_placeholder`, `created_at`, `updated_at`) VALUES
(1, 2026, 1, 0.00, 48000.00, 0.0000, 0.00, 1, '2026-08-02 18:07:33', '2026-08-02 18:07:33'),
(2, 2026, 2, 48000.00, 84000.00, 5.0000, 0.00, 1, '2026-08-02 18:07:33', '2026-08-02 18:07:33'),
(3, 2026, 3, 84000.00, 120000.00, 12.5000, 1800.00, 1, '2026-08-02 18:07:33', '2026-08-02 18:07:33'),
(4, 2026, 4, 120000.00, 156000.00, 18.7500, 6300.00, 1, '2026-08-02 18:07:33', '2026-08-02 18:07:33'),
(5, 2026, 5, 156000.00, NULL, 25.0000, 13050.00, 1, '2026-08-02 18:07:33', '2026-08-02 18:07:33');

-- --------------------------------------------------------

--
-- Table structure for table `payslip`
--

CREATE TABLE `payslip` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `payslip_no` varchar(24) NOT NULL,
  `period_id` bigint(20) UNSIGNED NOT NULL,
  `staff_user_id` bigint(20) UNSIGNED NOT NULL,
  `basic_salary` decimal(15,2) NOT NULL DEFAULT 0.00,
  `gross_pay` decimal(15,2) NOT NULL DEFAULT 0.00,
  `taxable_pay` decimal(15,2) NOT NULL DEFAULT 0.00,
  `paye` decimal(15,2) NOT NULL DEFAULT 0.00,
  `total_deductions` decimal(15,2) NOT NULL DEFAULT 0.00,
  `net_pay` decimal(15,2) NOT NULL DEFAULT 0.00,
  `bank_snapshot` varchar(120) DEFAULT NULL,
  `unpaid_leave_days` decimal(5,2) NOT NULL DEFAULT 0.00,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `payslip_line`
--

CREATE TABLE `payslip_line` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `payslip_id` bigint(20) UNSIGNED NOT NULL,
  `line_kind` enum('earning','deduction') NOT NULL,
  `label` varchar(120) NOT NULL,
  `amount` decimal(15,2) NOT NULL,
  `is_taxable` tinyint(1) NOT NULL DEFAULT 0,
  `gl_account_code` varchar(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `permission`
--

CREATE TABLE `permission` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `code` varchar(80) NOT NULL,
  `module` varchar(50) NOT NULL,
  `description` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `permission`
--

INSERT INTO `permission` (`id`, `code`, `module`, `description`) VALUES
(1, 'member.create', 'member', 'Create members'),
(2, 'member.read', 'member', 'View members'),
(3, 'member.update', 'member', 'Edit members'),
(4, 'member.delete', 'member', 'Delete/deactivate members'),
(5, 'savings.create', 'savings', 'Open savings accounts'),
(6, 'savings.read', 'savings', 'View savings accounts'),
(7, 'savings.update', 'savings', 'Edit savings accounts'),
(8, 'savings.delete', 'savings', 'Close/delete savings accounts'),
(9, 'savings.post_txn', 'savings', 'Post savings transactions'),
(10, 'loan.create', 'loan', 'Create loan applications/loans'),
(11, 'loan.read', 'loan', 'View loans'),
(12, 'loan.update', 'loan', 'Edit loans/applications'),
(13, 'loan.delete', 'loan', 'Delete loan records'),
(14, 'loan.approve', 'loan', 'Approve or reject loan applications'),
(15, 'loan.disburse', 'loan', 'Disburse approved loans'),
(16, 'imprest.read', 'imprest', 'View imprest funds and their movements'),
(17, 'imprest.manage', 'imprest', 'Establish, adjust and close imprest funds'),
(18, 'imprest.replenish', 'imprest', 'Replenish an imprest fund back to its float'),
(19, 'claim.read', 'claim', 'View all staff claims'),
(20, 'claim.approve', 'claim', 'Approve or reject staff claims'),
(21, 'claim.pay', 'claim', 'Pay an approved staff claim from bank or imprest'),
(22, 'inventory.read', 'inventory', 'View stock items and requisitions'),
(23, 'inventory.manage', 'inventory', 'Add stock items and receive stock into store'),
(24, 'inventory.request', 'inventory', 'Raise a store requisition'),
(25, 'inventory.issue', 'inventory', 'Approve requisitions and issue stock out'),
(26, 'asset.read', 'asset', 'View the fixed asset register'),
(27, 'asset.manage', 'asset', 'Add and edit fixed assets'),
(28, 'asset.depreciate', 'asset', 'Run monthly depreciation'),
(29, 'asset.dispose', 'asset', 'Dispose of or write off an asset'),
(30, 'payable.read', 'payable', 'View suppliers and their invoices'),
(31, 'payable.create', 'payable', 'Capture a supplier invoice'),
(32, 'payable.approve', 'payable', 'Approve or reject a supplier invoice'),
(33, 'payable.pay', 'payable', 'Pay an approved supplier invoice'),
(34, 'remittance.read', 'receivable', 'View employer remittance schedules and what is outstanding'),
(35, 'remittance.manage', 'receivable', 'Raise and rebuild employer remittance schedules'),
(36, 'remittance.receive', 'receivable', 'Record money arriving against a remittance schedule'),
(37, 'loan.override_limits', 'loan', 'Approve a loan that breaches its product limits, the lending ratio, or its collateral/guarantor requirements'),
(38, 'rule.override', 'admin', 'Proceed despite a product rule — a funeral waiting period or dependant cap, or missing supporting documents'),
(39, 'loan.post_repayment', 'loan', 'Post loan repayments'),
(40, 'funeral.create', 'funeral', 'Create funeral policies'),
(41, 'funeral.read', 'funeral', 'View funeral policies/claims'),
(42, 'funeral.update', 'funeral', 'Edit funeral policies'),
(43, 'funeral.delete', 'funeral', 'Delete funeral records'),
(44, 'funeral.claim', 'funeral', 'Lodge funeral claims'),
(45, 'funeral.approve_claim', 'funeral', 'Approve or reject funeral claims'),
(46, 'funeral.pay_claim', 'funeral', 'Release payment on an approved funeral claim'),
(47, 'content.create', 'content', 'Create website content'),
(48, 'content.read', 'content', 'View website content'),
(49, 'content.update', 'content', 'Edit website content'),
(50, 'content.delete', 'content', 'Delete website content'),
(51, 'enquiry.read', 'enquiry', 'View enquiries'),
(52, 'enquiry.update', 'enquiry', 'Respond to/assign enquiries'),
(53, 'vacancy.manage', 'vacancy', 'Manage vacancies and applications'),
(54, 'user.manage', 'user', 'Manage staff users'),
(55, 'role.manage', 'role', 'Manage roles and permissions'),
(56, 'audit.read', 'audit', 'View the audit trail'),
(57, 'setting.manage', 'setting', 'Manage system settings'),
(58, 'member.approve', 'member', 'Approve and activate prospect members'),
(59, 'loan.restructure', 'loan', 'Restructure a loan'),
(60, 'loan.write_off', 'loan', 'Write a loan off as bad debt'),
(61, 'loan.penalty', 'loan', 'Charge arrears penalties'),
(62, 'document.read', 'document', 'View and download member documents'),
(63, 'document.upload', 'document', 'Upload member documents'),
(64, 'document.verify', 'document', 'Verify or reject uploaded documents'),
(65, 'document.delete', 'document', 'Delete uploaded documents'),
(66, 'accounting.read', 'accounting', 'View chart of accounts, journal and financial statements'),
(67, 'accounting.manage', 'accounting', 'Create and edit GL accounts'),
(68, 'billing.read', 'billing', 'View the billing register and invoices'),
(69, 'billing.manage', 'billing', 'Manage fee types and charge fees'),
(70, 'report.read', 'report', 'View reports'),
(71, 'notification.read', 'notification', 'View the notification queue'),
(72, 'notification.dispatch', 'notification', 'Dispatch queued notifications'),
(73, 'employer.manage', 'employer', 'Manage employer organisations'),
(74, 'product.read', 'product', 'View savings/loan products'),
(75, 'product.manage', 'product', 'Create and edit product rates, fees and risk policy'),
(76, 'product.content', 'product', 'Edit the public website copy for a product'),
(77, 'savings.verify_account', 'savings', 'Verify a newly opened savings account'),
(78, 'savings.verify_txn', 'savings', 'Verify or reject captured savings transactions'),
(79, 'staff.verify', 'user', 'Verify a staff member\'s identity and activate their account'),
(80, 'staff.assign_roles', 'user', 'Assign roles and staff categories'),
(81, 'staff.recertify', 'user', 'Perform periodic access recertification'),
(82, 'staff.salary', 'user', 'View and edit staff salary details'),
(83, 'staff.bank_details', 'user', 'View and edit staff payroll bank details'),
(84, 'staff.approve_changes', 'user', 'Verify and apply staff-submitted changes to their own record'),
(85, 'receipt.issue', 'receipt', 'Issue an official receipt'),
(86, 'receipt.read', 'receipt', 'View and reprint receipts'),
(87, 'receipt.cancel', 'receipt', 'Cancel (void) an issued receipt, with a reason'),
(88, 'accounting.journal', 'accounting', 'Capture a manual journal entry'),
(89, 'accounting.journal_post', 'accounting', 'Approve and post a captured journal entry'),
(90, 'accounting.close', 'accounting', 'Close an accounting period'),
(91, 'accounting.reopen', 'accounting', 'Reopen a closed period, with a reason'),
(92, 'treasury.read', 'treasury', 'View tills, bank accounts and the cash position'),
(93, 'treasury.manage', 'treasury', 'Create and edit tills and bank accounts'),
(94, 'till.operate', 'treasury', 'Open a till, and count and close your own session'),
(95, 'till.verify', 'treasury', 'Accept or query a counted till and its variance'),
(96, 'cash.transfer', 'treasury', 'Capture a transfer between a till and a bank account'),
(97, 'cash.authorise', 'treasury', 'Authorise a captured transfer so the money actually moves'),
(98, 'bank.reconcile', 'treasury', 'Enter bank statement lines and match them to the ledger'),
(99, 'payment_run.prepare', 'treasury', 'Prepare a payment settling an accrued liability'),
(100, 'payment_run.authorise', 'treasury', 'Authorise and release a prepared payment'),
(101, 'api.access', 'api', 'Authenticate against the API'),
(102, 'api.tokens', 'api', 'Issue and revoke API tokens'),
(103, 'payroll.read', 'payroll', 'View payroll periods and payslips'),
(104, 'payroll.process', 'payroll', 'Run payroll for a period'),
(105, 'payroll.approve', 'payroll', 'Approve and mark a payroll period paid'),
(106, 'payroll.configure', 'payroll', 'Manage tax bands, earning and deduction types'),
(107, 'leave.read', 'leave', 'View leave applications and balances'),
(108, 'leave.apply', 'leave', 'Capture a leave application'),
(109, 'leave.approve', 'leave', 'Approve or reject leave'),
(110, 'application.read', 'application', 'View product applications'),
(111, 'application.decide', 'application', 'Approve or reject product applications'),
(112, 'ticket.read', 'ticket', 'Read support tickets'),
(113, 'ticket.reply', 'ticket', 'Reply to support tickets'),
(114, 'ticket.manage', 'ticket', 'Assign, prioritise and close support tickets');

-- --------------------------------------------------------

--
-- Table structure for table `product`
--

CREATE TABLE `product` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `type_id` bigint(20) UNSIGNED NOT NULL,
  `slug` varchar(120) NOT NULL,
  `term_band_override` enum('short','medium','long','ongoing') DEFAULT NULL,
  `display_order` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `allow_multiple` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `created_by` bigint(20) UNSIGNED DEFAULT NULL,
  `updated_by` bigint(20) UNSIGNED DEFAULT NULL,
  `deleted_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `product`
--

INSERT INTO `product` (`id`, `type_id`, `slug`, `term_band_override`, `display_order`, `allow_multiple`, `created_at`, `updated_at`, `created_by`, `updated_by`, `deleted_at`) VALUES
(1, 1, 'ordinary-savings', 'ongoing', 1, 1, '2026-08-02 18:07:33', '2026-08-02 18:07:33', NULL, NULL, NULL),
(2, 1, 'save-as-you-earn', NULL, 2, 1, '2026-08-02 18:07:33', '2026-08-02 18:07:33', NULL, NULL, NULL),
(3, 1, 'festive-savings', NULL, 3, 1, '2026-08-02 18:07:33', '2026-08-03 12:08:04', NULL, NULL, NULL),
(4, 1, 'matshebetshebe-savings', NULL, 4, 1, '2026-08-02 18:07:33', '2026-08-02 18:07:33', NULL, NULL, NULL),
(5, 1, 'transactional-savings', 'ongoing', 5, 1, '2026-08-02 18:07:33', '2026-08-02 18:07:33', NULL, NULL, NULL),
(6, 2, 'makgonatsotlhe-loan', NULL, 1, 1, '2026-08-02 18:07:33', '2026-08-02 18:07:33', NULL, NULL, NULL),
(7, 2, 'lemepe-quick-loan', NULL, 2, 1, '2026-08-02 18:07:33', '2026-08-02 18:07:33', NULL, NULL, NULL),
(8, 2, 'thaba-tshwane-emergency-loan', NULL, 3, 1, '2026-08-02 18:07:33', '2026-08-02 18:07:33', NULL, NULL, NULL),
(9, 2, 'monana-loan', NULL, 4, 1, '2026-08-02 18:07:33', '2026-08-02 18:07:33', NULL, NULL, NULL),
(10, 2, 'goledzwa-loan', NULL, 5, 1, '2026-08-02 18:07:33', '2026-08-02 18:07:33', NULL, NULL, NULL),
(11, 2, 'petty-cash-instant-funds', NULL, 6, 1, '2026-08-02 18:07:33', '2026-08-02 18:07:33', NULL, NULL, NULL),
(12, 3, 'group-funeral-cover-option-1', 'ongoing', 1, 1, '2026-08-02 18:07:33', '2026-08-02 18:07:33', NULL, NULL, NULL),
(13, 3, 'group-funeral-cover-option-2', 'ongoing', 2, 1, '2026-08-02 18:07:33', '2026-08-02 18:07:33', NULL, NULL, NULL),
(14, 3, 'group-funeral-cover-option-3', 'ongoing', 3, 1, '2026-08-02 18:07:33', '2026-08-02 18:07:33', NULL, NULL, NULL),
(15, 3, 'group-funeral-cover-option-4', 'ongoing', 4, 1, '2026-08-02 18:07:33', '2026-08-02 18:07:33', NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `product_application`
--

CREATE TABLE `product_application` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `reference` varchar(24) NOT NULL,
  `member_id` bigint(20) UNSIGNED NOT NULL,
  `product_id` bigint(20) UNSIGNED NOT NULL,
  `status` enum('draft','submitted','under_review','approved','rejected','withdrawn','fulfilled') NOT NULL DEFAULT 'draft',
  `member_archived_at` datetime DEFAULT NULL,
  `submitted_at` datetime DEFAULT NULL,
  `terms_agreed_at` datetime DEFAULT NULL,
  `decided_at` datetime DEFAULT NULL,
  `decided_by` bigint(20) UNSIGNED DEFAULT NULL,
  `decision_notes` varchar(500) DEFAULT NULL,
  `rejection_reason` varchar(255) DEFAULT NULL,
  `fulfilled_type` enum('savings_account','funeral_policy','loan_application') DEFAULT NULL,
  `fulfilled_id` bigint(20) UNSIGNED DEFAULT NULL,
  `fulfilled_ref` varchar(24) DEFAULT NULL,
  `fulfilled_at` datetime DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `created_by` bigint(20) UNSIGNED DEFAULT NULL,
  `updated_by` bigint(20) UNSIGNED DEFAULT NULL,
  `deleted_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `product_application`
--

INSERT INTO `product_application` (`id`, `reference`, `member_id`, `product_id`, `status`, `member_archived_at`, `submitted_at`, `terms_agreed_at`, `decided_at`, `decided_by`, `decision_notes`, `rejection_reason`, `fulfilled_type`, `fulfilled_id`, `fulfilled_ref`, `fulfilled_at`, `created_at`, `updated_at`, `created_by`, `updated_by`, `deleted_at`) VALUES
(1, 'PA000001', 1, 1, 'fulfilled', '2026-08-04 00:08:53', '2026-08-03 00:27:41', NULL, '2026-08-03 00:27:59', 1, 'Verified against payslip.', NULL, 'savings_account', 1, 'SAV00000001', '2026-08-03 00:27:59', '2026-08-03 00:27:41', '2026-08-04 00:08:53', NULL, 1, NULL),
(2, 'PA000002', 1, 6, 'fulfilled', NULL, '2026-08-03 00:27:41', NULL, '2026-08-03 00:27:59', 1, 'Verified against payslip.', NULL, 'loan_application', 1, 'LAP000001', '2026-08-03 00:27:59', '2026-08-03 00:27:41', '2026-08-03 00:27:59', NULL, 1, NULL),
(3, 'PA000003', 1, 12, 'fulfilled', NULL, '2026-08-03 00:27:41', NULL, '2026-08-03 00:27:59', 1, 'Verified against payslip.', NULL, 'funeral_policy', 1, 'FP000001', '2026-08-03 00:27:59', '2026-08-03 00:27:41', '2026-08-03 00:27:59', NULL, 1, NULL),
(4, 'PA000004', 1, 2, 'submitted', NULL, '2026-08-03 00:35:55', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-08-03 00:35:55', '2026-08-03 00:35:55', NULL, NULL, NULL),
(5, 'PA000005', 1, 1, 'submitted', NULL, '2026-08-03 11:27:42', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-08-03 11:27:42', '2026-08-03 11:27:42', NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `product_application_answer`
--

CREATE TABLE `product_application_answer` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `application_id` bigint(20) UNSIGNED NOT NULL,
  `field_key` varchar(40) NOT NULL,
  `value` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `product_application_answer`
--

INSERT INTO `product_application_answer` (`id`, `application_id`, `field_key`, `value`) VALUES
(1, 1, 'monthly_contribution', '1500.00'),
(2, 1, 'funding_source', 'salary_deduction'),
(3, 1, 'purpose', 'School fees'),
(4, 2, 'amount_requested', '50000.00'),
(5, 2, 'term_months', '24'),
(6, 2, 'purpose', 'Home improvement'),
(7, 2, 'monthly_income', '12000.00'),
(8, 2, 'other_deductions', '800.00'),
(9, 3, 'dependants', '3'),
(10, 3, 'cover_for', 'member_family'),
(11, 3, 'health_declaration', '1'),
(12, 4, 'monthly_contribution', '750.00'),
(13, 4, 'funding_source', 'debit_order'),
(14, 4, 'purpose', 'Saving for a car'),
(15, 5, 'monthly_contribution', '100.00'),
(16, 5, 'funding_source', 'salary_deduction');

-- --------------------------------------------------------

--
-- Table structure for table `product_audience`
--

CREATE TABLE `product_audience` (
  `product_id` bigint(20) UNSIGNED NOT NULL,
  `audience_id` bigint(20) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `product_audience`
--

INSERT INTO `product_audience` (`product_id`, `audience_id`) VALUES
(1, 1),
(2, 1),
(3, 1),
(4, 1),
(5, 1),
(6, 1),
(7, 1),
(8, 1),
(9, 1),
(10, 1),
(11, 1),
(12, 1),
(13, 1),
(14, 1),
(15, 1);

-- --------------------------------------------------------

--
-- Table structure for table `product_document`
--

CREATE TABLE `product_document` (
  `product_id` bigint(20) UNSIGNED NOT NULL,
  `form_document_id` bigint(20) UNSIGNED NOT NULL,
  `display_order` int(10) UNSIGNED NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `product_spec`
--

CREATE TABLE `product_spec` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `product_id` bigint(20) UNSIGNED NOT NULL,
  `label` varchar(120) NOT NULL,
  `value` varchar(255) NOT NULL,
  `display_order` int(10) UNSIGNED NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `product_type`
--

CREATE TABLE `product_type` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `code` varchar(40) NOT NULL,
  `name` varchar(120) NOT NULL,
  `engine` varchar(40) NOT NULL,
  `detail_table` varchar(64) DEFAULT NULL,
  `display_order` int(10) UNSIGNED NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `product_type`
--

INSERT INTO `product_type` (`id`, `code`, `name`, `engine`, `detail_table`, `display_order`) VALUES
(1, 'savings', 'Savings', 'savings', 'savings_product', 1),
(2, 'loans', 'Loans', 'loan', 'loan_product', 2),
(3, 'funeral', 'Funeral cover', 'funeral', 'funeral_scheme', 3);

-- --------------------------------------------------------

--
-- Table structure for table `product_wishlist`
--

CREATE TABLE `product_wishlist` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `member_id` bigint(20) UNSIGNED NOT NULL,
  `product_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `public_holiday`
--

CREATE TABLE `public_holiday` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `holiday_date` date NOT NULL,
  `name` varchar(120) NOT NULL,
  `is_placeholder` tinyint(1) NOT NULL DEFAULT 0,
  `notes` varchar(255) DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `public_holiday`
--

INSERT INTO `public_holiday` (`id`, `holiday_date`, `name`, `is_placeholder`, `notes`, `created_at`) VALUES
(1, '2026-01-01', 'New Year\'s Day', 1, NULL, '2026-08-02 18:07:33'),
(2, '2026-01-02', 'Public Holiday', 1, NULL, '2026-08-02 18:07:33'),
(3, '2026-04-03', 'Good Friday', 1, 'Movable — Easter-based', '2026-08-02 18:07:33'),
(4, '2026-04-06', 'Easter Monday', 1, 'Movable — Easter-based', '2026-08-02 18:07:33'),
(5, '2026-05-01', 'Labour Day', 1, NULL, '2026-08-02 18:07:33'),
(6, '2026-05-14', 'Ascension Day', 1, 'Movable — Easter-based', '2026-08-02 18:07:33'),
(7, '2026-07-01', 'Sir Seretse Khama Day', 1, NULL, '2026-08-02 18:07:33'),
(8, '2026-07-20', 'President\'s Day', 1, 'Movable — third Monday of July', '2026-08-02 18:07:33'),
(9, '2026-07-21', 'President\'s Day Holiday', 1, 'Movable — day after President\'s Day', '2026-08-02 18:07:33'),
(10, '2026-09-30', 'Botswana Day', 1, NULL, '2026-08-02 18:07:33'),
(11, '2026-10-01', 'Botswana Day Holiday', 1, NULL, '2026-08-02 18:07:33'),
(12, '2026-12-25', 'Christmas Day', 1, NULL, '2026-08-02 18:07:33'),
(13, '2026-12-26', 'Boxing Day', 1, NULL, '2026-08-02 18:07:33');

-- --------------------------------------------------------

--
-- Table structure for table `receipt`
--

CREATE TABLE `receipt` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `receipt_no` varchar(24) NOT NULL,
  `receipt_date` date NOT NULL,
  `payer_type` enum('member','employer','staff','other') NOT NULL DEFAULT 'member',
  `payer_id` bigint(20) UNSIGNED DEFAULT NULL,
  `payer_name` varchar(160) NOT NULL,
  `amount` decimal(15,2) NOT NULL,
  `channel` enum('cash','eft','stop_order','cheque','payroll','transfer','other') NOT NULL DEFAULT 'cash',
  `description` varchar(255) DEFAULT NULL,
  `source_type` varchar(40) NOT NULL,
  `source_id` bigint(20) UNSIGNED DEFAULT NULL,
  `till_session_id` bigint(20) UNSIGNED DEFAULT NULL,
  `status` enum('issued','cancelled') NOT NULL DEFAULT 'issued',
  `cancelled_by` bigint(20) UNSIGNED DEFAULT NULL,
  `cancelled_at` datetime DEFAULT NULL,
  `cancel_reason` varchar(500) DEFAULT NULL,
  `issued_by` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `role`
--

CREATE TABLE `role` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `code` varchar(50) NOT NULL,
  `name` varchar(100) NOT NULL,
  `description` varchar(255) DEFAULT NULL,
  `is_system` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `role`
--

INSERT INTO `role` (`id`, `code`, `name`, `description`, `is_system`, `created_at`, `updated_at`) VALUES
(1, 'super_admin', 'Super Administrator', 'Full unrestricted access', 1, '2026-08-02 18:07:33', '2026-08-02 18:07:33'),
(2, 'admin', 'Administrator', 'Manage most modules and users', 1, '2026-08-02 18:07:33', '2026-08-02 18:07:33'),
(3, 'loans_officer', 'Loans Officer', 'Loan applications, approvals, repayments', 0, '2026-08-02 18:07:33', '2026-08-02 18:07:33'),
(4, 'savings_officer', 'Savings Officer', 'Savings accounts and transactions', 0, '2026-08-02 18:07:33', '2026-08-02 18:07:33'),
(5, 'teller', 'Teller', 'Post deposits, withdrawals and receipts', 0, '2026-08-02 18:07:33', '2026-08-02 18:07:33'),
(6, 'member_services', 'Member Services', 'Members, enquiries and portal support', 0, '2026-08-02 18:07:33', '2026-08-02 18:07:33'),
(7, 'hr_officer', 'HR Officer', 'Vacancies and job applications', 0, '2026-08-02 18:07:33', '2026-08-02 18:07:33'),
(8, 'content_editor', 'Content Editor', 'Website content: forms, gallery, news', 0, '2026-08-02 18:07:33', '2026-08-02 18:07:33'),
(9, 'auditor', 'Auditor', 'Read-only access to all records + audit', 0, '2026-08-02 18:07:33', '2026-08-02 18:07:33'),
(10, 'front_store_supervisor', 'Front Store Supervisor', 'Overrides and corrections at the front counter', 0, '2026-08-02 18:07:33', '2026-08-02 18:07:33'),
(11, 'back_office_supervisor', 'Back Office Supervisor', 'Approves/verifies what back-office officers capture', 0, '2026-08-02 18:07:33', '2026-08-02 18:07:33'),
(12, 'content_supervisor', 'Content Supervisor', 'Publishes and removes website content', 0, '2026-08-02 18:07:33', '2026-08-02 18:07:33'),
(13, 'hr_supervisor', 'HR Supervisor', 'Manages staff roles and category assignments', 0, '2026-08-02 18:07:33', '2026-08-02 18:07:33'),
(14, 'management_supervisor', 'Management Supervisor', 'System settings and role administration', 0, '2026-08-02 18:07:33', '2026-08-02 18:07:33'),
(15, 'accounts_officer', 'Accounts Officer', 'Bookkeeping, billing and financial reporting', 0, '2026-08-02 18:07:33', '2026-08-02 18:07:33'),
(16, 'finance_supervisor', 'Finance Supervisor', 'Chart of accounts, fee types and product pricing', 0, '2026-08-02 18:07:33', '2026-08-02 18:07:33'),
(17, 'cashier', 'Cashier', 'Operates a till: opens, counts and closes a cash drawer', 0, '2026-08-02 18:07:33', '2026-08-02 18:07:33'),
(18, 'treasury_officer', 'Treasury Officer', 'Captures bank transfers and prepares payment runs', 0, '2026-08-02 18:07:33', '2026-08-02 18:07:33'),
(19, 'treasury_supervisor', 'Treasury Supervisor', 'Authorises transfers and payment runs, accepts till variances', 0, '2026-08-02 18:07:33', '2026-08-02 18:07:33');

-- --------------------------------------------------------

--
-- Table structure for table `role_permission`
--

CREATE TABLE `role_permission` (
  `role_id` bigint(20) UNSIGNED NOT NULL,
  `permission_id` bigint(20) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `role_permission`
--

INSERT INTO `role_permission` (`role_id`, `permission_id`) VALUES
(1, 1),
(1, 2),
(1, 3),
(1, 4),
(1, 5),
(1, 6),
(1, 7),
(1, 8),
(1, 9),
(1, 10),
(1, 11),
(1, 12),
(1, 13),
(1, 14),
(1, 15),
(1, 16),
(1, 17),
(1, 18),
(1, 19),
(1, 20),
(1, 21),
(1, 22),
(1, 23),
(1, 24),
(1, 25),
(1, 26),
(1, 27),
(1, 28),
(1, 29),
(1, 30),
(1, 31),
(1, 32),
(1, 33),
(1, 34),
(1, 35),
(1, 36),
(1, 37),
(1, 38),
(1, 39),
(1, 40),
(1, 41),
(1, 42),
(1, 43),
(1, 44),
(1, 45),
(1, 46),
(1, 47),
(1, 48),
(1, 49),
(1, 50),
(1, 51),
(1, 52),
(1, 53),
(1, 54),
(1, 55),
(1, 56),
(1, 57),
(1, 58),
(1, 59),
(1, 60),
(1, 61),
(1, 62),
(1, 63),
(1, 64),
(1, 65),
(1, 66),
(1, 67),
(1, 68),
(1, 69),
(1, 70),
(1, 71),
(1, 72),
(1, 73),
(1, 74),
(1, 75),
(1, 76),
(1, 77),
(1, 78),
(1, 79),
(1, 80),
(1, 81),
(1, 82),
(1, 83),
(1, 84),
(1, 85),
(1, 86),
(1, 87),
(1, 88),
(1, 89),
(1, 90),
(1, 91),
(1, 92),
(1, 93),
(1, 94),
(1, 95),
(1, 96),
(1, 97),
(1, 98),
(1, 99),
(1, 100),
(1, 101),
(1, 102),
(1, 103),
(1, 104),
(1, 105),
(1, 106),
(1, 107),
(1, 108),
(1, 109),
(1, 110),
(1, 111),
(1, 112),
(1, 113),
(1, 114),
(2, 1),
(2, 2),
(2, 3),
(2, 4),
(2, 5),
(2, 6),
(2, 7),
(2, 8),
(2, 9),
(2, 10),
(2, 11),
(2, 12),
(2, 13),
(2, 14),
(2, 15),
(2, 16),
(2, 17),
(2, 18),
(2, 19),
(2, 20),
(2, 21),
(2, 22),
(2, 23),
(2, 24),
(2, 25),
(2, 26),
(2, 27),
(2, 28),
(2, 29),
(2, 30),
(2, 31),
(2, 32),
(2, 33),
(2, 34),
(2, 35),
(2, 36),
(2, 37),
(2, 38),
(2, 39),
(2, 40),
(2, 41),
(2, 42),
(2, 43),
(2, 44),
(2, 45),
(2, 46),
(2, 47),
(2, 48),
(2, 49),
(2, 50),
(2, 51),
(2, 52),
(2, 53),
(2, 54),
(2, 56),
(2, 58),
(2, 59),
(2, 60),
(2, 61),
(2, 62),
(2, 63),
(2, 64),
(2, 65),
(2, 66),
(2, 67),
(2, 68),
(2, 69),
(2, 70),
(2, 71),
(2, 72),
(2, 73),
(2, 74),
(2, 75),
(2, 76),
(2, 77),
(2, 78),
(2, 79),
(2, 80),
(2, 81),
(2, 82),
(2, 83),
(2, 84),
(2, 85),
(2, 86),
(2, 87),
(2, 88),
(2, 89),
(2, 90),
(2, 91),
(2, 92),
(2, 93),
(2, 94),
(2, 95),
(2, 96),
(2, 97),
(2, 98),
(2, 99),
(2, 100),
(2, 101),
(2, 102),
(2, 103),
(2, 104),
(2, 105),
(2, 106),
(2, 107),
(2, 108),
(2, 109),
(2, 110),
(2, 111),
(2, 112),
(2, 113),
(2, 114),
(3, 2),
(3, 10),
(3, 11),
(3, 12),
(3, 39),
(3, 62),
(3, 64),
(3, 70),
(3, 74),
(3, 85),
(3, 86),
(3, 101),
(4, 2),
(4, 6),
(4, 7),
(4, 62),
(4, 64),
(4, 70),
(4, 74),
(4, 77),
(4, 78),
(4, 101),
(5, 2),
(5, 5),
(5, 6),
(5, 9),
(5, 51),
(5, 62),
(5, 63),
(5, 70),
(5, 74),
(5, 85),
(5, 86),
(5, 101),
(6, 1),
(6, 2),
(6, 3),
(6, 34),
(6, 35),
(6, 40),
(6, 41),
(6, 42),
(6, 44),
(6, 51),
(6, 52),
(6, 62),
(6, 63),
(6, 70),
(6, 73),
(6, 74),
(6, 85),
(6, 86),
(6, 101),
(6, 110),
(6, 112),
(6, 113),
(6, 114),
(7, 53),
(7, 54),
(7, 62),
(7, 63),
(7, 70),
(7, 101),
(7, 103),
(7, 107),
(7, 108),
(8, 47),
(8, 48),
(8, 49),
(8, 70),
(8, 74),
(8, 76),
(8, 101),
(9, 2),
(9, 6),
(9, 11),
(9, 16),
(9, 19),
(9, 22),
(9, 26),
(9, 30),
(9, 34),
(9, 41),
(9, 48),
(9, 51),
(9, 56),
(9, 62),
(9, 66),
(9, 68),
(9, 70),
(9, 71),
(9, 74),
(9, 86),
(9, 92),
(9, 101),
(9, 103),
(9, 107),
(10, 3),
(10, 7),
(10, 52),
(10, 70),
(11, 14),
(11, 37),
(11, 38),
(11, 41),
(11, 45),
(11, 58),
(11, 59),
(11, 60),
(11, 61),
(11, 64),
(11, 77),
(11, 78),
(11, 86),
(11, 87),
(11, 110),
(11, 111),
(12, 50),
(12, 53),
(13, 38),
(13, 55),
(13, 56),
(13, 64),
(13, 79),
(13, 80),
(13, 81),
(13, 82),
(13, 83),
(13, 84),
(13, 109),
(14, 55),
(14, 56),
(14, 57),
(14, 102),
(15, 2),
(15, 6),
(15, 11),
(15, 16),
(15, 19),
(15, 22),
(15, 23),
(15, 24),
(15, 26),
(15, 27),
(15, 30),
(15, 31),
(15, 34),
(15, 35),
(15, 66),
(15, 68),
(15, 70),
(15, 86),
(15, 88),
(15, 92),
(15, 98),
(15, 101),
(15, 103),
(15, 104),
(15, 107),
(16, 15),
(16, 16),
(16, 17),
(16, 18),
(16, 19),
(16, 20),
(16, 21),
(16, 22),
(16, 23),
(16, 24),
(16, 25),
(16, 26),
(16, 27),
(16, 28),
(16, 29),
(16, 30),
(16, 31),
(16, 32),
(16, 33),
(16, 34),
(16, 35),
(16, 36),
(16, 41),
(16, 46),
(16, 67),
(16, 69),
(16, 74),
(16, 75),
(16, 89),
(16, 90),
(16, 91),
(16, 105),
(16, 106),
(17, 85),
(17, 86),
(17, 92),
(17, 94),
(18, 66),
(18, 92),
(18, 96),
(18, 99),
(19, 92),
(19, 93),
(19, 95),
(19, 97),
(19, 100);

-- --------------------------------------------------------

--
-- Table structure for table `savings_account`
--

CREATE TABLE `savings_account` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `account_no` varchar(24) NOT NULL,
  `member_id` bigint(20) UNSIGNED NOT NULL,
  `product_id` bigint(20) UNSIGNED NOT NULL,
  `balance` decimal(15,2) NOT NULL DEFAULT 0.00,
  `available_balance` decimal(15,2) NOT NULL DEFAULT 0.00,
  `interest_accrued` decimal(15,2) NOT NULL DEFAULT 0.00,
  `status` enum('pending_verification','active','dormant','frozen','closed') NOT NULL DEFAULT 'pending_verification',
  `verified_by` bigint(20) UNSIGNED DEFAULT NULL,
  `verified_at` datetime DEFAULT NULL,
  `opened_date` date NOT NULL,
  `closed_date` date DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `created_by` bigint(20) UNSIGNED DEFAULT NULL,
  `updated_by` bigint(20) UNSIGNED DEFAULT NULL,
  `deleted_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `savings_account`
--

INSERT INTO `savings_account` (`id`, `account_no`, `member_id`, `product_id`, `balance`, `available_balance`, `interest_accrued`, `status`, `verified_by`, `verified_at`, `opened_date`, `closed_date`, `created_at`, `updated_at`, `created_by`, `updated_by`, `deleted_at`) VALUES
(1, 'SAV00000001', 1, 1, 0.00, 0.00, 0.00, 'pending_verification', NULL, NULL, '2026-08-03', NULL, '2026-08-03 00:27:59', '2026-08-03 00:27:59', 1, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `savings_product`
--

CREATE TABLE `savings_product` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `code` varchar(40) NOT NULL,
  `name` varchar(120) NOT NULL,
  `description` text DEFAULT NULL,
  `min_opening_balance` decimal(15,2) NOT NULL DEFAULT 0.00,
  `min_balance` decimal(15,2) NOT NULL DEFAULT 0.00,
  `interest_rate_annual` decimal(7,4) NOT NULL DEFAULT 0.0000,
  `allows_withdrawal` tinyint(1) NOT NULL DEFAULT 1,
  `is_compulsory` tinyint(1) NOT NULL DEFAULT 0,
  `is_collateral_eligible` tinyint(1) NOT NULL DEFAULT 0,
  `lock_in_months` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `status` enum('active','inactive') NOT NULL DEFAULT 'active',
  `display_order` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `tagline` varchar(140) DEFAULT NULL,
  `name_sub` varchar(80) DEFAULT NULL,
  `long_description` text DEFAULT NULL,
  `ledger` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`ledger`)),
  `highlights_title` varchar(60) DEFAULT NULL,
  `highlights` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`highlights`)),
  `cta_title` varchar(120) DEFAULT NULL,
  `cta_body` varchar(500) DEFAULT NULL,
  `cta_button` varchar(60) DEFAULT NULL,
  `cta_link` varchar(120) DEFAULT NULL,
  `is_published` tinyint(1) NOT NULL DEFAULT 0,
  `catalogue_id` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `created_by` bigint(20) UNSIGNED DEFAULT NULL,
  `updated_by` bigint(20) UNSIGNED DEFAULT NULL,
  `deleted_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `savings_product`
--

INSERT INTO `savings_product` (`id`, `code`, `name`, `description`, `min_opening_balance`, `min_balance`, `interest_rate_annual`, `allows_withdrawal`, `is_compulsory`, `is_collateral_eligible`, `lock_in_months`, `status`, `display_order`, `tagline`, `name_sub`, `long_description`, `ledger`, `highlights_title`, `highlights`, `cta_title`, `cta_body`, `cta_button`, `cta_link`, `is_published`, `catalogue_id`, `created_at`, `updated_at`, `created_by`, `updated_by`, `deleted_at`) VALUES
(1, 'ordinary', 'Ordinary Savings', 'The foundation of your Motswedi membership. Every member must hold an Ordinary Savings account — it serves as your collateral for all loan products under the Society\'s 1:5 lending ratio, meaning you can borrow up to five times your Ordinary Savings balance. Earn a minimum of 5% p.a.; withdrawals attract a P20 fee.', 100.00, 50.00, 5.0000, 1, 1, 1, 0, 'active', 1, 'Required account', NULL, 'The foundation of your Motswedi membership. Every member must hold an Ordinary Savings account — it serves as your collateral for all loan products under the Society\'s 1:5 lending ratio, meaning you can borrow up to five times your Ordinary Savings balance.', '[{\"label\":\"Opening balance\",\"value\":\"P 100.00\",\"highlight\":false},{\"label\":\"Minimum balance\",\"value\":\"P 50.00\",\"highlight\":false},{\"label\":\"Interest rate\",\"value\":\"Minimum 5% p.a.\",\"highlight\":true},{\"label\":\"Withdrawal fee\",\"value\":\"P 20.00 per withdrawal\",\"highlight\":false},{\"label\":\"Loan collateral\",\"value\":\"Yes — all loan products\",\"highlight\":false},{\"label\":\"Lending ratio\",\"value\":\"Borrow up to 5× balance\",\"highlight\":false}]', 'Key benefits', '[\"Earn a minimum of 5% interest per annum on your balance\",\"Unlocks access to all six Motswedi loan products\",\"Withdraw funds at any time (P 20 fee applies)\",\"Balance grows as you save — increasing your borrowing power\"]', 'Open an account', 'Download the membership form and open your Ordinary Savings account today.', 'Get membership form', 'forms#membership', 1, 1, '2026-08-02 18:07:33', '2026-08-02 18:07:33', NULL, NULL, NULL),
(2, 'saye', 'Save As You Earn (SAYE)', 'A disciplined 24-month savings plan. Commit to a monthly contribution and earn a 15% bonus on top of the standard 5% p.a. interest at maturity — rewarding consistency.', 0.00, 0.00, 5.0000, 0, 0, 0, 24, 'active', 2, '24-month term + bonus', NULL, 'A disciplined savings plan designed to help you build a lump sum over 24 months. Commit to a monthly contribution and earn a 15% bonus on top of the standard interest rate at maturity — rewarding consistency.', '[{\"label\":\"Opening amount\",\"value\":\"Any amount\",\"highlight\":false},{\"label\":\"Minimum monthly\",\"value\":\"P 50.00\",\"highlight\":false},{\"label\":\"Interest rate\",\"value\":\"5% p.a. + 15% bonus at maturity\",\"highlight\":true},{\"label\":\"Term\",\"value\":\"24 months\",\"highlight\":false},{\"label\":\"Early withdrawal\",\"value\":\"Not permitted\",\"highlight\":false},{\"label\":\"Loan collateral\",\"value\":\"No\",\"highlight\":false}]', 'Key benefits', '[\"Earn 5% p.a. throughout the 24-month term\",\"Receive a 15% bonus on your total savings at maturity\",\"Flexible opening amount — start with whatever you have\",\"Builds long-term savings discipline with a guaranteed reward\"]', 'Start saving', 'Talk to us about opening a Save As You Earn account alongside your Ordinary Savings.', 'Contact us', 'contact', 1, 2, '2026-08-02 18:07:33', '2026-08-02 18:07:33', NULL, NULL, NULL),
(3, 'festive', 'Festive Savings', 'Plan ahead for the festive season. Matures on 30 November each year, giving you a lump sum for year-end expenses. Earn 4% p.a. while your festive fund grows.', 600.00, 0.00, 4.0000, 0, 0, 0, 0, 'active', 3, 'Matures 30 November', NULL, 'Plan ahead for the festive season. This account matures on 30 November each year, giving you a lump sum ready for year-end expenses. Regular monthly contributions keep the habit going year-round.', '[{\"label\":\"Lump sum opening\",\"value\":\"P 600.00\",\"highlight\":false},{\"label\":\"Minimum monthly\",\"value\":\"P 50.00\",\"highlight\":false},{\"label\":\"Interest rate\",\"value\":\"4% p.a.\",\"highlight\":true},{\"label\":\"Maturity date\",\"value\":\"30 November annually\",\"highlight\":false},{\"label\":\"Withdrawals\",\"value\":\"Not permitted before maturity\",\"highlight\":false},{\"label\":\"Loan collateral\",\"value\":\"No\",\"highlight\":false}]', 'Key benefits', '[\"Earn 4% p.a. while your festive fund grows\",\"Guaranteed payout on 30 November each year\",\"Encourages consistent monthly saving discipline\",\"Perfect for school fees, gifts and year-end costs\"]', 'Open Festive Savings', 'Start your festive fund today. Contact us or visit the office to open your account.', 'Contact us', 'contact', 1, 3, '2026-08-02 18:07:33', '2026-08-02 18:07:33', NULL, NULL, NULL),
(4, 'matshebetshebe', 'Matshebetshebe Savings', 'A fixed-term lump-sum investment account. Tiered interest rewards larger deposits — up to 5.5% p.a., the Society\'s highest savings rate. Ideal for bonuses, gratuities or windfalls.', 5000.00, 0.00, 5.5000, 0, 0, 0, 36, 'active', 4, '36-month fixed · Tiered rates', NULL, 'A fixed-term investment account for members who want to commit a lump sum for long-term growth. Tiered interest rates reward larger deposits, making this the Society\'s highest-earning savings product for those with capital to invest.', '[{\"label\":\"Opening deposit\",\"value\":\"P 5,000.00 (once-off lump sum)\",\"highlight\":false},{\"label\":\"Term\",\"value\":\"36 months (fixed)\",\"highlight\":false},{\"label\":\"Interest rate\",\"value\":\"3% – 5.5% p.a. (tiered)\",\"highlight\":true},{\"label\":\"Deposit type\",\"value\":\"Once-off lump sum\",\"highlight\":false},{\"label\":\"Early withdrawal\",\"value\":\"Not permitted\",\"highlight\":false},{\"label\":\"Loan collateral\",\"value\":\"No\",\"highlight\":false}]', 'Key benefits', '[\"Tiered interest: earn more as your deposit grows\",\"Up to 5.5% p.a. — the Society\'s highest savings rate\",\"Ideal for lump sums from bonuses, gratuities or windfalls\",\"Fixed term encourages long-term wealth building\"]', 'Invest your lump sum', 'Ask us about the full tiered rate table and open your Matshebetshebe account.', 'Enquire now', 'contact', 1, 4, '2026-08-02 18:07:33', '2026-08-02 18:07:33', NULL, NULL, NULL),
(5, 'transactional', 'Transactional Savings', 'An everyday-access account with no lock-in period. Not used as loan collateral — a flexible, interest-bearing holding account earning 3% p.a. Ideal for emergency funds or short-term goals.', 0.00, 50.00, 3.0000, 1, 0, 0, 0, 'active', 5, 'Flexible access anytime', NULL, 'An everyday savings account that lets you access your funds whenever you need them. Unlike the Ordinary Savings account, Transactional Savings is not used as loan collateral — it exists purely as a flexible, interest-bearing holding account.', '[{\"label\":\"Minimum balance\",\"value\":\"P 50.00\",\"highlight\":false},{\"label\":\"Interest rate\",\"value\":\"3% p.a.\",\"highlight\":true},{\"label\":\"Withdrawals\",\"value\":\"Anytime\",\"highlight\":false},{\"label\":\"Transaction fee\",\"value\":\"P 20.00 per withdrawal\",\"highlight\":false},{\"label\":\"Minimum monthly\",\"value\":\"No minimum requirement\",\"highlight\":false},{\"label\":\"Loan collateral\",\"value\":\"No\",\"highlight\":false}]', 'Key benefits', '[\"Access your funds at any time with no lock-in period\",\"Earn 3% p.a. even on your everyday balance\",\"No minimum monthly contribution required\",\"Ideal for emergency funds or short-term saving goals\"]', 'Open Transactional Savings', 'A flexible account alongside your Ordinary Savings for day-to-day needs.', 'Contact us', 'contact', 1, 5, '2026-08-02 18:07:33', '2026-08-02 18:07:33', NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `savings_transaction`
--

CREATE TABLE `savings_transaction` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `txn_ref` varchar(30) NOT NULL,
  `account_id` bigint(20) UNSIGNED NOT NULL,
  `txn_type` enum('deposit','withdrawal','interest','transfer_in','transfer_out','fee','adjustment','reversal') NOT NULL,
  `amount` decimal(15,2) NOT NULL,
  `balance_after` decimal(15,2) NOT NULL,
  `value_date` date NOT NULL,
  `channel` enum('cash','stop_order','eft','payroll','transfer','system') NOT NULL DEFAULT 'cash',
  `description` varchar(255) DEFAULT NULL,
  `related_account_id` bigint(20) UNSIGNED DEFAULT NULL,
  `reverses_txn_id` bigint(20) UNSIGNED DEFAULT NULL,
  `status` enum('pending','posted','reversed','rejected') NOT NULL DEFAULT 'posted',
  `verified_by` bigint(20) UNSIGNED DEFAULT NULL,
  `verified_at` datetime DEFAULT NULL,
  `rejection_reason` varchar(255) DEFAULT NULL,
  `posted_by` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `site_setting`
--

CREATE TABLE `site_setting` (
  `setting_key` varchar(80) NOT NULL,
  `value` text DEFAULT NULL,
  `data_type` enum('string','int','decimal','bool','json') NOT NULL DEFAULT 'string',
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `updated_by` bigint(20) UNSIGNED DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `site_setting`
--

INSERT INTO `site_setting` (`setting_key`, `value`, `data_type`, `updated_at`, `updated_by`) VALUES
('contact_address', 'Zambezi Towers, 5th Floor, Gaborone Central Business District', 'string', '2026-08-02 18:07:33', NULL),
('contact_email', 'info@motswedisaccos.co.bw', 'string', '2026-08-02 18:07:33', NULL),
('contact_fax', '(+267) 390 8228', 'string', '2026-08-02 18:07:33', NULL),
('contact_postal', 'P.O. Box 81027, Gaborone', 'string', '2026-08-02 18:07:33', NULL),
('contact_tel', '(+267) 390 8227', 'string', '2026-08-02 18:07:33', NULL),
('currency_code', 'BWP', 'string', '2026-08-02 18:07:33', NULL),
('currency_symbol', 'P', 'string', '2026-08-02 18:07:33', NULL),
('default_lending_ratio', '5', 'int', '2026-08-02 18:07:33', NULL),
('funeral_underwriter', 'Botswana Life', 'string', '2026-08-02 18:07:33', NULL),
('leave_statutory_min_days', '15', 'int', '2026-08-02 18:07:33', NULL),
('login_lockout_minutes', '15', 'int', '2026-08-02 18:07:33', NULL),
('login_max_attempts', '5', 'int', '2026-08-02 18:07:33', NULL),
('org_established', '1985', 'int', '2026-08-02 18:07:33', NULL),
('org_name', 'Motswedi Savings and Credit Co-operative Society', 'string', '2026-08-02 18:07:33', NULL),
('org_short_name', 'Motswedi SACCOS', 'string', '2026-08-02 18:07:33', NULL),
('payroll_tax_bands_confirmed', '0', 'string', '2026-08-02 18:07:33', NULL),
('product_term_medium_max_months', '36', 'int', '2026-08-02 18:07:33', NULL),
('product_term_short_max_months', '12', 'int', '2026-08-02 18:07:33', NULL),
('public_holidays_confirmed', '0', 'string', '2026-08-02 18:07:33', NULL),
('schema_version', '1.1.0', 'string', '2026-08-02 18:07:33', NULL),
('social_facebook', '', 'string', '2026-08-02 20:45:57', NULL),
('social_instagram', '', 'string', '2026-08-02 20:43:05', NULL),
('social_linkedin', '', 'string', '2026-08-02 20:45:57', NULL),
('social_whatsapp', '', 'string', '2026-08-02 20:45:57', NULL),
('social_x', '', 'string', '2026-08-02 20:45:57', NULL),
('social_youtube', '', 'string', '2026-08-02 20:43:05', NULL),
('vat_rate', '14.00', 'decimal', '2026-08-02 18:07:33', NULL),
('website_url', 'http://www.motswedisaccos.co.bw', 'string', '2026-08-02 18:07:33', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `staff_access_review`
--

CREATE TABLE `staff_access_review` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `staff_user_id` bigint(20) UNSIGNED NOT NULL,
  `reviewed_by` bigint(20) UNSIGNED DEFAULT NULL,
  `reviewed_at` datetime NOT NULL DEFAULT current_timestamp(),
  `outcome` enum('confirmed','changed','revoked') NOT NULL DEFAULT 'confirmed',
  `roles_snapshot` varchar(500) DEFAULT NULL,
  `notes` varchar(500) DEFAULT NULL,
  `next_review_due` date DEFAULT NULL,
  `acknowledged_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `staff_address`
--

CREATE TABLE `staff_address` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `staff_user_id` bigint(20) UNSIGNED NOT NULL,
  `plot_number` varchar(40) DEFAULT NULL,
  `ward` varchar(80) DEFAULT NULL,
  `village_or_town` varchar(80) DEFAULT NULL,
  `district` varchar(80) DEFAULT NULL,
  `physical_address_line2` varchar(255) DEFAULT NULL,
  `postal_address` varchar(255) DEFAULT NULL,
  `postal_city` varchar(80) DEFAULT NULL,
  `country` varchar(60) NOT NULL DEFAULT 'Botswana',
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `staff_bank_account`
--

CREATE TABLE `staff_bank_account` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `staff_user_id` bigint(20) UNSIGNED NOT NULL,
  `bank_name` varchar(120) NOT NULL,
  `branch_name` varchar(120) DEFAULT NULL,
  `branch_code` varchar(20) DEFAULT NULL,
  `account_number` varchar(40) NOT NULL,
  `account_type` enum('savings','current','transmission') NOT NULL DEFAULT 'savings',
  `account_holder` varchar(160) DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `staff_category`
--

CREATE TABLE `staff_category` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `code` varchar(50) NOT NULL,
  `name` varchar(100) NOT NULL,
  `description` varchar(255) DEFAULT NULL,
  `is_system` tinyint(1) NOT NULL DEFAULT 0,
  `display_order` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `staff_category`
--

INSERT INTO `staff_category` (`id`, `code`, `name`, `description`, `is_system`, `display_order`, `created_at`, `updated_at`) VALUES
(1, 'front_store', 'Front Store Staff', 'Front counter: member registration, account opening, deposits', 1, 1, '2026-08-02 18:07:33', '2026-08-02 18:07:33'),
(2, 'back_office', 'Back Office Staff', 'Verification, approvals, loan administration and accounting', 1, 2, '2026-08-02 18:07:33', '2026-08-02 18:07:33'),
(3, 'web_content', 'Website Content Staff', 'Public website content: forms, gallery, announcements', 1, 3, '2026-08-02 18:07:33', '2026-08-02 18:07:33'),
(4, 'human_resource', 'Human Resource Staff', 'Staff users, vacancies and job applications', 1, 4, '2026-08-02 18:07:33', '2026-08-02 18:07:33'),
(5, 'management', 'Management Staff', 'Oversight, reporting and system administration', 1, 5, '2026-08-02 18:07:33', '2026-08-02 18:07:33'),
(6, 'finance', 'Finance & Accounting Staff', 'Bookkeeping, general ledger, billing and VAT', 1, 6, '2026-08-02 18:07:33', '2026-08-02 18:07:33'),
(7, 'banking', 'Banking & Treasury Staff', 'Tills and cash-ups, bank accounts, transfers and payment runs', 1, 7, '2026-08-02 18:07:33', '2026-08-02 18:07:33');

-- --------------------------------------------------------

--
-- Table structure for table `staff_category_member`
--

CREATE TABLE `staff_category_member` (
  `staff_user_id` bigint(20) UNSIGNED NOT NULL,
  `category_id` bigint(20) UNSIGNED NOT NULL,
  `is_supervisor` tinyint(1) NOT NULL DEFAULT 0,
  `assigned_at` datetime NOT NULL DEFAULT current_timestamp(),
  `assigned_by` bigint(20) UNSIGNED DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `staff_category_role`
--

CREATE TABLE `staff_category_role` (
  `category_id` bigint(20) UNSIGNED NOT NULL,
  `role_id` bigint(20) UNSIGNED NOT NULL,
  `applies_to` enum('all_members','supervisor_only') NOT NULL DEFAULT 'all_members'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `staff_category_role`
--

INSERT INTO `staff_category_role` (`category_id`, `role_id`, `applies_to`) VALUES
(1, 5, 'all_members'),
(1, 6, 'all_members'),
(1, 10, 'supervisor_only'),
(2, 3, 'all_members'),
(2, 4, 'all_members'),
(2, 11, 'supervisor_only'),
(3, 8, 'all_members'),
(3, 12, 'supervisor_only'),
(4, 7, 'all_members'),
(4, 13, 'supervisor_only'),
(5, 2, 'all_members'),
(5, 9, 'all_members'),
(5, 14, 'supervisor_only'),
(6, 15, 'all_members'),
(6, 16, 'supervisor_only'),
(7, 17, 'all_members'),
(7, 19, 'supervisor_only');

-- --------------------------------------------------------

--
-- Table structure for table `staff_change_request`
--

CREATE TABLE `staff_change_request` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `staff_user_id` bigint(20) UNSIGNED NOT NULL,
  `request_type` enum('contact','address','next_of_kin','bank_account','identity_document') NOT NULL,
  `payload` text NOT NULL,
  `reason` varchar(500) DEFAULT NULL,
  `supporting_document_id` bigint(20) UNSIGNED DEFAULT NULL,
  `status` enum('pending','approved','rejected','withdrawn') NOT NULL DEFAULT 'pending',
  `submitted_at` datetime NOT NULL DEFAULT current_timestamp(),
  `decided_by` bigint(20) UNSIGNED DEFAULT NULL,
  `decided_at` datetime DEFAULT NULL,
  `decision_notes` varchar(500) DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `staff_claim`
--

CREATE TABLE `staff_claim` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `reference` varchar(24) NOT NULL,
  `staff_user_id` bigint(20) UNSIGNED NOT NULL,
  `claim_date` date NOT NULL,
  `description` varchar(255) NOT NULL,
  `expense_account_code` varchar(10) NOT NULL,
  `amount` decimal(15,2) NOT NULL,
  `status` enum('submitted','approved','rejected','paid','cancelled') NOT NULL DEFAULT 'submitted',
  `approved_by` bigint(20) UNSIGNED DEFAULT NULL,
  `approved_at` datetime DEFAULT NULL,
  `rejection_reason` varchar(255) DEFAULT NULL,
  `paid_via` enum('bank','imprest') DEFAULT NULL,
  `paid_bank_id` bigint(20) UNSIGNED DEFAULT NULL,
  `paid_fund_id` bigint(20) UNSIGNED DEFAULT NULL,
  `paid_by` bigint(20) UNSIGNED DEFAULT NULL,
  `paid_at` datetime DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `deleted_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `staff_declaration`
--

CREATE TABLE `staff_declaration` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `staff_user_id` bigint(20) UNSIGNED NOT NULL,
  `declaration_type` enum('fit_and_proper','conflict_of_interest','related_party','confidentiality','code_of_conduct','insolvency') NOT NULL,
  `period_year` smallint(5) UNSIGNED NOT NULL,
  `declared_at` date NOT NULL,
  `has_disclosure` tinyint(1) NOT NULL DEFAULT 0,
  `details` varchar(500) DEFAULT NULL,
  `recorded_by` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `staff_employment`
--

CREATE TABLE `staff_employment` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `staff_user_id` bigint(20) UNSIGNED NOT NULL,
  `job_title` varchar(120) DEFAULT NULL,
  `department` varchar(120) DEFAULT NULL,
  `employment_type` enum('permanent','fixed_term','probation','intern','contractor') DEFAULT NULL,
  `start_date` date DEFAULT NULL,
  `probation_end_date` date DEFAULT NULL,
  `contract_end_date` date DEFAULT NULL,
  `reports_to_id` bigint(20) UNSIGNED DEFAULT NULL,
  `basic_salary` decimal(15,2) DEFAULT NULL,
  `pay_frequency` enum('monthly','fortnightly','weekly') NOT NULL DEFAULT 'monthly',
  `tax_number` varchar(40) DEFAULT NULL,
  `exit_date` date DEFAULT NULL,
  `exit_reason` varchar(255) DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `staff_identity_document`
--

CREATE TABLE `staff_identity_document` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `staff_user_id` bigint(20) UNSIGNED NOT NULL,
  `doc_type` enum('national_id','passport','drivers_license','birth_certificate','work_permit','residence_permit') NOT NULL,
  `doc_number` varchar(30) NOT NULL,
  `issuing_country` varchar(60) DEFAULT 'Botswana',
  `issue_date` date DEFAULT NULL,
  `expiry_date` date DEFAULT NULL,
  `status` enum('current','expired','superseded','lost') NOT NULL DEFAULT 'current',
  `notes` varchar(255) DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `staff_payroll_item`
--

CREATE TABLE `staff_payroll_item` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `staff_user_id` bigint(20) UNSIGNED NOT NULL,
  `item_kind` enum('earning','deduction') NOT NULL,
  `earning_type_id` bigint(20) UNSIGNED DEFAULT NULL,
  `deduction_type_id` bigint(20) UNSIGNED DEFAULT NULL,
  `amount` decimal(15,2) NOT NULL,
  `effective_from` date NOT NULL,
  `effective_to` date DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `staff_qualification`
--

CREATE TABLE `staff_qualification` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `staff_user_id` bigint(20) UNSIGNED NOT NULL,
  `qualification_type` enum('certificate','diploma','degree','postgraduate','professional','other') NOT NULL DEFAULT 'certificate',
  `title` varchar(160) NOT NULL,
  `institution` varchar(160) DEFAULT NULL,
  `year_obtained` smallint(5) UNSIGNED DEFAULT NULL,
  `registration_no` varchar(60) DEFAULT NULL,
  `expiry_date` date DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `staff_related_person`
--

CREATE TABLE `staff_related_person` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `staff_user_id` bigint(20) UNSIGNED NOT NULL,
  `role` enum('next_of_kin','emergency_contact') NOT NULL,
  `full_name` varchar(160) NOT NULL,
  `relationship` varchar(60) DEFAULT NULL,
  `national_id` varchar(20) DEFAULT NULL,
  `primary_phone` varchar(30) DEFAULT NULL,
  `secondary_phone` varchar(30) DEFAULT NULL,
  `email` varchar(150) DEFAULT NULL,
  `physical_address` varchar(255) DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `staff_user`
--

CREATE TABLE `staff_user` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `employee_no` varchar(30) NOT NULL,
  `first_name` varchar(80) NOT NULL,
  `last_name` varchar(80) NOT NULL,
  `email` varchar(150) NOT NULL,
  `phone` varchar(30) DEFAULT NULL,
  `password_hash` varchar(255) NOT NULL,
  `status` enum('pending_verification','active','suspended','disabled') NOT NULL DEFAULT 'pending_verification',
  `verified_by` bigint(20) UNSIGNED DEFAULT NULL,
  `verified_at` datetime DEFAULT NULL,
  `must_change_password` tinyint(1) NOT NULL DEFAULT 1,
  `failed_attempts` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `locked_until` datetime DEFAULT NULL,
  `last_login_at` datetime DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `created_by` bigint(20) UNSIGNED DEFAULT NULL,
  `updated_by` bigint(20) UNSIGNED DEFAULT NULL,
  `deleted_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `staff_user`
--

INSERT INTO `staff_user` (`id`, `employee_no`, `first_name`, `last_name`, `email`, `phone`, `password_hash`, `status`, `verified_by`, `verified_at`, `must_change_password`, `failed_attempts`, `locked_until`, `last_login_at`, `created_at`, `updated_at`, `created_by`, `updated_by`, `deleted_at`) VALUES
(1, 'EMP-0001', 'System', 'Administrator', 'admin@motswedisaccos.co.bw', NULL, '$2y$10$Vpt/MqnzjMknpB3ZD2q4Lu.u3J44JPYzjMQ5EY2YDUvA1zQEO1tRy', 'active', NULL, '2026-08-02 18:07:33', 0, 0, NULL, '2026-08-04 01:34:23', '2026-08-02 18:07:33', '2026-08-04 01:34:23', NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `staff_user_role`
--

CREATE TABLE `staff_user_role` (
  `staff_user_id` bigint(20) UNSIGNED NOT NULL,
  `role_id` bigint(20) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `staff_user_role`
--

INSERT INTO `staff_user_role` (`staff_user_id`, `role_id`) VALUES
(1, 1);

-- --------------------------------------------------------

--
-- Table structure for table `stock_item`
--

CREATE TABLE `stock_item` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `code` varchar(24) NOT NULL,
  `name` varchar(150) NOT NULL,
  `unit` varchar(20) NOT NULL DEFAULT 'each',
  `reorder_level` decimal(12,2) NOT NULL DEFAULT 0.00,
  `quantity_on_hand` decimal(12,2) NOT NULL DEFAULT 0.00,
  `unit_cost` decimal(15,4) NOT NULL DEFAULT 0.0000,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `created_by` bigint(20) UNSIGNED DEFAULT NULL,
  `updated_by` bigint(20) UNSIGNED DEFAULT NULL,
  `deleted_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `stock_movement`
--

CREATE TABLE `stock_movement` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `stock_item_id` bigint(20) UNSIGNED NOT NULL,
  `movement_type` enum('receipt','issue','write_off','write_on') NOT NULL,
  `quantity` decimal(12,2) NOT NULL,
  `unit_cost` decimal(15,4) NOT NULL,
  `total_value` decimal(15,2) NOT NULL,
  `requisition_id` bigint(20) UNSIGNED DEFAULT NULL,
  `journal_entry_id` bigint(20) UNSIGNED DEFAULT NULL,
  `notes` varchar(255) DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `created_by` bigint(20) UNSIGNED DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `store_requisition`
--

CREATE TABLE `store_requisition` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `reference` varchar(24) NOT NULL,
  `requested_by` bigint(20) UNSIGNED NOT NULL,
  `purpose` varchar(255) NOT NULL,
  `status` enum('requested','approved','issued','rejected','cancelled') NOT NULL DEFAULT 'requested',
  `decided_by` bigint(20) UNSIGNED DEFAULT NULL,
  `decided_at` datetime DEFAULT NULL,
  `issued_by` bigint(20) UNSIGNED DEFAULT NULL,
  `issued_at` datetime DEFAULT NULL,
  `rejection_reason` varchar(255) DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `deleted_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `store_requisition_line`
--

CREATE TABLE `store_requisition_line` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `requisition_id` bigint(20) UNSIGNED NOT NULL,
  `stock_item_id` bigint(20) UNSIGNED NOT NULL,
  `quantity` decimal(12,2) NOT NULL,
  `quantity_issued` decimal(12,2) NOT NULL DEFAULT 0.00
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `supplier`
--

CREATE TABLE `supplier` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(150) NOT NULL,
  `contact_person` varchar(150) DEFAULT NULL,
  `email` varchar(150) DEFAULT NULL,
  `phone` varchar(30) DEFAULT NULL,
  `vat_number` varchar(40) DEFAULT NULL,
  `registration_no` varchar(60) DEFAULT NULL,
  `physical_address` varchar(255) DEFAULT NULL,
  `postal_address` varchar(255) DEFAULT NULL,
  `bank_name` varchar(120) DEFAULT NULL,
  `account_number` varchar(40) DEFAULT NULL,
  `status` enum('pending_approval','approved','suspended') NOT NULL DEFAULT 'pending_approval',
  `approved_by` bigint(20) UNSIGNED DEFAULT NULL,
  `approved_at` datetime DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `created_by` bigint(20) UNSIGNED DEFAULT NULL,
  `updated_by` bigint(20) UNSIGNED DEFAULT NULL,
  `deleted_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `supplier_invoice`
--

CREATE TABLE `supplier_invoice` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `reference` varchar(24) NOT NULL,
  `supplier_id` bigint(20) UNSIGNED NOT NULL,
  `supplier_invoice_no` varchar(60) DEFAULT NULL,
  `invoice_date` date NOT NULL,
  `due_date` date NOT NULL,
  `description` varchar(255) NOT NULL,
  `expense_account_code` varchar(10) NOT NULL,
  `net_amount` decimal(15,2) NOT NULL DEFAULT 0.00,
  `vat_amount` decimal(15,2) NOT NULL DEFAULT 0.00,
  `total_amount` decimal(15,2) NOT NULL DEFAULT 0.00,
  `amount_paid` decimal(15,2) NOT NULL DEFAULT 0.00,
  `status` enum('awaiting_approval','approved','paid','rejected','cancelled') NOT NULL DEFAULT 'awaiting_approval',
  `approved_by` bigint(20) UNSIGNED DEFAULT NULL,
  `approved_at` datetime DEFAULT NULL,
  `paid_by` bigint(20) UNSIGNED DEFAULT NULL,
  `paid_at` datetime DEFAULT NULL,
  `paid_from_bank_id` bigint(20) UNSIGNED DEFAULT NULL,
  `rejection_reason` varchar(255) DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `created_by` bigint(20) UNSIGNED DEFAULT NULL,
  `updated_by` bigint(20) UNSIGNED DEFAULT NULL,
  `deleted_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `supplier_person`
--

CREATE TABLE `supplier_person` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `supplier_id` bigint(20) UNSIGNED NOT NULL,
  `role` enum('director','shareholder') NOT NULL,
  `full_name` varchar(150) NOT NULL,
  `national_id` varchar(30) DEFAULT NULL,
  `shareholding_percent` decimal(5,2) DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `created_by` bigint(20) UNSIGNED DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `ticket`
--

CREATE TABLE `ticket` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `reference` varchar(24) NOT NULL,
  `member_id` bigint(20) UNSIGNED NOT NULL,
  `subject` varchar(160) NOT NULL,
  `category` enum('general','savings','loans','funeral','documents','application','complaint') NOT NULL DEFAULT 'general',
  `status` enum('awaiting_staff','awaiting_member','resolved','closed') NOT NULL DEFAULT 'awaiting_staff',
  `member_archived_at` datetime DEFAULT NULL,
  `priority` enum('low','normal','high') NOT NULL DEFAULT 'normal',
  `assigned_to` bigint(20) UNSIGNED DEFAULT NULL,
  `application_id` bigint(20) UNSIGNED DEFAULT NULL,
  `last_message_at` datetime DEFAULT NULL,
  `closed_at` datetime DEFAULT NULL,
  `closed_by` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `deleted_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `ticket`
--

INSERT INTO `ticket` (`id`, `reference`, `member_id`, `subject`, `category`, `status`, `member_archived_at`, `priority`, `assigned_to`, `application_id`, `last_message_at`, `closed_at`, `closed_by`, `created_at`, `updated_at`, `deleted_at`) VALUES
(2, 'TKT000001', 1, 'When will my loan be assessed?', 'loans', 'awaiting_member', NULL, 'normal', 1, NULL, '2026-08-03 00:30:44', NULL, NULL, '2026-08-03 00:30:44', '2026-08-03 13:56:49', NULL),
(3, 'TKT000002', 1, 'Can I change my monthly contribution?', 'savings', 'awaiting_staff', NULL, 'normal', 1, NULL, '2026-08-03 11:53:21', NULL, NULL, '2026-08-03 00:36:16', '2026-08-03 11:53:21', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `ticket_message`
--

CREATE TABLE `ticket_message` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `ticket_id` bigint(20) UNSIGNED NOT NULL,
  `author_type` enum('member','staff') NOT NULL,
  `author_member_id` bigint(20) UNSIGNED DEFAULT NULL,
  `author_staff_id` bigint(20) UNSIGNED DEFAULT NULL,
  `body` text NOT NULL,
  `read_at` datetime DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ;

--
-- Dumping data for table `ticket_message`
--

INSERT INTO `ticket_message` (`id`, `ticket_id`, `author_type`, `author_member_id`, `author_staff_id`, `body`, `read_at`, `created_at`) VALUES
(1, 2, 'member', 1, NULL, 'I applied last week under LAP000001.', NULL, '2026-08-03 00:30:44'),
(2, 2, 'staff', NULL, 1, 'Assessments run on Tuesdays. Yours is in this week\'s batch.', '2026-08-03 00:30:44', '2026-08-03 00:30:44'),
(4, 3, 'member', 1, NULL, 'I would like to increase it from P750 to P1,000 from next month.', NULL, '2026-08-03 00:36:16'),
(5, 3, 'staff', NULL, 1, 'Yes — we will action it from the 1st. No form needed.', '2026-08-03 00:36:16', '2026-08-03 00:36:16'),
(11, 3, 'member', 1, NULL, 'jgjkg', NULL, '2026-08-03 11:28:38'),
(12, 3, 'member', 1, NULL, 'nvmhvhm,', NULL, '2026-08-03 11:53:21');

-- --------------------------------------------------------

--
-- Table structure for table `till`
--

CREATE TABLE `till` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `code` varchar(20) NOT NULL,
  `name` varchar(120) NOT NULL,
  `location` varchar(120) DEFAULT NULL,
  `gl_account_code` varchar(10) NOT NULL DEFAULT '1010',
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `till`
--

INSERT INTO `till` (`id`, `code`, `name`, `location`, `gl_account_code`, `is_active`, `created_at`, `updated_at`) VALUES
(1, 'TILL-01', 'Front Counter Till 1', 'Head Office', '1010', 1, '2026-08-02 18:07:33', '2026-08-02 18:07:33');

-- --------------------------------------------------------

--
-- Table structure for table `till_session`
--

CREATE TABLE `till_session` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `reference` varchar(24) NOT NULL,
  `till_id` bigint(20) UNSIGNED NOT NULL,
  `cashier_id` bigint(20) UNSIGNED NOT NULL,
  `opened_at` datetime NOT NULL DEFAULT current_timestamp(),
  `opening_float` decimal(15,2) NOT NULL DEFAULT 0.00,
  `closed_at` datetime DEFAULT NULL,
  `counted_amount` decimal(15,2) DEFAULT NULL,
  `expected_amount` decimal(15,2) DEFAULT NULL,
  `variance` decimal(15,2) DEFAULT NULL,
  `status` enum('open','counted','verified') NOT NULL DEFAULT 'open',
  `verified_by` bigint(20) UNSIGNED DEFAULT NULL,
  `verified_at` datetime DEFAULT NULL,
  `notes` varchar(500) DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `open_till_id` bigint(20) UNSIGNED GENERATED ALWAYS AS (if(`status` = 'open',`till_id`,NULL)) VIRTUAL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `till_transaction`
--

CREATE TABLE `till_transaction` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `till_session_id` bigint(20) UNSIGNED NOT NULL,
  `direction` enum('in','out') NOT NULL,
  `amount` decimal(15,2) NOT NULL,
  `source_type` varchar(40) NOT NULL,
  `source_id` bigint(20) UNSIGNED DEFAULT NULL,
  `description` varchar(255) DEFAULT NULL,
  `authorised_by` bigint(20) UNSIGNED DEFAULT NULL,
  `created_by` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `vacancy`
--

CREATE TABLE `vacancy` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `ref_no` varchar(30) NOT NULL,
  `title` varchar(200) NOT NULL,
  `department` varchar(120) DEFAULT NULL,
  `location` varchar(120) DEFAULT NULL,
  `employment_type` enum('permanent','contract','temporary','internship') NOT NULL DEFAULT 'permanent',
  `description` text DEFAULT NULL,
  `requirements` text DEFAULT NULL,
  `salary_range` varchar(80) DEFAULT NULL,
  `closing_date` date DEFAULT NULL,
  `status` enum('draft','open','closed','filled') NOT NULL DEFAULT 'draft',
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `created_by` bigint(20) UNSIGNED DEFAULT NULL,
  `updated_by` bigint(20) UNSIGNED DEFAULT NULL,
  `deleted_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `vacancy`
--

INSERT INTO `vacancy` (`id`, `ref_no`, `title`, `department`, `location`, `employment_type`, `description`, `requirements`, `salary_range`, `closing_date`, `status`, `created_at`, `updated_at`, `created_by`, `updated_by`, `deleted_at`) VALUES
(1, 'VAC0001', 'Loans Officer', 'Finance & Lending', 'Gaborone', 'permanent', 'We are looking for a detail-oriented Loans Officer to process and manage member loan applications across all six Motswedi loan products. The successful candidate will assess applications, verify documents, liaise with payroll offices and maintain accurate loan records.', 'Diploma or degree in Finance, Accounting or related field; minimum 2 years\' experience in a financial services environment; strong numerical and communication skills; knowledge of co-operative principles an advantage; Botswana citizen or permanent resident.', NULL, '2026-07-31', 'open', '2026-08-02 18:07:33', '2026-08-02 20:45:57', NULL, NULL, NULL),
(2, 'VAC0002', 'Member Services Clerk', 'Member Services', 'Gaborone', 'permanent', 'The Member Services Clerk is the first point of contact for members visiting or calling the Society office. You will assist members with account queries, form completion, savings withdrawals and general enquiries — delivering a friendly and professional service at all times.', 'Certificate or diploma in Business/Office Administration; strong interpersonal and communication skills; computer literate; customer-service orientation; Botswana citizen or permanent resident.', NULL, '2026-07-31', 'open', '2026-08-02 18:07:33', '2026-08-02 20:45:57', NULL, NULL, NULL);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `accounting_period`
--
ALTER TABLE `accounting_period`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_period_code` (`period_code`),
  ADD KEY `ix_period_range` (`start_date`,`end_date`,`status`),
  ADD KEY `fk_period_closer` (`closed_by`),
  ADD KEY `fk_period_reopener` (`reopened_by`);

--
-- Indexes for table `announcement`
--
ALTER TABLE `announcement`
  ADD PRIMARY KEY (`id`),
  ADD KEY `ix_announcement_pub` (`is_published`,`publish_from`),
  ADD KEY `fk_ann_created_by` (`created_by`),
  ADD KEY `fk_ann_updated_by` (`updated_by`);

--
-- Indexes for table `api_token`
--
ALTER TABLE `api_token`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_api_token_hash` (`token_hash`),
  ADD KEY `ix_api_token_staff` (`staff_user_id`),
  ADD KEY `fk_api_token_creator` (`created_by`);

--
-- Indexes for table `audience`
--
ALTER TABLE `audience`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_audience_code` (`code`);

--
-- Indexes for table `audit_log`
--
ALTER TABLE `audit_log`
  ADD PRIMARY KEY (`id`),
  ADD KEY `ix_audit_actor` (`actor_type`,`actor_id`),
  ADD KEY `ix_audit_entity` (`entity_type`,`entity_id`),
  ADD KEY `ix_audit_created` (`created_at`);

--
-- Indexes for table `bank_account`
--
ALTER TABLE `bank_account`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_bank_gl` (`gl_account_code`),
  ADD UNIQUE KEY `uq_bank_account_number` (`bank_name`,`account_number`),
  ADD UNIQUE KEY `uq_bank_one_default` (`default_flag`);

--
-- Indexes for table `bank_statement_line`
--
ALTER TABLE `bank_statement_line`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_bsl_journal_line` (`journal_line_id`),
  ADD KEY `ix_bsl_account` (`bank_account_id`,`status`,`statement_date`),
  ADD KEY `fk_bsl_recon` (`reconciled_by`);

--
-- Indexes for table `billing`
--
ALTER TABLE `billing`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_billing_invoice_no` (`invoice_no`),
  ADD KEY `ix_billing_member` (`member_id`),
  ADD KEY `ix_billing_related` (`related_type`,`related_id`),
  ADD KEY `fk_billing_feetype` (`fee_type_id`),
  ADD KEY `fk_billing_journal` (`journal_entry_id`),
  ADD KEY `fk_billing_created_by` (`created_by`);

--
-- Indexes for table `cash_movement`
--
ALTER TABLE `cash_movement`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_cash_movement_ref` (`reference`),
  ADD KEY `ix_cash_movement_status` (`status`,`created_at`),
  ADD KEY `fk_cm_from_till` (`from_till_id`),
  ADD KEY `fk_cm_from_bank` (`from_bank_id`),
  ADD KEY `fk_cm_to_till` (`to_till_id`),
  ADD KEY `fk_cm_to_bank` (`to_bank_id`),
  ADD KEY `fk_cm_capturer` (`captured_by`),
  ADD KEY `fk_cm_authoriser` (`authorised_by`);

--
-- Indexes for table `deduction_type`
--
ALTER TABLE `deduction_type`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_deduction_code` (`code`);

--
-- Indexes for table `depreciation_charge`
--
ALTER TABLE `depreciation_charge`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_dep_asset_month` (`fixed_asset_id`,`period_month`),
  ADD KEY `fk_dep_entry` (`journal_entry_id`);

--
-- Indexes for table `document`
--
ALTER TABLE `document`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_document_doc_no` (`doc_no`),
  ADD KEY `ix_document_owner` (`owner_type`,`owner_id`),
  ADD KEY `ix_document_status` (`status`),
  ADD KEY `fk_document_verified_by` (`verified_by`);

--
-- Indexes for table `earning_type`
--
ALTER TABLE `earning_type`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_earning_code` (`code`);

--
-- Indexes for table `employer`
--
ALTER TABLE `employer`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_employer_name` (`name`);

--
-- Indexes for table `employer_remittance`
--
ALTER TABLE `employer_remittance`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_remit_ref` (`reference`),
  ADD UNIQUE KEY `uq_remit_employer_month` (`employer_id`,`period_month`),
  ADD KEY `ix_remit_status` (`status`),
  ADD KEY `fk_remit_created_by` (`created_by`),
  ADD KEY `fk_remit_updated_by` (`updated_by`);

--
-- Indexes for table `employer_remittance_line`
--
ALTER TABLE `employer_remittance_line`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_remit_line` (`remittance_id`,`member_id`),
  ADD KEY `ix_remit_line_member` (`member_id`),
  ADD KEY `fk_remit_line_sav` (`savings_account_id`),
  ADD KEY `fk_remit_line_loan` (`loan_id`);

--
-- Indexes for table `enquiry`
--
ALTER TABLE `enquiry`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_enquiry_ref` (`ref_no`),
  ADD KEY `ix_enquiry_status` (`status`),
  ADD KEY `ix_enquiry_assigned` (`assigned_to`),
  ADD KEY `fk_enquiry_responded` (`responded_by`);

--
-- Indexes for table `fee_type`
--
ALTER TABLE `fee_type`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_fee_type_code` (`code`);

--
-- Indexes for table `fixed_asset`
--
ALTER TABLE `fixed_asset`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_asset_tag` (`asset_tag`),
  ADD KEY `ix_asset_status` (`status`),
  ADD KEY `fk_asset_supplier` (`supplier_id`),
  ADD KEY `fk_asset_created_by` (`created_by`),
  ADD KEY `fk_asset_updated_by` (`updated_by`);

--
-- Indexes for table `form_category`
--
ALTER TABLE `form_category`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_form_category_code` (`code`);

--
-- Indexes for table `form_document`
--
ALTER TABLE `form_document`
  ADD PRIMARY KEY (`id`),
  ADD KEY `ix_form_category` (`category_id`),
  ADD KEY `fk_form_created_by` (`created_by`),
  ADD KEY `fk_form_updated_by` (`updated_by`);

--
-- Indexes for table `funeral_claim`
--
ALTER TABLE `funeral_claim`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_funeral_claim_no` (`claim_no`),
  ADD KEY `ix_fclaim_policy` (`policy_id`),
  ADD KEY `fk_fclaim_decidedby` (`decided_by`),
  ADD KEY `fk_fclaim_paidby` (`paid_by`),
  ADD KEY `fk_fclaim_createdby` (`created_by`);

--
-- Indexes for table `funeral_dependent`
--
ALTER TABLE `funeral_dependent`
  ADD PRIMARY KEY (`id`),
  ADD KEY `ix_fdep_policy` (`policy_id`);

--
-- Indexes for table `funeral_policy`
--
ALTER TABLE `funeral_policy`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_funeral_policy_no` (`policy_no`),
  ADD KEY `ix_fpolicy_member` (`member_id`),
  ADD KEY `ix_fpolicy_scheme` (`scheme_id`),
  ADD KEY `fk_fpolicy_created_by` (`created_by`),
  ADD KEY `fk_fpolicy_updated_by` (`updated_by`);

--
-- Indexes for table `funeral_premium_payment`
--
ALTER TABLE `funeral_premium_payment`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_premium_policy_period` (`policy_id`,`period_month`),
  ADD KEY `fk_premium_postedby` (`posted_by`);

--
-- Indexes for table `funeral_scheme`
--
ALTER TABLE `funeral_scheme`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_funeral_scheme_code` (`code`),
  ADD UNIQUE KEY `uq_funeral_scheme_catalogue` (`catalogue_id`);

--
-- Indexes for table `gallery_category`
--
ALTER TABLE `gallery_category`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_gallery_category_code` (`code`);

--
-- Indexes for table `gallery_image`
--
ALTER TABLE `gallery_image`
  ADD PRIMARY KEY (`id`),
  ADD KEY `ix_gallery_category` (`category_id`),
  ADD KEY `fk_gallery_created_by` (`created_by`),
  ADD KEY `fk_gallery_updated_by` (`updated_by`);

--
-- Indexes for table `gl_account`
--
ALTER TABLE `gl_account`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_gl_account_code` (`code`);

--
-- Indexes for table `imprest_fund`
--
ALTER TABLE `imprest_fund`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_imprest_name` (`name`),
  ADD KEY `fk_imprest_custodian` (`custodian_id`),
  ADD KEY `fk_imprest_created_by` (`created_by`),
  ADD KEY `fk_imprest_updated_by` (`updated_by`);

--
-- Indexes for table `imprest_movement`
--
ALTER TABLE `imprest_movement`
  ADD PRIMARY KEY (`id`),
  ADD KEY `ix_imprestmov_fund` (`fund_id`),
  ADD KEY `fk_imprestmov_entry` (`journal_entry_id`);

--
-- Indexes for table `job_application`
--
ALTER TABLE `job_application`
  ADD PRIMARY KEY (`id`),
  ADD KEY `ix_jobapp_vacancy` (`vacancy_id`),
  ADD KEY `ix_jobapp_status` (`status`);

--
-- Indexes for table `journal_entry`
--
ALTER TABLE `journal_entry`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_journal_entry_no` (`entry_no`),
  ADD KEY `ix_journal_date` (`entry_date`),
  ADD KEY `ix_journal_source` (`source_type`,`source_id`),
  ADD KEY `fk_journal_reverses` (`reverses_entry_id`),
  ADD KEY `fk_journal_created_by` (`created_by`);

--
-- Indexes for table `journal_line`
--
ALTER TABLE `journal_line`
  ADD PRIMARY KEY (`id`),
  ADD KEY `ix_jline_entry` (`journal_entry_id`),
  ADD KEY `ix_jline_account` (`account_id`);

--
-- Indexes for table `leave_application`
--
ALTER TABLE `leave_application`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_leave_ref` (`reference`),
  ADD KEY `ix_leave_app_staff` (`staff_user_id`,`status`),
  ADD KEY `fk_la_type` (`leave_type_id`),
  ADD KEY `fk_la_decider` (`decided_by`),
  ADD KEY `fk_la_creator` (`created_by`);

--
-- Indexes for table `leave_balance`
--
ALTER TABLE `leave_balance`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_leave_balance` (`staff_user_id`,`leave_type_id`,`period_year`),
  ADD KEY `fk_lb_type` (`leave_type_id`);

--
-- Indexes for table `leave_type`
--
ALTER TABLE `leave_type`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_leave_type_code` (`code`);

--
-- Indexes for table `loan`
--
ALTER TABLE `loan`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_loan_no` (`loan_no`),
  ADD KEY `ix_loan_member` (`member_id`),
  ADD KEY `ix_loan_product` (`product_id`),
  ADD KEY `ix_loan_status` (`status`),
  ADD KEY `fk_loan_app` (`application_id`),
  ADD KEY `fk_loan_created_by` (`created_by`),
  ADD KEY `fk_loan_updated_by` (`updated_by`),
  ADD KEY `fk_loan_writtenoff_by` (`written_off_by`);

--
-- Indexes for table `loan_application`
--
ALTER TABLE `loan_application`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_loan_app_no` (`application_no`),
  ADD KEY `ix_lnapp_member` (`member_id`),
  ADD KEY `ix_lnapp_product` (`product_id`),
  ADD KEY `ix_lnapp_status` (`status`),
  ADD KEY `fk_lnapp_decidedby` (`decided_by`),
  ADD KEY `fk_lnapp_created_by` (`created_by`),
  ADD KEY `fk_lnapp_updated_by` (`updated_by`);

--
-- Indexes for table `loan_collateral`
--
ALTER TABLE `loan_collateral`
  ADD PRIMARY KEY (`id`),
  ADD KEY `ix_collateral_loan` (`loan_id`),
  ADD KEY `fk_collateral_savings` (`savings_account_id`);

--
-- Indexes for table `loan_guarantor`
--
ALTER TABLE `loan_guarantor`
  ADD PRIMARY KEY (`id`),
  ADD KEY `ix_lnguar_app` (`application_id`),
  ADD KEY `ix_lnguar_member` (`guarantor_member_id`);

--
-- Indexes for table `loan_product`
--
ALTER TABLE `loan_product`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_loan_product_code` (`code`),
  ADD UNIQUE KEY `uq_loan_product_catalogue` (`catalogue_id`),
  ADD KEY `fk_lnprod_created_by` (`created_by`),
  ADD KEY `fk_lnprod_updated_by` (`updated_by`);

--
-- Indexes for table `loan_repayment`
--
ALTER TABLE `loan_repayment`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_repayment_receipt` (`receipt_no`),
  ADD KEY `ix_repay_loan` (`loan_id`),
  ADD KEY `ix_repay_date` (`payment_date`),
  ADD KEY `fk_repay_schedule` (`schedule_id`),
  ADD KEY `fk_repay_reverses` (`reverses_id`),
  ADD KEY `fk_repay_postedby` (`posted_by`);

--
-- Indexes for table `loan_repayment_schedule`
--
ALTER TABLE `loan_repayment_schedule`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_schedule_loan_inst` (`loan_id`,`installment_no`),
  ADD KEY `ix_sched_duedate` (`due_date`),
  ADD KEY `ix_sched_status` (`status`);

--
-- Indexes for table `member`
--
ALTER TABLE `member`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_member_membership_no` (`membership_no`),
  ADD UNIQUE KEY `uq_member_national_id` (`national_id`),
  ADD UNIQUE KEY `uq_member_passport_number` (`passport_number`),
  ADD KEY `ix_member_status` (`status`),
  ADD KEY `ix_member_name` (`last_name`,`first_name`),
  ADD KEY `fk_member_approved_by` (`approved_by`),
  ADD KEY `fk_member_created_by` (`created_by`),
  ADD KEY `fk_member_updated_by` (`updated_by`);

--
-- Indexes for table `member_address`
--
ALTER TABLE `member_address`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_address_member` (`member_id`);

--
-- Indexes for table `member_contact`
--
ALTER TABLE `member_contact`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_contact_member` (`member_id`);

--
-- Indexes for table `member_employment`
--
ALTER TABLE `member_employment`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_employment_member` (`member_id`),
  ADD KEY `ix_employment_employer` (`employer_id`);

--
-- Indexes for table `member_identity_document`
--
ALTER TABLE `member_identity_document`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_identity_doc_number` (`doc_type`,`doc_number`),
  ADD KEY `ix_identity_member` (`member_id`,`doc_type`),
  ADD KEY `fk_identity_created_by` (`created_by`),
  ADD KEY `fk_identity_updated_by` (`updated_by`);

--
-- Indexes for table `member_nominee`
--
ALTER TABLE `member_nominee`
  ADD PRIMARY KEY (`id`),
  ADD KEY `ix_nominee_member` (`member_id`);

--
-- Indexes for table `member_portal_account`
--
ALTER TABLE `member_portal_account`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_portal_member` (`member_id`),
  ADD UNIQUE KEY `uq_portal_username` (`username`);

--
-- Indexes for table `member_related_person`
--
ALTER TABLE `member_related_person`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_related_member_role` (`member_id`,`role`);

--
-- Indexes for table `newsletter_subscriber`
--
ALTER TABLE `newsletter_subscriber`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_newsletter_email` (`email`),
  ADD KEY `ix_newsletter_status` (`status`);

--
-- Indexes for table `notification`
--
ALTER TABLE `notification`
  ADD PRIMARY KEY (`id`),
  ADD KEY `ix_notif_status` (`status`),
  ADD KEY `ix_notif_recipient` (`recipient_type`,`recipient_id`);

--
-- Indexes for table `number_sequence`
--
ALTER TABLE `number_sequence`
  ADD PRIMARY KEY (`name`);

--
-- Indexes for table `payment_run`
--
ALTER TABLE `payment_run`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_payment_run_ref` (`reference`),
  ADD KEY `ix_payment_run_status` (`status`,`created_at`),
  ADD KEY `fk_pr_bank` (`bank_account_id`),
  ADD KEY `fk_pr_preparer` (`prepared_by`),
  ADD KEY `fk_pr_authoriser` (`authorised_by`);

--
-- Indexes for table `payroll_period`
--
ALTER TABLE `payroll_period`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_payroll_period` (`period_code`),
  ADD KEY `fk_pp_processed_by` (`processed_by`),
  ADD KEY `fk_pp_approved_by` (`approved_by`),
  ADD KEY `fk_pp_journal` (`journal_entry_id`);

--
-- Indexes for table `payroll_tax_band`
--
ALTER TABLE `payroll_tax_band`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_tax_band` (`tax_year`,`band_order`);

--
-- Indexes for table `payslip`
--
ALTER TABLE `payslip`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_payslip_no` (`payslip_no`),
  ADD UNIQUE KEY `uq_payslip_period_staff` (`period_id`,`staff_user_id`),
  ADD KEY `fk_payslip_staff` (`staff_user_id`);

--
-- Indexes for table `payslip_line`
--
ALTER TABLE `payslip_line`
  ADD PRIMARY KEY (`id`),
  ADD KEY `ix_payslip_line` (`payslip_id`,`line_kind`);

--
-- Indexes for table `permission`
--
ALTER TABLE `permission`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_permission_code` (`code`),
  ADD KEY `ix_permission_module` (`module`);

--
-- Indexes for table `product`
--
ALTER TABLE `product`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_product_slug` (`slug`),
  ADD KEY `ix_product_type` (`type_id`),
  ADD KEY `fk_product_created_by` (`created_by`),
  ADD KEY `fk_product_updated_by` (`updated_by`);

--
-- Indexes for table `product_application`
--
ALTER TABLE `product_application`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_papp_ref` (`reference`),
  ADD KEY `ix_papp_member` (`member_id`),
  ADD KEY `ix_papp_product` (`product_id`),
  ADD KEY `ix_papp_status` (`status`),
  ADD KEY `fk_papp_decidedby` (`decided_by`),
  ADD KEY `fk_papp_createdby` (`created_by`),
  ADD KEY `fk_papp_updatedby` (`updated_by`);

--
-- Indexes for table `product_application_answer`
--
ALTER TABLE `product_application_answer`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_papp_answer` (`application_id`,`field_key`);

--
-- Indexes for table `product_audience`
--
ALTER TABLE `product_audience`
  ADD PRIMARY KEY (`product_id`,`audience_id`),
  ADD KEY `ix_prodaud_audience` (`audience_id`);

--
-- Indexes for table `product_document`
--
ALTER TABLE `product_document`
  ADD PRIMARY KEY (`product_id`,`form_document_id`),
  ADD KEY `ix_proddoc_document` (`form_document_id`);

--
-- Indexes for table `product_spec`
--
ALTER TABLE `product_spec`
  ADD PRIMARY KEY (`id`),
  ADD KEY `ix_prodspec_product` (`product_id`);

--
-- Indexes for table `product_type`
--
ALTER TABLE `product_type`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_product_type_code` (`code`);

--
-- Indexes for table `product_wishlist`
--
ALTER TABLE `product_wishlist`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_wishlist_member_product` (`member_id`,`product_id`),
  ADD KEY `ix_wishlist_member` (`member_id`),
  ADD KEY `fk_wishlist_product` (`product_id`);

--
-- Indexes for table `public_holiday`
--
ALTER TABLE `public_holiday`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_holiday_date` (`holiday_date`),
  ADD KEY `ix_holiday_year` (`holiday_date`);

--
-- Indexes for table `receipt`
--
ALTER TABLE `receipt`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_receipt_no` (`receipt_no`),
  ADD UNIQUE KEY `uq_receipt_source` (`source_type`,`source_id`),
  ADD KEY `ix_receipt_date` (`receipt_date`),
  ADD KEY `ix_receipt_payer` (`payer_type`,`payer_id`),
  ADD KEY `ix_receipt_status` (`status`),
  ADD KEY `fk_receipt_issuer` (`issued_by`),
  ADD KEY `fk_receipt_canceller` (`cancelled_by`),
  ADD KEY `fk_receipt_till` (`till_session_id`);

--
-- Indexes for table `role`
--
ALTER TABLE `role`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_role_code` (`code`);

--
-- Indexes for table `role_permission`
--
ALTER TABLE `role_permission`
  ADD PRIMARY KEY (`role_id`,`permission_id`),
  ADD KEY `ix_rp_permission` (`permission_id`);

--
-- Indexes for table `savings_account`
--
ALTER TABLE `savings_account`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_savings_account_no` (`account_no`),
  ADD KEY `ix_svacc_member` (`member_id`),
  ADD KEY `ix_svacc_product` (`product_id`),
  ADD KEY `ix_svacc_status` (`status`),
  ADD KEY `fk_svacc_verified_by` (`verified_by`),
  ADD KEY `fk_svacc_created_by` (`created_by`),
  ADD KEY `fk_svacc_updated_by` (`updated_by`);

--
-- Indexes for table `savings_product`
--
ALTER TABLE `savings_product`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_savings_product_code` (`code`),
  ADD UNIQUE KEY `uq_savings_product_catalogue` (`catalogue_id`),
  ADD KEY `fk_svprod_created_by` (`created_by`),
  ADD KEY `fk_svprod_updated_by` (`updated_by`);

--
-- Indexes for table `savings_transaction`
--
ALTER TABLE `savings_transaction`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_svtxn_ref` (`txn_ref`),
  ADD KEY `ix_svtxn_account` (`account_id`),
  ADD KEY `ix_svtxn_valuedate` (`value_date`),
  ADD KEY `ix_svtxn_type` (`txn_type`),
  ADD KEY `fk_svtxn_related` (`related_account_id`),
  ADD KEY `fk_svtxn_reverses` (`reverses_txn_id`),
  ADD KEY `fk_svtxn_verifiedby` (`verified_by`),
  ADD KEY `fk_svtxn_postedby` (`posted_by`);

--
-- Indexes for table `site_setting`
--
ALTER TABLE `site_setting`
  ADD PRIMARY KEY (`setting_key`),
  ADD KEY `fk_setting_updated_by` (`updated_by`);

--
-- Indexes for table `staff_access_review`
--
ALTER TABLE `staff_access_review`
  ADD PRIMARY KEY (`id`),
  ADD KEY `ix_staff_review_user` (`staff_user_id`,`reviewed_at`),
  ADD KEY `fk_staff_review_reviewer` (`reviewed_by`);

--
-- Indexes for table `staff_address`
--
ALTER TABLE `staff_address`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_staff_address` (`staff_user_id`);

--
-- Indexes for table `staff_bank_account`
--
ALTER TABLE `staff_bank_account`
  ADD PRIMARY KEY (`id`),
  ADD KEY `ix_staff_bank_user` (`staff_user_id`);

--
-- Indexes for table `staff_category`
--
ALTER TABLE `staff_category`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_staff_category_code` (`code`);

--
-- Indexes for table `staff_category_member`
--
ALTER TABLE `staff_category_member`
  ADD PRIMARY KEY (`staff_user_id`,`category_id`),
  ADD KEY `ix_scm_category` (`category_id`,`is_supervisor`),
  ADD KEY `fk_scm_assigned_by` (`assigned_by`);

--
-- Indexes for table `staff_category_role`
--
ALTER TABLE `staff_category_role`
  ADD PRIMARY KEY (`category_id`,`role_id`,`applies_to`),
  ADD KEY `ix_scr_role` (`role_id`);

--
-- Indexes for table `staff_change_request`
--
ALTER TABLE `staff_change_request`
  ADD PRIMARY KEY (`id`),
  ADD KEY `ix_scr_staff` (`staff_user_id`,`status`),
  ADD KEY `ix_scr_status` (`status`,`submitted_at`),
  ADD KEY `fk_scr_decider` (`decided_by`),
  ADD KEY `fk_scr_document` (`supporting_document_id`);

--
-- Indexes for table `staff_claim`
--
ALTER TABLE `staff_claim`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_claim_ref` (`reference`),
  ADD KEY `ix_claim_status` (`status`),
  ADD KEY `ix_claim_staff` (`staff_user_id`),
  ADD KEY `fk_claim_bank` (`paid_bank_id`),
  ADD KEY `fk_claim_fund` (`paid_fund_id`),
  ADD KEY `fk_claim_approved_by` (`approved_by`),
  ADD KEY `fk_claim_paid_by` (`paid_by`);

--
-- Indexes for table `staff_declaration`
--
ALTER TABLE `staff_declaration`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_staff_declaration` (`staff_user_id`,`declaration_type`,`period_year`),
  ADD KEY `fk_staff_decl_recorder` (`recorded_by`);

--
-- Indexes for table `staff_employment`
--
ALTER TABLE `staff_employment`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_staff_employment` (`staff_user_id`),
  ADD KEY `ix_staff_emp_reports_to` (`reports_to_id`);

--
-- Indexes for table `staff_identity_document`
--
ALTER TABLE `staff_identity_document`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_staff_iddoc` (`doc_type`,`doc_number`),
  ADD KEY `ix_staff_iddoc_user` (`staff_user_id`,`doc_type`);

--
-- Indexes for table `staff_payroll_item`
--
ALTER TABLE `staff_payroll_item`
  ADD PRIMARY KEY (`id`),
  ADD KEY `ix_spi_staff` (`staff_user_id`,`item_kind`),
  ADD KEY `fk_spi_earning` (`earning_type_id`),
  ADD KEY `fk_spi_deduction` (`deduction_type_id`);

--
-- Indexes for table `staff_qualification`
--
ALTER TABLE `staff_qualification`
  ADD PRIMARY KEY (`id`),
  ADD KEY `ix_staff_qual_user` (`staff_user_id`);

--
-- Indexes for table `staff_related_person`
--
ALTER TABLE `staff_related_person`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_staff_related` (`staff_user_id`,`role`);

--
-- Indexes for table `staff_user`
--
ALTER TABLE `staff_user`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_staff_employee_no` (`employee_no`),
  ADD UNIQUE KEY `uq_staff_email` (`email`),
  ADD KEY `ix_staff_status` (`status`),
  ADD KEY `fk_staff_verified_by` (`verified_by`),
  ADD KEY `fk_staff_created_by` (`created_by`),
  ADD KEY `fk_staff_updated_by` (`updated_by`);

--
-- Indexes for table `staff_user_role`
--
ALTER TABLE `staff_user_role`
  ADD PRIMARY KEY (`staff_user_id`,`role_id`),
  ADD KEY `ix_sur_role` (`role_id`);

--
-- Indexes for table `stock_item`
--
ALTER TABLE `stock_item`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_stock_code` (`code`),
  ADD KEY `fk_stock_created_by` (`created_by`),
  ADD KEY `fk_stock_updated_by` (`updated_by`);

--
-- Indexes for table `stock_movement`
--
ALTER TABLE `stock_movement`
  ADD PRIMARY KEY (`id`),
  ADD KEY `ix_stockmov_item` (`stock_item_id`),
  ADD KEY `fk_stockmov_entry` (`journal_entry_id`);

--
-- Indexes for table `store_requisition`
--
ALTER TABLE `store_requisition`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_req_ref` (`reference`),
  ADD KEY `ix_req_status` (`status`),
  ADD KEY `fk_req_requested_by` (`requested_by`),
  ADD KEY `fk_req_decided_by` (`decided_by`),
  ADD KEY `fk_req_issued_by` (`issued_by`);

--
-- Indexes for table `store_requisition_line`
--
ALTER TABLE `store_requisition_line`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_req_line` (`requisition_id`,`stock_item_id`),
  ADD KEY `fk_reqline_item` (`stock_item_id`);

--
-- Indexes for table `supplier`
--
ALTER TABLE `supplier`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_supplier_name` (`name`),
  ADD KEY `fk_supplier_approved_by` (`approved_by`),
  ADD KEY `fk_supplier_created_by` (`created_by`),
  ADD KEY `fk_supplier_updated_by` (`updated_by`);

--
-- Indexes for table `supplier_invoice`
--
ALTER TABLE `supplier_invoice`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_sinv_reference` (`reference`),
  ADD UNIQUE KEY `uq_sinv_supplier_number` (`supplier_id`,`supplier_invoice_no`),
  ADD KEY `ix_sinv_status` (`status`),
  ADD KEY `ix_sinv_due` (`due_date`),
  ADD KEY `fk_sinv_bank` (`paid_from_bank_id`),
  ADD KEY `fk_sinv_approved_by` (`approved_by`),
  ADD KEY `fk_sinv_paid_by` (`paid_by`),
  ADD KEY `fk_sinv_created_by` (`created_by`),
  ADD KEY `fk_sinv_updated_by` (`updated_by`);

--
-- Indexes for table `supplier_person`
--
ALTER TABLE `supplier_person`
  ADD PRIMARY KEY (`id`),
  ADD KEY `ix_supplier_person` (`supplier_id`,`role`);

--
-- Indexes for table `ticket`
--
ALTER TABLE `ticket`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_ticket_ref` (`reference`),
  ADD KEY `ix_ticket_member` (`member_id`),
  ADD KEY `ix_ticket_status` (`status`),
  ADD KEY `ix_ticket_assigned` (`assigned_to`),
  ADD KEY `fk_ticket_closedby` (`closed_by`),
  ADD KEY `fk_ticket_app` (`application_id`);

--
-- Indexes for table `ticket_message`
--
ALTER TABLE `ticket_message`
  ADD PRIMARY KEY (`id`),
  ADD KEY `ix_tmsg_ticket` (`ticket_id`,`created_at`),
  ADD KEY `ix_tmsg_unread` (`ticket_id`,`author_type`,`read_at`),
  ADD KEY `fk_tmsg_member` (`author_member_id`),
  ADD KEY `fk_tmsg_staff` (`author_staff_id`);

--
-- Indexes for table `till`
--
ALTER TABLE `till`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_till_code` (`code`);

--
-- Indexes for table `till_session`
--
ALTER TABLE `till_session`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_till_session_ref` (`reference`),
  ADD UNIQUE KEY `uq_till_one_open` (`open_till_id`),
  ADD KEY `ix_till_session_till` (`till_id`,`status`),
  ADD KEY `ix_till_session_cashier` (`cashier_id`,`status`),
  ADD KEY `fk_ts_verifier` (`verified_by`);

--
-- Indexes for table `till_transaction`
--
ALTER TABLE `till_transaction`
  ADD PRIMARY KEY (`id`),
  ADD KEY `ix_till_txn_session` (`till_session_id`),
  ADD KEY `fk_tt_authoriser` (`authorised_by`),
  ADD KEY `fk_tt_creator` (`created_by`);

--
-- Indexes for table `vacancy`
--
ALTER TABLE `vacancy`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_vacancy_ref` (`ref_no`),
  ADD KEY `ix_vacancy_status` (`status`),
  ADD KEY `fk_vacancy_created_by` (`created_by`),
  ADD KEY `fk_vacancy_updated_by` (`updated_by`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `accounting_period`
--
ALTER TABLE `accounting_period`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `announcement`
--
ALTER TABLE `announcement`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `api_token`
--
ALTER TABLE `api_token`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `audience`
--
ALTER TABLE `audience`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `audit_log`
--
ALTER TABLE `audit_log`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=210;

--
-- AUTO_INCREMENT for table `bank_account`
--
ALTER TABLE `bank_account`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `bank_statement_line`
--
ALTER TABLE `bank_statement_line`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `billing`
--
ALTER TABLE `billing`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `cash_movement`
--
ALTER TABLE `cash_movement`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `deduction_type`
--
ALTER TABLE `deduction_type`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `depreciation_charge`
--
ALTER TABLE `depreciation_charge`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `document`
--
ALTER TABLE `document`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `earning_type`
--
ALTER TABLE `earning_type`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `employer`
--
ALTER TABLE `employer`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `employer_remittance`
--
ALTER TABLE `employer_remittance`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `employer_remittance_line`
--
ALTER TABLE `employer_remittance_line`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `enquiry`
--
ALTER TABLE `enquiry`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `fee_type`
--
ALTER TABLE `fee_type`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `fixed_asset`
--
ALTER TABLE `fixed_asset`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `form_category`
--
ALTER TABLE `form_category`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `form_document`
--
ALTER TABLE `form_document`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `funeral_claim`
--
ALTER TABLE `funeral_claim`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `funeral_dependent`
--
ALTER TABLE `funeral_dependent`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `funeral_policy`
--
ALTER TABLE `funeral_policy`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `funeral_premium_payment`
--
ALTER TABLE `funeral_premium_payment`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `funeral_scheme`
--
ALTER TABLE `funeral_scheme`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `gallery_category`
--
ALTER TABLE `gallery_category`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `gallery_image`
--
ALTER TABLE `gallery_image`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `gl_account`
--
ALTER TABLE `gl_account`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=43;

--
-- AUTO_INCREMENT for table `imprest_fund`
--
ALTER TABLE `imprest_fund`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `imprest_movement`
--
ALTER TABLE `imprest_movement`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `job_application`
--
ALTER TABLE `job_application`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `journal_entry`
--
ALTER TABLE `journal_entry`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `journal_line`
--
ALTER TABLE `journal_line`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `leave_application`
--
ALTER TABLE `leave_application`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `leave_balance`
--
ALTER TABLE `leave_balance`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `leave_type`
--
ALTER TABLE `leave_type`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `loan`
--
ALTER TABLE `loan`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `loan_application`
--
ALTER TABLE `loan_application`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `loan_collateral`
--
ALTER TABLE `loan_collateral`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `loan_guarantor`
--
ALTER TABLE `loan_guarantor`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `loan_product`
--
ALTER TABLE `loan_product`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `loan_repayment`
--
ALTER TABLE `loan_repayment`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `loan_repayment_schedule`
--
ALTER TABLE `loan_repayment_schedule`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `member`
--
ALTER TABLE `member`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `member_address`
--
ALTER TABLE `member_address`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `member_contact`
--
ALTER TABLE `member_contact`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `member_employment`
--
ALTER TABLE `member_employment`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `member_identity_document`
--
ALTER TABLE `member_identity_document`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `member_nominee`
--
ALTER TABLE `member_nominee`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `member_portal_account`
--
ALTER TABLE `member_portal_account`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `member_related_person`
--
ALTER TABLE `member_related_person`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `newsletter_subscriber`
--
ALTER TABLE `newsletter_subscriber`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `notification`
--
ALTER TABLE `notification`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=27;

--
-- AUTO_INCREMENT for table `payment_run`
--
ALTER TABLE `payment_run`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `payroll_period`
--
ALTER TABLE `payroll_period`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `payroll_tax_band`
--
ALTER TABLE `payroll_tax_band`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `payslip`
--
ALTER TABLE `payslip`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `payslip_line`
--
ALTER TABLE `payslip_line`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `permission`
--
ALTER TABLE `permission`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=115;

--
-- AUTO_INCREMENT for table `product`
--
ALTER TABLE `product`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `product_application`
--
ALTER TABLE `product_application`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `product_application_answer`
--
ALTER TABLE `product_application_answer`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=26;

--
-- AUTO_INCREMENT for table `product_spec`
--
ALTER TABLE `product_spec`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `product_type`
--
ALTER TABLE `product_type`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `product_wishlist`
--
ALTER TABLE `product_wishlist`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `public_holiday`
--
ALTER TABLE `public_holiday`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `receipt`
--
ALTER TABLE `receipt`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `role`
--
ALTER TABLE `role`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=20;

--
-- AUTO_INCREMENT for table `savings_account`
--
ALTER TABLE `savings_account`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `savings_product`
--
ALTER TABLE `savings_product`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `savings_transaction`
--
ALTER TABLE `savings_transaction`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `staff_access_review`
--
ALTER TABLE `staff_access_review`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `staff_address`
--
ALTER TABLE `staff_address`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `staff_bank_account`
--
ALTER TABLE `staff_bank_account`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `staff_category`
--
ALTER TABLE `staff_category`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `staff_change_request`
--
ALTER TABLE `staff_change_request`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `staff_claim`
--
ALTER TABLE `staff_claim`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `staff_declaration`
--
ALTER TABLE `staff_declaration`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `staff_employment`
--
ALTER TABLE `staff_employment`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `staff_identity_document`
--
ALTER TABLE `staff_identity_document`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `staff_payroll_item`
--
ALTER TABLE `staff_payroll_item`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `staff_qualification`
--
ALTER TABLE `staff_qualification`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `staff_related_person`
--
ALTER TABLE `staff_related_person`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `staff_user`
--
ALTER TABLE `staff_user`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `stock_item`
--
ALTER TABLE `stock_item`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `stock_movement`
--
ALTER TABLE `stock_movement`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `store_requisition`
--
ALTER TABLE `store_requisition`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `store_requisition_line`
--
ALTER TABLE `store_requisition_line`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `supplier`
--
ALTER TABLE `supplier`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `supplier_invoice`
--
ALTER TABLE `supplier_invoice`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `supplier_person`
--
ALTER TABLE `supplier_person`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `ticket`
--
ALTER TABLE `ticket`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `ticket_message`
--
ALTER TABLE `ticket_message`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `till`
--
ALTER TABLE `till`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `till_session`
--
ALTER TABLE `till_session`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `till_transaction`
--
ALTER TABLE `till_transaction`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `vacancy`
--
ALTER TABLE `vacancy`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `accounting_period`
--
ALTER TABLE `accounting_period`
  ADD CONSTRAINT `fk_period_closer` FOREIGN KEY (`closed_by`) REFERENCES `staff_user` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_period_reopener` FOREIGN KEY (`reopened_by`) REFERENCES `staff_user` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `announcement`
--
ALTER TABLE `announcement`
  ADD CONSTRAINT `fk_ann_created_by` FOREIGN KEY (`created_by`) REFERENCES `staff_user` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_ann_updated_by` FOREIGN KEY (`updated_by`) REFERENCES `staff_user` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `api_token`
--
ALTER TABLE `api_token`
  ADD CONSTRAINT `fk_api_token_creator` FOREIGN KEY (`created_by`) REFERENCES `staff_user` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_api_token_staff` FOREIGN KEY (`staff_user_id`) REFERENCES `staff_user` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `bank_statement_line`
--
ALTER TABLE `bank_statement_line`
  ADD CONSTRAINT `fk_bsl_bank` FOREIGN KEY (`bank_account_id`) REFERENCES `bank_account` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_bsl_line` FOREIGN KEY (`journal_line_id`) REFERENCES `journal_line` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_bsl_recon` FOREIGN KEY (`reconciled_by`) REFERENCES `staff_user` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `billing`
--
ALTER TABLE `billing`
  ADD CONSTRAINT `fk_billing_created_by` FOREIGN KEY (`created_by`) REFERENCES `staff_user` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_billing_feetype` FOREIGN KEY (`fee_type_id`) REFERENCES `fee_type` (`id`),
  ADD CONSTRAINT `fk_billing_journal` FOREIGN KEY (`journal_entry_id`) REFERENCES `journal_entry` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_billing_member` FOREIGN KEY (`member_id`) REFERENCES `member` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `cash_movement`
--
ALTER TABLE `cash_movement`
  ADD CONSTRAINT `fk_cm_authoriser` FOREIGN KEY (`authorised_by`) REFERENCES `staff_user` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_cm_capturer` FOREIGN KEY (`captured_by`) REFERENCES `staff_user` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_cm_from_bank` FOREIGN KEY (`from_bank_id`) REFERENCES `bank_account` (`id`),
  ADD CONSTRAINT `fk_cm_from_till` FOREIGN KEY (`from_till_id`) REFERENCES `till` (`id`),
  ADD CONSTRAINT `fk_cm_to_bank` FOREIGN KEY (`to_bank_id`) REFERENCES `bank_account` (`id`),
  ADD CONSTRAINT `fk_cm_to_till` FOREIGN KEY (`to_till_id`) REFERENCES `till` (`id`);

--
-- Constraints for table `depreciation_charge`
--
ALTER TABLE `depreciation_charge`
  ADD CONSTRAINT `fk_dep_asset` FOREIGN KEY (`fixed_asset_id`) REFERENCES `fixed_asset` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_dep_entry` FOREIGN KEY (`journal_entry_id`) REFERENCES `journal_entry` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `document`
--
ALTER TABLE `document`
  ADD CONSTRAINT `fk_document_verified_by` FOREIGN KEY (`verified_by`) REFERENCES `staff_user` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `employer_remittance`
--
ALTER TABLE `employer_remittance`
  ADD CONSTRAINT `fk_remit_created_by` FOREIGN KEY (`created_by`) REFERENCES `staff_user` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_remit_employer` FOREIGN KEY (`employer_id`) REFERENCES `employer` (`id`),
  ADD CONSTRAINT `fk_remit_updated_by` FOREIGN KEY (`updated_by`) REFERENCES `staff_user` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `employer_remittance_line`
--
ALTER TABLE `employer_remittance_line`
  ADD CONSTRAINT `fk_remit_line_head` FOREIGN KEY (`remittance_id`) REFERENCES `employer_remittance` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_remit_line_loan` FOREIGN KEY (`loan_id`) REFERENCES `loan` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_remit_line_member` FOREIGN KEY (`member_id`) REFERENCES `member` (`id`),
  ADD CONSTRAINT `fk_remit_line_sav` FOREIGN KEY (`savings_account_id`) REFERENCES `savings_account` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `enquiry`
--
ALTER TABLE `enquiry`
  ADD CONSTRAINT `fk_enquiry_assigned` FOREIGN KEY (`assigned_to`) REFERENCES `staff_user` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_enquiry_responded` FOREIGN KEY (`responded_by`) REFERENCES `staff_user` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `fixed_asset`
--
ALTER TABLE `fixed_asset`
  ADD CONSTRAINT `fk_asset_created_by` FOREIGN KEY (`created_by`) REFERENCES `staff_user` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_asset_supplier` FOREIGN KEY (`supplier_id`) REFERENCES `supplier` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_asset_updated_by` FOREIGN KEY (`updated_by`) REFERENCES `staff_user` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `form_document`
--
ALTER TABLE `form_document`
  ADD CONSTRAINT `fk_form_category` FOREIGN KEY (`category_id`) REFERENCES `form_category` (`id`),
  ADD CONSTRAINT `fk_form_created_by` FOREIGN KEY (`created_by`) REFERENCES `staff_user` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_form_updated_by` FOREIGN KEY (`updated_by`) REFERENCES `staff_user` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `funeral_claim`
--
ALTER TABLE `funeral_claim`
  ADD CONSTRAINT `fk_fclaim_createdby` FOREIGN KEY (`created_by`) REFERENCES `staff_user` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_fclaim_decidedby` FOREIGN KEY (`decided_by`) REFERENCES `staff_user` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_fclaim_paidby` FOREIGN KEY (`paid_by`) REFERENCES `staff_user` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_fclaim_policy` FOREIGN KEY (`policy_id`) REFERENCES `funeral_policy` (`id`);

--
-- Constraints for table `funeral_dependent`
--
ALTER TABLE `funeral_dependent`
  ADD CONSTRAINT `fk_fdep_policy` FOREIGN KEY (`policy_id`) REFERENCES `funeral_policy` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `funeral_policy`
--
ALTER TABLE `funeral_policy`
  ADD CONSTRAINT `fk_fpolicy_created_by` FOREIGN KEY (`created_by`) REFERENCES `staff_user` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_fpolicy_member` FOREIGN KEY (`member_id`) REFERENCES `member` (`id`),
  ADD CONSTRAINT `fk_fpolicy_scheme` FOREIGN KEY (`scheme_id`) REFERENCES `funeral_scheme` (`id`),
  ADD CONSTRAINT `fk_fpolicy_updated_by` FOREIGN KEY (`updated_by`) REFERENCES `staff_user` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `funeral_premium_payment`
--
ALTER TABLE `funeral_premium_payment`
  ADD CONSTRAINT `fk_premium_policy` FOREIGN KEY (`policy_id`) REFERENCES `funeral_policy` (`id`),
  ADD CONSTRAINT `fk_premium_postedby` FOREIGN KEY (`posted_by`) REFERENCES `staff_user` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `funeral_scheme`
--
ALTER TABLE `funeral_scheme`
  ADD CONSTRAINT `fk_fnscheme_catalogue` FOREIGN KEY (`catalogue_id`) REFERENCES `product` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `gallery_image`
--
ALTER TABLE `gallery_image`
  ADD CONSTRAINT `fk_gallery_category` FOREIGN KEY (`category_id`) REFERENCES `gallery_category` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_gallery_created_by` FOREIGN KEY (`created_by`) REFERENCES `staff_user` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_gallery_updated_by` FOREIGN KEY (`updated_by`) REFERENCES `staff_user` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `imprest_fund`
--
ALTER TABLE `imprest_fund`
  ADD CONSTRAINT `fk_imprest_created_by` FOREIGN KEY (`created_by`) REFERENCES `staff_user` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_imprest_custodian` FOREIGN KEY (`custodian_id`) REFERENCES `staff_user` (`id`),
  ADD CONSTRAINT `fk_imprest_updated_by` FOREIGN KEY (`updated_by`) REFERENCES `staff_user` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `imprest_movement`
--
ALTER TABLE `imprest_movement`
  ADD CONSTRAINT `fk_imprestmov_entry` FOREIGN KEY (`journal_entry_id`) REFERENCES `journal_entry` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_imprestmov_fund` FOREIGN KEY (`fund_id`) REFERENCES `imprest_fund` (`id`);

--
-- Constraints for table `job_application`
--
ALTER TABLE `job_application`
  ADD CONSTRAINT `fk_jobapp_vacancy` FOREIGN KEY (`vacancy_id`) REFERENCES `vacancy` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `journal_entry`
--
ALTER TABLE `journal_entry`
  ADD CONSTRAINT `fk_journal_created_by` FOREIGN KEY (`created_by`) REFERENCES `staff_user` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_journal_reverses` FOREIGN KEY (`reverses_entry_id`) REFERENCES `journal_entry` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `journal_line`
--
ALTER TABLE `journal_line`
  ADD CONSTRAINT `fk_jline_account` FOREIGN KEY (`account_id`) REFERENCES `gl_account` (`id`),
  ADD CONSTRAINT `fk_jline_entry` FOREIGN KEY (`journal_entry_id`) REFERENCES `journal_entry` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `leave_application`
--
ALTER TABLE `leave_application`
  ADD CONSTRAINT `fk_la_creator` FOREIGN KEY (`created_by`) REFERENCES `staff_user` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_la_decider` FOREIGN KEY (`decided_by`) REFERENCES `staff_user` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_la_staff` FOREIGN KEY (`staff_user_id`) REFERENCES `staff_user` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_la_type` FOREIGN KEY (`leave_type_id`) REFERENCES `leave_type` (`id`);

--
-- Constraints for table `leave_balance`
--
ALTER TABLE `leave_balance`
  ADD CONSTRAINT `fk_lb_staff` FOREIGN KEY (`staff_user_id`) REFERENCES `staff_user` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_lb_type` FOREIGN KEY (`leave_type_id`) REFERENCES `leave_type` (`id`);

--
-- Constraints for table `loan`
--
ALTER TABLE `loan`
  ADD CONSTRAINT `fk_loan_app` FOREIGN KEY (`application_id`) REFERENCES `loan_application` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_loan_created_by` FOREIGN KEY (`created_by`) REFERENCES `staff_user` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_loan_member` FOREIGN KEY (`member_id`) REFERENCES `member` (`id`),
  ADD CONSTRAINT `fk_loan_product` FOREIGN KEY (`product_id`) REFERENCES `loan_product` (`id`),
  ADD CONSTRAINT `fk_loan_updated_by` FOREIGN KEY (`updated_by`) REFERENCES `staff_user` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_loan_writtenoff_by` FOREIGN KEY (`written_off_by`) REFERENCES `staff_user` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `loan_application`
--
ALTER TABLE `loan_application`
  ADD CONSTRAINT `fk_lnapp_created_by` FOREIGN KEY (`created_by`) REFERENCES `staff_user` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_lnapp_decidedby` FOREIGN KEY (`decided_by`) REFERENCES `staff_user` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_lnapp_member` FOREIGN KEY (`member_id`) REFERENCES `member` (`id`),
  ADD CONSTRAINT `fk_lnapp_product` FOREIGN KEY (`product_id`) REFERENCES `loan_product` (`id`),
  ADD CONSTRAINT `fk_lnapp_updated_by` FOREIGN KEY (`updated_by`) REFERENCES `staff_user` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `loan_collateral`
--
ALTER TABLE `loan_collateral`
  ADD CONSTRAINT `fk_collateral_loan` FOREIGN KEY (`loan_id`) REFERENCES `loan` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_collateral_savings` FOREIGN KEY (`savings_account_id`) REFERENCES `savings_account` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `loan_guarantor`
--
ALTER TABLE `loan_guarantor`
  ADD CONSTRAINT `fk_lnguar_app` FOREIGN KEY (`application_id`) REFERENCES `loan_application` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_lnguar_member` FOREIGN KEY (`guarantor_member_id`) REFERENCES `member` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `loan_product`
--
ALTER TABLE `loan_product`
  ADD CONSTRAINT `fk_lnprod_catalogue` FOREIGN KEY (`catalogue_id`) REFERENCES `product` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_lnprod_created_by` FOREIGN KEY (`created_by`) REFERENCES `staff_user` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_lnprod_updated_by` FOREIGN KEY (`updated_by`) REFERENCES `staff_user` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `loan_repayment`
--
ALTER TABLE `loan_repayment`
  ADD CONSTRAINT `fk_repay_loan` FOREIGN KEY (`loan_id`) REFERENCES `loan` (`id`),
  ADD CONSTRAINT `fk_repay_postedby` FOREIGN KEY (`posted_by`) REFERENCES `staff_user` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_repay_reverses` FOREIGN KEY (`reverses_id`) REFERENCES `loan_repayment` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_repay_schedule` FOREIGN KEY (`schedule_id`) REFERENCES `loan_repayment_schedule` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `loan_repayment_schedule`
--
ALTER TABLE `loan_repayment_schedule`
  ADD CONSTRAINT `fk_sched_loan` FOREIGN KEY (`loan_id`) REFERENCES `loan` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `member`
--
ALTER TABLE `member`
  ADD CONSTRAINT `fk_member_approved_by` FOREIGN KEY (`approved_by`) REFERENCES `staff_user` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_member_created_by` FOREIGN KEY (`created_by`) REFERENCES `staff_user` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_member_updated_by` FOREIGN KEY (`updated_by`) REFERENCES `staff_user` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `member_address`
--
ALTER TABLE `member_address`
  ADD CONSTRAINT `fk_address_member` FOREIGN KEY (`member_id`) REFERENCES `member` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `member_contact`
--
ALTER TABLE `member_contact`
  ADD CONSTRAINT `fk_contact_member` FOREIGN KEY (`member_id`) REFERENCES `member` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `member_employment`
--
ALTER TABLE `member_employment`
  ADD CONSTRAINT `fk_employment_employer` FOREIGN KEY (`employer_id`) REFERENCES `employer` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_employment_member` FOREIGN KEY (`member_id`) REFERENCES `member` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `member_identity_document`
--
ALTER TABLE `member_identity_document`
  ADD CONSTRAINT `fk_identity_created_by` FOREIGN KEY (`created_by`) REFERENCES `staff_user` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_identity_member` FOREIGN KEY (`member_id`) REFERENCES `member` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_identity_updated_by` FOREIGN KEY (`updated_by`) REFERENCES `staff_user` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `member_nominee`
--
ALTER TABLE `member_nominee`
  ADD CONSTRAINT `fk_nominee_member` FOREIGN KEY (`member_id`) REFERENCES `member` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `member_portal_account`
--
ALTER TABLE `member_portal_account`
  ADD CONSTRAINT `fk_portal_member` FOREIGN KEY (`member_id`) REFERENCES `member` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `member_related_person`
--
ALTER TABLE `member_related_person`
  ADD CONSTRAINT `fk_related_member` FOREIGN KEY (`member_id`) REFERENCES `member` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `payment_run`
--
ALTER TABLE `payment_run`
  ADD CONSTRAINT `fk_pr_authoriser` FOREIGN KEY (`authorised_by`) REFERENCES `staff_user` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_pr_bank` FOREIGN KEY (`bank_account_id`) REFERENCES `bank_account` (`id`),
  ADD CONSTRAINT `fk_pr_preparer` FOREIGN KEY (`prepared_by`) REFERENCES `staff_user` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `payroll_period`
--
ALTER TABLE `payroll_period`
  ADD CONSTRAINT `fk_pp_approved_by` FOREIGN KEY (`approved_by`) REFERENCES `staff_user` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_pp_journal` FOREIGN KEY (`journal_entry_id`) REFERENCES `journal_entry` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_pp_processed_by` FOREIGN KEY (`processed_by`) REFERENCES `staff_user` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `payslip`
--
ALTER TABLE `payslip`
  ADD CONSTRAINT `fk_payslip_period` FOREIGN KEY (`period_id`) REFERENCES `payroll_period` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_payslip_staff` FOREIGN KEY (`staff_user_id`) REFERENCES `staff_user` (`id`);

--
-- Constraints for table `payslip_line`
--
ALTER TABLE `payslip_line`
  ADD CONSTRAINT `fk_payslip_line` FOREIGN KEY (`payslip_id`) REFERENCES `payslip` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `product`
--
ALTER TABLE `product`
  ADD CONSTRAINT `fk_product_created_by` FOREIGN KEY (`created_by`) REFERENCES `staff_user` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_product_type` FOREIGN KEY (`type_id`) REFERENCES `product_type` (`id`),
  ADD CONSTRAINT `fk_product_updated_by` FOREIGN KEY (`updated_by`) REFERENCES `staff_user` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `product_application`
--
ALTER TABLE `product_application`
  ADD CONSTRAINT `fk_papp_createdby` FOREIGN KEY (`created_by`) REFERENCES `staff_user` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_papp_decidedby` FOREIGN KEY (`decided_by`) REFERENCES `staff_user` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_papp_member` FOREIGN KEY (`member_id`) REFERENCES `member` (`id`),
  ADD CONSTRAINT `fk_papp_product` FOREIGN KEY (`product_id`) REFERENCES `product` (`id`),
  ADD CONSTRAINT `fk_papp_updatedby` FOREIGN KEY (`updated_by`) REFERENCES `staff_user` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `product_application_answer`
--
ALTER TABLE `product_application_answer`
  ADD CONSTRAINT `fk_papp_answer_app` FOREIGN KEY (`application_id`) REFERENCES `product_application` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `product_audience`
--
ALTER TABLE `product_audience`
  ADD CONSTRAINT `fk_prodaud_audience` FOREIGN KEY (`audience_id`) REFERENCES `audience` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_prodaud_product` FOREIGN KEY (`product_id`) REFERENCES `product` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `product_document`
--
ALTER TABLE `product_document`
  ADD CONSTRAINT `fk_proddoc_document` FOREIGN KEY (`form_document_id`) REFERENCES `form_document` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_proddoc_product` FOREIGN KEY (`product_id`) REFERENCES `product` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `product_spec`
--
ALTER TABLE `product_spec`
  ADD CONSTRAINT `fk_prodspec_product` FOREIGN KEY (`product_id`) REFERENCES `product` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `product_wishlist`
--
ALTER TABLE `product_wishlist`
  ADD CONSTRAINT `fk_wishlist_member` FOREIGN KEY (`member_id`) REFERENCES `member` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_wishlist_product` FOREIGN KEY (`product_id`) REFERENCES `product` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `receipt`
--
ALTER TABLE `receipt`
  ADD CONSTRAINT `fk_receipt_canceller` FOREIGN KEY (`cancelled_by`) REFERENCES `staff_user` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_receipt_issuer` FOREIGN KEY (`issued_by`) REFERENCES `staff_user` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_receipt_till` FOREIGN KEY (`till_session_id`) REFERENCES `till_session` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `role_permission`
--
ALTER TABLE `role_permission`
  ADD CONSTRAINT `fk_rp_permission` FOREIGN KEY (`permission_id`) REFERENCES `permission` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_rp_role` FOREIGN KEY (`role_id`) REFERENCES `role` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `savings_account`
--
ALTER TABLE `savings_account`
  ADD CONSTRAINT `fk_svacc_created_by` FOREIGN KEY (`created_by`) REFERENCES `staff_user` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_svacc_member` FOREIGN KEY (`member_id`) REFERENCES `member` (`id`),
  ADD CONSTRAINT `fk_svacc_product` FOREIGN KEY (`product_id`) REFERENCES `savings_product` (`id`),
  ADD CONSTRAINT `fk_svacc_updated_by` FOREIGN KEY (`updated_by`) REFERENCES `staff_user` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_svacc_verified_by` FOREIGN KEY (`verified_by`) REFERENCES `staff_user` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `savings_product`
--
ALTER TABLE `savings_product`
  ADD CONSTRAINT `fk_svprod_catalogue` FOREIGN KEY (`catalogue_id`) REFERENCES `product` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_svprod_created_by` FOREIGN KEY (`created_by`) REFERENCES `staff_user` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_svprod_updated_by` FOREIGN KEY (`updated_by`) REFERENCES `staff_user` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `savings_transaction`
--
ALTER TABLE `savings_transaction`
  ADD CONSTRAINT `fk_svtxn_account` FOREIGN KEY (`account_id`) REFERENCES `savings_account` (`id`),
  ADD CONSTRAINT `fk_svtxn_postedby` FOREIGN KEY (`posted_by`) REFERENCES `staff_user` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_svtxn_related` FOREIGN KEY (`related_account_id`) REFERENCES `savings_account` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_svtxn_reverses` FOREIGN KEY (`reverses_txn_id`) REFERENCES `savings_transaction` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_svtxn_verifiedby` FOREIGN KEY (`verified_by`) REFERENCES `staff_user` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `site_setting`
--
ALTER TABLE `site_setting`
  ADD CONSTRAINT `fk_setting_updated_by` FOREIGN KEY (`updated_by`) REFERENCES `staff_user` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `staff_access_review`
--
ALTER TABLE `staff_access_review`
  ADD CONSTRAINT `fk_staff_review_reviewer` FOREIGN KEY (`reviewed_by`) REFERENCES `staff_user` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_staff_review_user` FOREIGN KEY (`staff_user_id`) REFERENCES `staff_user` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `staff_address`
--
ALTER TABLE `staff_address`
  ADD CONSTRAINT `fk_staff_address_user` FOREIGN KEY (`staff_user_id`) REFERENCES `staff_user` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `staff_bank_account`
--
ALTER TABLE `staff_bank_account`
  ADD CONSTRAINT `fk_staff_bank_user` FOREIGN KEY (`staff_user_id`) REFERENCES `staff_user` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `staff_category_member`
--
ALTER TABLE `staff_category_member`
  ADD CONSTRAINT `fk_scm_assigned_by` FOREIGN KEY (`assigned_by`) REFERENCES `staff_user` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_scm_category` FOREIGN KEY (`category_id`) REFERENCES `staff_category` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_scm_user` FOREIGN KEY (`staff_user_id`) REFERENCES `staff_user` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `staff_category_role`
--
ALTER TABLE `staff_category_role`
  ADD CONSTRAINT `fk_scr_category` FOREIGN KEY (`category_id`) REFERENCES `staff_category` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_scr_role` FOREIGN KEY (`role_id`) REFERENCES `role` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `staff_change_request`
--
ALTER TABLE `staff_change_request`
  ADD CONSTRAINT `fk_scr_decider` FOREIGN KEY (`decided_by`) REFERENCES `staff_user` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_scr_document` FOREIGN KEY (`supporting_document_id`) REFERENCES `document` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_scr_staff` FOREIGN KEY (`staff_user_id`) REFERENCES `staff_user` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `staff_claim`
--
ALTER TABLE `staff_claim`
  ADD CONSTRAINT `fk_claim_approved_by` FOREIGN KEY (`approved_by`) REFERENCES `staff_user` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_claim_bank` FOREIGN KEY (`paid_bank_id`) REFERENCES `bank_account` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_claim_fund` FOREIGN KEY (`paid_fund_id`) REFERENCES `imprest_fund` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_claim_paid_by` FOREIGN KEY (`paid_by`) REFERENCES `staff_user` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_claim_staff` FOREIGN KEY (`staff_user_id`) REFERENCES `staff_user` (`id`);

--
-- Constraints for table `staff_declaration`
--
ALTER TABLE `staff_declaration`
  ADD CONSTRAINT `fk_staff_decl_recorder` FOREIGN KEY (`recorded_by`) REFERENCES `staff_user` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_staff_decl_user` FOREIGN KEY (`staff_user_id`) REFERENCES `staff_user` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `staff_employment`
--
ALTER TABLE `staff_employment`
  ADD CONSTRAINT `fk_staff_emp_reportsto` FOREIGN KEY (`reports_to_id`) REFERENCES `staff_user` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_staff_emp_user` FOREIGN KEY (`staff_user_id`) REFERENCES `staff_user` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `staff_identity_document`
--
ALTER TABLE `staff_identity_document`
  ADD CONSTRAINT `fk_staff_iddoc_user` FOREIGN KEY (`staff_user_id`) REFERENCES `staff_user` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `staff_payroll_item`
--
ALTER TABLE `staff_payroll_item`
  ADD CONSTRAINT `fk_spi_deduction` FOREIGN KEY (`deduction_type_id`) REFERENCES `deduction_type` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_spi_earning` FOREIGN KEY (`earning_type_id`) REFERENCES `earning_type` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_spi_staff` FOREIGN KEY (`staff_user_id`) REFERENCES `staff_user` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `staff_qualification`
--
ALTER TABLE `staff_qualification`
  ADD CONSTRAINT `fk_staff_qual_user` FOREIGN KEY (`staff_user_id`) REFERENCES `staff_user` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `staff_related_person`
--
ALTER TABLE `staff_related_person`
  ADD CONSTRAINT `fk_staff_related_user` FOREIGN KEY (`staff_user_id`) REFERENCES `staff_user` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `staff_user`
--
ALTER TABLE `staff_user`
  ADD CONSTRAINT `fk_staff_created_by` FOREIGN KEY (`created_by`) REFERENCES `staff_user` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_staff_updated_by` FOREIGN KEY (`updated_by`) REFERENCES `staff_user` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_staff_verified_by` FOREIGN KEY (`verified_by`) REFERENCES `staff_user` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `staff_user_role`
--
ALTER TABLE `staff_user_role`
  ADD CONSTRAINT `fk_sur_role` FOREIGN KEY (`role_id`) REFERENCES `role` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_sur_user` FOREIGN KEY (`staff_user_id`) REFERENCES `staff_user` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `stock_item`
--
ALTER TABLE `stock_item`
  ADD CONSTRAINT `fk_stock_created_by` FOREIGN KEY (`created_by`) REFERENCES `staff_user` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_stock_updated_by` FOREIGN KEY (`updated_by`) REFERENCES `staff_user` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `stock_movement`
--
ALTER TABLE `stock_movement`
  ADD CONSTRAINT `fk_stockmov_entry` FOREIGN KEY (`journal_entry_id`) REFERENCES `journal_entry` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_stockmov_item` FOREIGN KEY (`stock_item_id`) REFERENCES `stock_item` (`id`);

--
-- Constraints for table `store_requisition`
--
ALTER TABLE `store_requisition`
  ADD CONSTRAINT `fk_req_decided_by` FOREIGN KEY (`decided_by`) REFERENCES `staff_user` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_req_issued_by` FOREIGN KEY (`issued_by`) REFERENCES `staff_user` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_req_requested_by` FOREIGN KEY (`requested_by`) REFERENCES `staff_user` (`id`);

--
-- Constraints for table `store_requisition_line`
--
ALTER TABLE `store_requisition_line`
  ADD CONSTRAINT `fk_reqline_head` FOREIGN KEY (`requisition_id`) REFERENCES `store_requisition` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_reqline_item` FOREIGN KEY (`stock_item_id`) REFERENCES `stock_item` (`id`);

--
-- Constraints for table `supplier`
--
ALTER TABLE `supplier`
  ADD CONSTRAINT `fk_supplier_approved_by` FOREIGN KEY (`approved_by`) REFERENCES `staff_user` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_supplier_created_by` FOREIGN KEY (`created_by`) REFERENCES `staff_user` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_supplier_updated_by` FOREIGN KEY (`updated_by`) REFERENCES `staff_user` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `supplier_invoice`
--
ALTER TABLE `supplier_invoice`
  ADD CONSTRAINT `fk_sinv_approved_by` FOREIGN KEY (`approved_by`) REFERENCES `staff_user` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_sinv_bank` FOREIGN KEY (`paid_from_bank_id`) REFERENCES `bank_account` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_sinv_created_by` FOREIGN KEY (`created_by`) REFERENCES `staff_user` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_sinv_paid_by` FOREIGN KEY (`paid_by`) REFERENCES `staff_user` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_sinv_supplier` FOREIGN KEY (`supplier_id`) REFERENCES `supplier` (`id`),
  ADD CONSTRAINT `fk_sinv_updated_by` FOREIGN KEY (`updated_by`) REFERENCES `staff_user` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `supplier_person`
--
ALTER TABLE `supplier_person`
  ADD CONSTRAINT `fk_sperson_supplier` FOREIGN KEY (`supplier_id`) REFERENCES `supplier` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `ticket`
--
ALTER TABLE `ticket`
  ADD CONSTRAINT `fk_ticket_app` FOREIGN KEY (`application_id`) REFERENCES `product_application` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_ticket_assigned` FOREIGN KEY (`assigned_to`) REFERENCES `staff_user` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_ticket_closedby` FOREIGN KEY (`closed_by`) REFERENCES `staff_user` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_ticket_member` FOREIGN KEY (`member_id`) REFERENCES `member` (`id`);

--
-- Constraints for table `ticket_message`
--
ALTER TABLE `ticket_message`
  ADD CONSTRAINT `fk_tmsg_member` FOREIGN KEY (`author_member_id`) REFERENCES `member` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_tmsg_staff` FOREIGN KEY (`author_staff_id`) REFERENCES `staff_user` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_tmsg_ticket` FOREIGN KEY (`ticket_id`) REFERENCES `ticket` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `till_session`
--
ALTER TABLE `till_session`
  ADD CONSTRAINT `fk_ts_cashier` FOREIGN KEY (`cashier_id`) REFERENCES `staff_user` (`id`),
  ADD CONSTRAINT `fk_ts_till` FOREIGN KEY (`till_id`) REFERENCES `till` (`id`),
  ADD CONSTRAINT `fk_ts_verifier` FOREIGN KEY (`verified_by`) REFERENCES `staff_user` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `till_transaction`
--
ALTER TABLE `till_transaction`
  ADD CONSTRAINT `fk_tt_authoriser` FOREIGN KEY (`authorised_by`) REFERENCES `staff_user` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_tt_creator` FOREIGN KEY (`created_by`) REFERENCES `staff_user` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_tt_session` FOREIGN KEY (`till_session_id`) REFERENCES `till_session` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `vacancy`
--
ALTER TABLE `vacancy`
  ADD CONSTRAINT `fk_vacancy_created_by` FOREIGN KEY (`created_by`) REFERENCES `staff_user` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_vacancy_updated_by` FOREIGN KEY (`updated_by`) REFERENCES `staff_user` (`id`) ON DELETE SET NULL;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
