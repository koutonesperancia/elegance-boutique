<?php
$pdo = new PDO(
    'mysql:host=localhost;dbname=elegance_boutique;charset=utf8mb4',
    'root',
    '1234',
    [PDO::ATTR_ERRMODE => PDO::ERRMODE_EXCEPTION]
);