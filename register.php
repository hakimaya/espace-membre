<?php
require_once __DIR__ . '/config/database.php';
$stm = $pdo->query("SELECT id,name FROM formations");
$formation = $stm->fetchAll(PDO::FETCH_ASSOC);
?>