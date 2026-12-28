USE espace_member;
SELECT members.name,members.prenom,formations.name FROM members
JOIN formations ON members.formation_id = formations.id
ORDER BY members.name;
SELECT formations.name, COUNT(members.id) AS nombre_membres
FROM formations
LEFT JOIN members ON formations.id = members.formation_id
GROUP BY formations.id, formations.name;
SELECT members.prenom, members.name
FROM members
LEFT JOIN connexions ON members.id = connexions.membre_id
WHERE connexions.id IS NULL;
SELECT members.prenom, MAX(connexions.date_connexion) AS derniere_connexion
FROM members
LEFT JOIN connexions ON members.id = connexions.membre_id
GROUP BY members.id, members.prenom
ORDER BY derniere_connexion DESC;

SELECT members.name, members.prenom, formations.name AS formation,
       connexions.date_connexion
FROM connexions
JOIN members ON connexions.membre_id = members.id
JOIN formations ON members.formation_id = formations.id
ORDER BY connexions.date_connexion DESC;