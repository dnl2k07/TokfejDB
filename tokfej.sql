-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Gép: 127.0.0.1
-- Létrehozás ideje: 2025. Nov 05. 11:28
-- Kiszolgáló verziója: 10.4.28-MariaDB
-- PHP verzió: 8.2.4

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Adatbázis: `tokfej`
--
CREATE DATABASE IF NOT EXISTS `tokfej` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE `tokfej`;

-- --------------------------------------------------------

--
-- Tábla szerkezet ehhez a táblához `cheat`
--

CREATE TABLE `cheat` (
  `azon` int(11) NOT NULL,
  `idopont` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- A tábla adatainak kiíratása `cheat`
--

INSERT INTO `cheat` (`azon`, `idopont`) VALUES
(2, '2025-11-05 09:57:39');

-- --------------------------------------------------------

--
-- Tábla szerkezet ehhez a táblához `tokfej`
--

CREATE TABLE `tokfej` (
  `azon` int(11) NOT NULL,
  `nev` varchar(255) NOT NULL,
  `pont` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- A tábla adatainak kiíratása `tokfej`
--

INSERT INTO `tokfej` (`azon`, `nev`, `pont`) VALUES
(1, 'dani', 12),
(2, 'teddy', 676),
(3, 'yolo', 33),
(4, 'petya', 6767);

--
-- Indexek a kiírt táblákhoz
--

--
-- A tábla indexei `cheat`
--
ALTER TABLE `cheat`
  ADD KEY `azon` (`azon`);

--
-- A tábla indexei `tokfej`
--
ALTER TABLE `tokfej`
  ADD PRIMARY KEY (`azon`),
  ADD UNIQUE KEY `nev` (`nev`);

--
-- A kiírt táblák AUTO_INCREMENT értéke
--

--
-- AUTO_INCREMENT a táblához `tokfej`
--
ALTER TABLE `tokfej`
  MODIFY `azon` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- Megkötések a kiírt táblákhoz
--

--
-- Megkötések a táblához `cheat`
--
ALTER TABLE `cheat`
  ADD CONSTRAINT `cheat_ibfk_1` FOREIGN KEY (`azon`) REFERENCES `tokfej` (`azon`) ON DELETE CASCADE ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
