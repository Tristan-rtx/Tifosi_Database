USE tifosi;

-- 1. Noms des focaccias par ordre alphabétique
SELECT nom_focaccia FROM focaccia ORDER BY nom_focaccia ASC;

-- 2. Nombre total d'ingrédients
SELECT COUNT(*) AS total_ingredients FROM ingredient;

-- 3. Prix moyen des focaccias
SELECT AVG(prix_focaccia) AS prix_moyen FROM focaccia;

-- 4. Boissons avec leur marque
SELECT b.nom_boisson, m.nom_marque 
FROM boisson b 
JOIN marque m ON b.id_marque = m.id_marque 
ORDER BY b.nom_boisson;

-- 5. Ingrédients pour une Raclaccia
SELECT i.nom_ingredient 
FROM ingredient i
JOIN comprendre c ON i.id_ingredient = c.id_ingredient
JOIN focaccia f ON c.id_focaccia = f.id_focaccia
WHERE f.nom_focaccia = 'Raclaccia';

-- 6. Nom et nombre d'ingrédients pour chaque focaccia
SELECT f.nom_focaccia, COUNT(c.id_ingredient) AS nb_ingredients
FROM focaccia f
LEFT JOIN comprendre c ON f.id_focaccia = c.id_focaccia
GROUP BY f.nom_focaccia;

-- 7. Focaccia avec le plus d'ingrédients
SELECT f.nom_focaccia
FROM focaccia f
JOIN comprendre c ON f.id_focaccia = c.id_focaccia
GROUP BY f.id_focaccia
ORDER BY COUNT(c.id_ingredient) DESC LIMIT 1;

-- 8. Focaccias contenant de l'ail
SELECT DISTINCT f.nom_focaccia
FROM focaccia f
JOIN comprendre c ON f.id_focaccia = c.id_focaccia
JOIN ingredient i ON c.id_ingredient = i.id_ingredient
WHERE i.nom_ingredient = 'Ail';

-- 9. Ingrédients inutilisés
SELECT nom_ingredient FROM ingredient 
WHERE id_ingredient NOT IN (SELECT id_ingredient FROM comprendre);

-- 10. Focaccias sans champignons
SELECT nom_focaccia FROM focaccia 
WHERE id_focaccia NOT IN (
    SELECT id_focaccia FROM comprendre c 
    JOIN ingredient i ON c.id_ingredient = i.id_ingredient 
    WHERE i.nom_ingredient LIKE '%Champignon%'
);