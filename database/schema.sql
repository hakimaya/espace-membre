DROP DATABASE IF EXISTS espace_member;
CREATE DATABASE espace_member;
USE espace_member;
CREATE TABLE formations(
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(255) NOT NULL UNIQUE
);
CREATE TABLE members (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(40) NOT NULL,
    prenom VARCHAR(40) NOT NULL,
    email VARCHAR(150) UNIQUE NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    formation_id  INT NOT NULL,
    createdAt DATETIME,
    FOREIGN KEY(formation_id) REFERENCES formations(id)
);
CREATE TABLE connexions(
    id INT PRIMARY KEY AUTO_INCREMENT,
    membre_id INT NOT NULL,
    FOREIGN KEY(membre_id) REFERENCES members(id),
    date_connexion DATETIME
)