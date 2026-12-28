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
