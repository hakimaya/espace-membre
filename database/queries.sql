USE espace_member;
SELECT members.name,members.prenom,formations.name FROM members
JOIN formations ON members.formation_id = formations.id
ORDER BY members.name;
SELECT formations.name, COUNT(members.id) AS nombre_membres
FROM formations
LEFT JOIN members ON formations.id = members.formation_id
GROUP BY formations.id, formations.name;