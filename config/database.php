(<?php
require_once __DIR__ . '/credentials.php';
$dsn = "mysql:host=127.0.0.1;port=3306;dbname=espace_member;charset=utf8mb4";
try{
    $pdo = new PDO($dsn,$username,$password);
}
catch(PDOException $e)
{
    exit("Echec de la connexion a la base de donnees.");
}
?>