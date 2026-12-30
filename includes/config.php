<?php
if (session_status() === PHP_SESSION_NONE) { session_start(); }
$db_host = 'localhost';
$db_name = 'zauq_travels_new';
$db_user = 'root';
$db_pass = '';
mysqli_report(MYSQLI_REPORT_ERROR | MYSQLI_REPORT_STRICT);
try {
    $conn = new mysqli($db_host, $db_user, $db_pass, $db_name);
    $conn->set_charset('utf8mb4');
} catch (mysqli_sql_exception $e) {
    http_response_code(500);
    exit('Database connection failed. Import database/zauq_travels.sql in phpMyAdmin and check includes/config.php.');
}
