USE espace_member;
SELECT * FROM espace_member.formations;
INSERT INTO espace_member.formations (name)
VALUES
('Développement web'),
('Design graphique'),
('Data'),
('Cybersécurité');
INSERT INTO espace_member.members
(name, prenom, email, password_hash, formation_id)
VALUES
('Martin', 'Léa', 'lea.martin@example.com',
'$2y$12$erUPYKST3TCWPh38FZxjSOyi2Mllv9ltjDguloIyejZSZpmujvuSe', 1),

('Bernard', 'Hugo', 'hugo.bernard@example.com',
'$2y$12$erUPYKST3TCWPh38FZxjSOyi2Mllv9ltjDguloIyejZSZpmujvuSe', 1),

('Laurent', 'Emma', 'emma.laurent@example.com',
'$2y$12$erUPYKST3TCWPh38FZxjSOyi2Mllv9ltjDguloIyejZSZpmujvuSe', 2),

('Moreau', 'Lucas', 'lucas.moreau@example.com',
'$2y$12$erUPYKST3TCWPh38FZxjSOyi2Mllv9ltjDguloIyejZSZpmujvuSe', 1),

('Petit', 'Chloé', 'chloe.petit@example.com',
'$2y$12$erUPYKST3TCWPh38FZxjSOyi2Mllv9ltjDguloIyejZSZpmujvuSe', 3),

('Roux', 'Nathan', 'nathan.roux@example.com',
'$2y$12$erUPYKST3TCWPh38FZxjSOyi2Mllv9ltjDguloIyejZSZpmujvuSe', 2);

INSERT INTO espace_member.connexions (membre_id,date_connexion) VALUES ('1','2026-12-21 09:05:00'),
('1','2026-12-22 09:10:00'),('1','2026-12-24 14:30:00'),('2','2026-12-21 09:12:00'),('2','2026-12-23 10:00:00'),
('3','2026-12-22 08:55:00'),('5','	2026-12-23 16:20:00'),('5','2026-12-24 09:00:00');
