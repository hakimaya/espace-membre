USE espace_member;
SELECT members.name,members.prenom,formations.name FROM members
JOIN formations ON members.formation_id = formations.id
ORDER BY members.name;