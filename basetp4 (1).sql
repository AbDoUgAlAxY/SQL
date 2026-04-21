-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Hôte : 127.0.0.1
-- Généré le : mar. 21 avr. 2026 à 22:12
-- Version du serveur : 10.4.32-MariaDB
-- Version de PHP : 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de données : `basetp4`
--

-- --------------------------------------------------------

--
-- Structure de la table `modules`
--

CREATE TABLE `modules` (
  `codeModule` varchar(5) NOT NULL,
  `intitule` varchar(30) DEFAULT NULL,
  `coef` int(11) DEFAULT NULL,
  `idenseignant` varchar(5) DEFAULT NULL
) ;

--
-- Déchargement des données de la table `modules`
--

INSERT INTO `modules` (`codeModule`, `intitule`, `coef`, `idenseignant`) VALUES
('BDL2', 'Bases de donnees', 3, '10'),
('IAM1', 'Intelligence artificielle', 4, '15'),
('SEL3', 'Systeme d\'exploitation', 2, '11'),
('SIL2', 'Systeme d\'information', 4, '11');

-- --------------------------------------------------------

--
-- Structure de la table `personnes`
--

CREATE TABLE `personnes` (
  `idPersonne` varchar(4) NOT NULL,
  `numSec` int(11) DEFAULT NULL,
  `nom` varchar(20) DEFAULT NULL,
  `prenom` varchar(20) DEFAULT NULL,
  `dateNai` date DEFAULT NULL,
  `adresse` varchar(50) DEFAULT 'Algerie'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `personnes`
--

INSERT INTO `personnes` (`idPersonne`, `numSec`, `nom`, `prenom`, `dateNai`, `adresse`) VALUES
('10', 31980, 'kara', 'lyes', '1980-05-18', 'alger'),
('11', 41981, 'salmi', 'riad', '1981-01-09', NULL),
('13', 41985, NULL, 'Ryma', '1985-02-26', 'bejaia'),
('15', 31981, 'faid', 'bilal', '1980-09-12', 'setif'),
('1MI', 11992, 'kabli', 'cilia', '1992-01-20', 'bejaia'),
('2MI', 21991, 'adi', 'mounir', '1991-03-25', 'bouira'),
('NULL', 51989, 'kasri', 'amine', '1989-05-01', 'bejaia');

-- --------------------------------------------------------

--
-- Structure de la table `suivre`
--

CREATE TABLE `suivre` (
  `idEtudiant` varchar(5) NOT NULL,
  `idModule` varchar(5) NOT NULL,
  `note` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `suivre`
--

INSERT INTO `suivre` (`idEtudiant`, `idModule`, `note`) VALUES
('2MI', 'SEL3', 11),
('2MI', 'SIL2', 14);

--
-- Index pour les tables déchargées
--

--
-- Index pour la table `modules`
--
ALTER TABLE `modules`
  ADD PRIMARY KEY (`codeModule`),
  ADD KEY `idenseignant` (`idenseignant`);

--
-- Index pour la table `personnes`
--
ALTER TABLE `personnes`
  ADD PRIMARY KEY (`idPersonne`),
  ADD UNIQUE KEY `ck3` (`numSec`);

--
-- Index pour la table `suivre`
--
ALTER TABLE `suivre`
  ADD PRIMARY KEY (`idEtudiant`,`idModule`),
  ADD KEY `idModule` (`idModule`);

--
-- Contraintes pour les tables déchargées
--

--
-- Contraintes pour la table `modules`
--
ALTER TABLE `modules`
  ADD CONSTRAINT `modules_ibfk_1` FOREIGN KEY (`idenseignant`) REFERENCES `personnes` (`idPersonne`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Contraintes pour la table `suivre`
--
ALTER TABLE `suivre`
  ADD CONSTRAINT `suivre_ibfk_1` FOREIGN KEY (`idEtudiant`) REFERENCES `personnes` (`idPersonne`) ON UPDATE CASCADE,
  ADD CONSTRAINT `suivre_ibfk_2` FOREIGN KEY (`idModule`) REFERENCES `modules` (`codeModule`) ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
