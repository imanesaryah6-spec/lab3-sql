-- Création des tables et données d'exemple (bibliothèque)
CREATE TABLE auteur (id INT PRIMARY KEY AUTO_INCREMENT, nom VARCHAR(100));
CREATE TABLE ouvrage (id INT PRIMARY KEY AUTO_INCREMENT, titre VARCHAR(150), auteur_id INT, disponible BOOLEAN DEFAULT TRUE);
CREATE TABLE abonne (id INT PRIMARY KEY AUTO_INCREMENT, nom VARCHAR(100), email VARCHAR(150));
CREATE TABLE emprunt (id INT PRIMARY KEY AUTO_INCREMENT, abonne_id INT, ouvrage_id INT, date_emprunt DATE, date_fin_prevue DATE, date_retour_effective DATE);

INSERT INTO auteur (nom) VALUES ('Hugo'),('Camus'),('Zola'),('Balzac'),('Molière');
INSERT INTO ouvrage (titre, auteur_id, disponible) VALUES
('Les Misérables',1,TRUE),('Notre-Dame de Paris',1,FALSE),('L''Étranger',2,TRUE),
('La Peste',2,FALSE),('Germinal',3,TRUE),('Le Père Goriot',4,TRUE),('Tartuffe',5,FALSE);
INSERT INTO abonne (nom, email) VALUES
('Ali','ali@example.com'),('Sara','sara@test.org'),('Omar','omar@gmail.com'),('Lina','lina@yahoo.fr');
INSERT INTO emprunt (abonne_id, ouvrage_id, date_emprunt, date_fin_prevue, date_retour_effective) VALUES
(1,2,'2026-10-01','2026-10-15',NULL),(2,4,'2026-11-01','2026-11-15',NULL),
(3,7,'2026-11-20','2027-01-10',NULL),(4,1,'2026-09-01','2026-09-15','2026-09-12');
