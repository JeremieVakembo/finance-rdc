-- Table clients
CREATE TABLE clients (
id SERIAL PRIMARY KEY,
nom TEXT NOT NULL,
pays TEXT,
date_creation DATE
);
-- Table produits
CREATE TABLE produits (
id SERIAL PRIMARY KEY,
nom TEXT NOT NULL,
prix NUMERIC(10,2) NOT NULL
);
-- Table ventes
CREATE TABLE ventes (
id SERIAL PRIMARY KEY,
client_id INTEGER REFERENCES clients(id),
produit_id INTEGER REFERENCES produits(id),
quantite INTEGER CHECK (quantite > 0),
date_vente DATE NOT NULL
);

-- Clients
INSERT INTO clients (nom, pays, date_creation)
VALUES
('Aminata', 'Sénégal', '2025-01-10'),
('Jean', 'France', '2025-02-01'),
('Fatou', 'Cameroun', '2025-01-15'),
('Luc', 'Belgique', '2025-02-05');

-- Produits
INSERT INTO produits (nom, prix) VALUES
('Ordinateur Portable', 1200),
('Casque Audio', 80),
('Souris USB', 30),
('Clé USB 32GB', 15);

-- Ventes
INSERT INTO ventes (client_id, produit_id,
quantite, date_vente) VALUES
(1, 1, 1, '2025-02-10'),
(1, 2, 2, '2025-02-10'),
(2, 3, 1, '2025-02-11'),
(3, 2, 1, '2025-02-12'),
(4, 4, 3, '2025-02-12');

-- Requêtes de sélection
SELECT * FROM clients; -- Affiche tous les clients
SELECT * FROM produits; -- Affiche tous les produits
SELECT * FROM ventes; -- Affiche toutes les ventes

--1.Compter les clients par pays
SELECT pays, COUNT(*) AS nb_clients
FROM clients
GROUP BY pays;

--2.Trier les produits par prix
SELECT nom, prix
FROM produits
ORDER BY prix DESC;

--3.Afficher les ventes du 11 février
SELECT * FROM ventes
WHERE date_vente = '2025-02-11';

--4.Combien de produits vendus au total ?
SELECT SUM(quantite) AS total_produits
FROM ventes;

--5.Combien de clients ont déjà acheté ?
SELECT COUNT(DISTINCT client_id) AS
clients_ayant_achete
FROM ventes;
