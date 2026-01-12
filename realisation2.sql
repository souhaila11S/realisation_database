-- =========================================================
-- Base de données : Blog (realisation2)
-- Script SQL final - Création + Insertions + Requêtes
-- =========================================================

-- 1) Création de la base de données
CREATE DATABASE realisation2;
USE realisation2;

-- =========================================================
-- 2) Création des tables
-- =========================================================

-- Table Utilisateur
CREATE TABLE Utilisateur (
    id_utilisateur INT PRIMARY KEY,
    nom VARCHAR(100),
    prenom VARCHAR(100),
    email VARCHAR(150),
    mot_de_passe VARCHAR(100)
);

-- Table Article
CREATE TABLE Article (
    id_article INT PRIMARY KEY,
    titre VARCHAR(200),
    contenu TEXT,
    date_pub DATE,
    statut ENUM('Publié','Archivé'),
    priorite INT,
    id_utilisateur INT,
    FOREIGN KEY (id_utilisateur) REFERENCES Utilisateur(id_utilisateur)
);

-- =========================================================
-- 3) Insertion des données
-- =========================================================

INSERT INTO Utilisateur VALUES
(100, 'Ahmed Alami', 'Ahmed', 'ahmed@gmail.com', '1234'),
(222, 'Test User', 'Test', 'test@gmail.com', 'test'),
(300, 'EL Amrani', 'Youssef', 'elamrani@gmail.com', 'pass');

INSERT INTO Article VALUES
(155, 'Article test', 'Contenu', '2025-12-15', 'Publié', 1, 100),
(156, 'Ancien article', 'Contenu', '2025-11-10', 'Archivé', 2, 100);

-- =========================================================
-- 4) Requêtes SELECT
-- =========================================================

-- Tous les articles (titre, date)
SELECT titre, date_pub FROM Article;

-- Utilisateurs dont le nom commence par 'EL'
SELECT * FROM Utilisateur
WHERE nom LIKE 'EL%';

-- Articles de l'utilisateur 100 classés par priorité et date
SELECT * FROM Article
WHERE id_utilisateur = 100
ORDER BY priorite ASC, date_pub ASC;

-- Articles publiés le mois dernier
SELECT *
FROM Article
WHERE statut = 'Publié'
AND date_pub >= DATE_SUB(CURDATE(), INTERVAL 1 MONTH);

-- Articles publiés aujourd’hui
SELECT *
FROM Article
WHERE date_pub = CURDATE();

-- Articles archivés de l'utilisateur 100
SELECT *
FROM Article
WHERE id_utilisateur = 100
AND statut = 'Archivé';

-- Nombre d’articles publiés par Ahmed Alami
SELECT COUNT(*) AS nb_articles
FROM Article A
JOIN Utilisateur U 
ON A.id_utilisateur = U.id_utilisateur
WHERE U.nom = 'Ahmed Alami'
AND A.statut = 'Publié';

-- Nombre d’articles publiés par mois en 2025
SELECT MONTH(date_pub) AS mois, COUNT(*) AS total
FROM Article
WHERE YEAR(date_pub) = 2025
AND statut = 'Publié'
GROUP BY MONTH(date_pub);

-- =========================================================
-- 5) UPDATE
-- =========================================================

UPDATE Article
SET date_pub = '2026-01-02'
WHERE id_article = 155;

UPDATE Article
SET statut = 'Archivé'
WHERE id_article = 155;

-- =========================================================
-- 6) DELETE
-- =========================================================

DELETE FROM Article
WHERE id_utilisateur = 222;

DELETE FROM Utilisateur
WHERE id_utilisateur = 100;

-- =========================================================
-- 7) Vérification finale
-- =========================================================

SELECT * FROM Utilisateur;
SELECT * FROM Article;

-- ===================== FIN =====================
