-- phpMyAdmin SQL Dump
-- version 5.2.0
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Waktu pembuatan: 23 Nov 2026 pada 11.00
-- Versi server: 10.4.25-MariaDB
-- Versi PHP: 7.4.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `dadakan_volleyball`
--

-- --------------------------------------------------------

--
-- Struktur dari tabel `admin_users`
--

CREATE TABLE `admin_users` (
  `id` int(11) NOT NULL,
  `email` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `password_hash` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `full_name` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Administrator',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `admin_users`
--

INSERT INTO `admin_users` (`id`, `email`, `password_hash`, `full_name`, `created_at`) VALUES
(1, 'admin@dadakan.com', '$2y$10$Xf.VZhbflVj1slXjM5XlOu5Uq714N.H2ExonaT5O0VGjF9xxVg8Oa', 'Panitia Turnamen', '2026-11-19 02:29:40');

-- --------------------------------------------------------

--
-- Struktur dari tabel `registrations`
--

CREATE TABLE `registrations` (
  `id` int(11) NOT NULL,
  `code` varchar(15) COLLATE utf8mb4_unicode_ci NOT NULL,
  `team_name` varchar(70) COLLATE utf8mb4_unicode_ci NOT NULL,
  `origin` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `captain_name` varchar(70) COLLATE utf8mb4_unicode_ci NOT NULL,
  `whatsapp` varchar(25) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(120) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `manager_name` varchar(70) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `payment_method` enum('Transfer bank','QRIS') COLLATE utf8mb4_unicode_ci NOT NULL,
  `payer_name` varchar(70) COLLATE utf8mb4_unicode_ci NOT NULL,
  `proof_path` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` enum('pending','approved','rejected') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pending',
  `payment_verified` tinyint(1) NOT NULL DEFAULT 0,
  `admin_note` text COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `reviewed_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `registrations`
--

INSERT INTO `registrations` (`id`, `code`, `team_name`, `origin`, `captain_name`, `whatsapp`, `email`, `manager_name`, `payment_method`, `payer_name`, `proof_path`, `status`, `payment_verified`, `admin_note`, `created_at`, `reviewed_at`) VALUES
(1, 'DV-CFBD4E', 'GARUDA JAYANARA', 'ADALAH', 'SATRIA', '081357984301', NULL, NULL, 'QRIS', 'COBA', 'uploads/proofs/proof_DV-CFBD4E_1795055917.jpg', 'approved', 1, NULL, '2026-11-19 02:38:37', '2026-11-19 02:39:53');

-- --------------------------------------------------------

--
-- Struktur dari tabel `registration_players`
--

CREATE TABLE `registration_players` (
  `id` int(11) NOT NULL,
  `registration_id` int(11) NOT NULL,
  `player_name` varchar(70) COLLATE utf8mb4_unicode_ci NOT NULL,
  `jersey_number` int(11) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `registration_players`
--

INSERT INTO `registration_players` (`id`, `registration_id`, `player_name`, `jersey_number`, `created_at`) VALUES
(1, 1, 'SATU', 1, '2026-11-19 02:38:37'),
(2, 1, 'DUA', 2, '2026-11-19 02:38:37'),
(3, 1, 'TIGA', 3, '2026-11-19 02:38:37'),
(4, 1, 'EMPAT', 4, '2026-11-19 02:38:37'),
(5, 1, 'LIMA', 5, '2026-11-19 02:38:37'),
(6, 1, 'ENAM', 6, '2026-11-19 02:38:37');

-- --------------------------------------------------------

--
-- Struktur dari tabel `tournament_matches`
--

CREATE TABLE `tournament_matches` (
  `id` int(11) NOT NULL,
  `round_name` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `round_order` int(11) NOT NULL DEFAULT 1,
  `match_number` int(11) NOT NULL DEFAULT 1,
  `team1_id` int(11) DEFAULT NULL,
  `team1_name` varchar(70) COLLATE utf8mb4_unicode_ci NOT NULL,
  `team1_score` int(11) DEFAULT NULL,
  `team2_id` int(11) DEFAULT NULL,
  `team2_name` varchar(70) COLLATE utf8mb4_unicode_ci NOT NULL,
  `team2_score` int(11) DEFAULT NULL,
  `match_date` datetime DEFAULT NULL,
  `court_name` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT 'Lapangan Utama',
  `status` enum('scheduled','live','completed') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'scheduled',
  `winner_team` enum('team1','team2','draw') COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `notes` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `tournament_matches`
--

INSERT INTO `tournament_matches` (`id`, `round_name`, `round_order`, `match_number`, `team1_id`, `team1_name`, `team1_score`, `team2_id`, `team2_name`, `team2_score`, `match_date`, `court_name`, `status`, `winner_team`, `notes`, `created_at`, `updated_at`) VALUES
(1, 'Babak 16 Besar', 1, 1, 1, 'GARUDA JAYANARA', 2, 1, 'GARUDA JAYANARA', 1, '2026-11-19 10:09:00', 'Lapangan Utama', 'completed', 'team1', NULL, '2026-11-19 03:09:21', '2026-11-19 06:48:10');

--
-- Indexes for dumped tables
--

--
-- Indeks untuk tabel `admin_users`
--
ALTER TABLE `admin_users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indeks untuk tabel `registrations`
--
ALTER TABLE `registrations`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `code` (`code`),
  ADD KEY `idx_reg_status` (`status`),
  ADD KEY `idx_reg_code` (`code`),
  ADD KEY `idx_reg_wa` (`whatsapp`);

--
-- Indeks untuk tabel `registration_players`
--
ALTER TABLE `registration_players`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unique_team_jersey` (`registration_id`,`jersey_number`);

--
-- Indeks untuk tabel `tournament_matches`
--
ALTER TABLE `tournament_matches`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_round_order` (`round_order`),
  ADD KEY `idx_match_status` (`status`);

--
-- AUTO_INCREMENT untuk tabel yang dibuang
--

--
-- AUTO_INCREMENT untuk tabel `admin_users`
--
ALTER TABLE `admin_users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT untuk tabel `registrations`
--
ALTER TABLE `registrations`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT untuk tabel `registration_players`
--
ALTER TABLE `registration_players`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT untuk tabel `tournament_matches`
--
ALTER TABLE `tournament_matches`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- Ketidakleluasaan untuk tabel pelimpahan (Dumped Tables)
--

--
-- Ketidakleluasaan untuk tabel `registration_players`
--
ALTER TABLE `registration_players`
  ADD CONSTRAINT `fk_player_registration` FOREIGN KEY (`registration_id`) REFERENCES `registrations` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
