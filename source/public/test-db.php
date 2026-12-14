<?php

try {
    $pdo = new PDO(
        'mysql:host=127.0.0.1;port=3306;dbname=livraison_moto;charset=utf8mb4',
        'root',
        ''
    );

    echo "MySQL connection successful!";

} catch (PDOException $e) {
    echo "Connection failed: " . $e->getMessage();
}
