<?php

$host = '127.0.0.1';
$dbname = 'livraison_moto';
$username = 'root';
$password = '';

try {
    $pdo = new PDO(
        "mysql:host=$host;port=3306;dbname=$dbname;charset=utf8mb4",
        $username,
        $password
    );

    $pdo->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);
    $pdo->setAttribute(PDO::ATTR_DEFAULT_FETCH_MODE, PDO::FETCH_ASSOC);

    return $pdo;

} catch (PDOException $e) {
    error_log($e->getMessage());
    throw new RuntimeException('Database connection failed.');
}
