-- Lab 3 : Requêtes SQL - Gestion de bibliothèque

-- 1. Ouvrages récents : récupérer les 3 ouvrages les plus récemment ajoutés
SELECT * FROM ouvrage ORDER BY id DESC LIMIT 3;

-- 2. Auteurs à nom long : lister les auteurs dont le nom comporte au moins 5 caractères
SELECT * FROM auteur WHERE CHAR_LENGTH(nom) >= 5;

-- 3. Abonnés hors domaine : abonnés dont l'email n'est ni @example.com ni @test.org
SELECT nom, email FROM abonne
WHERE email NOT LIKE '%@example.com' AND email NOT LIKE '%@test.org';

-- 4. Emprunts en retard : date de fin prévue dépassée et livre non retourné
SELECT * FROM emprunt
WHERE date_fin_prevue < CURDATE() AND date_retour_effective IS NULL;

-- 5. Statistiques par auteur : nombre total d'ouvrages et nombre d'ouvrages disponibles
SELECT a.id, a.nom,
       COUNT(o.id) AS total_ouvrages,
       SUM(CASE WHEN o.disponible = TRUE THEN 1 ELSE 0 END) AS ouvrages_disponibles
FROM auteur a
LEFT JOIN ouvrage o ON o.auteur_id = a.id
GROUP BY a.id, a.nom;
