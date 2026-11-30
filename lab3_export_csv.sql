-- Export CSV des 5 résultats (adapter le dossier selon: SHOW VARIABLES LIKE 'secure_file_priv';)
SELECT * FROM ouvrage ORDER BY id DESC LIMIT 3
INTO OUTFILE '/var/lib/mysql-files/resultat1.csv' FIELDS TERMINATED BY ',' ENCLOSED BY '"' LINES TERMINATED BY '\n';

SELECT * FROM auteur WHERE CHAR_LENGTH(nom) >= 5
INTO OUTFILE '/var/lib/mysql-files/resultat2.csv' FIELDS TERMINATED BY ',' ENCLOSED BY '"' LINES TERMINATED BY '\n';

SELECT nom, email FROM abonne
WHERE email NOT LIKE '%@example.com' AND email NOT LIKE '%@test.org'
INTO OUTFILE '/var/lib/mysql-files/resultat3.csv' FIELDS TERMINATED BY ',' ENCLOSED BY '"' LINES TERMINATED BY '\n';

SELECT * FROM emprunt
WHERE date_fin_prevue < CURDATE() AND date_retour_effective IS NULL
INTO OUTFILE '/var/lib/mysql-files/resultat4.csv' FIELDS TERMINATED BY ',' ENCLOSED BY '"' LINES TERMINATED BY '\n';

SELECT a.id, a.nom, COUNT(o.id) AS total_ouvrages,
       SUM(CASE WHEN o.disponible = TRUE THEN 1 ELSE 0 END) AS ouvrages_disponibles
FROM auteur a LEFT JOIN ouvrage o ON o.auteur_id = a.id
GROUP BY a.id, a.nom
INTO OUTFILE '/var/lib/mysql-files/resultat5.csv' FIELDS TERMINATED BY ',' ENCLOSED BY '"' LINES TERMINATED BY '\n';
