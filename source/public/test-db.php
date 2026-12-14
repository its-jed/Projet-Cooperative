<?php

try {
    $pdo = require __DIR__ . '/../app/config/database.php';

    echo "Flight database configuration works!";

} catch (Throwable $e) {
    echo "Error: " . $e->getMessage();
}
