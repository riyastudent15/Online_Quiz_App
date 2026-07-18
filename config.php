<?php
$host = 'localhost';
$db   = 'tech_quiz_db';
$user = 'root';
$pass = '';
$charset = 'utf8mb4';

$dsn = "mysql:host=$host;dbname=$db;charset=$charset";
$options = [
    PDO::ATTR_ERRMODE            => PDO::ERRMODE_EXCEPTION,
    PDO::ATTR_DEFAULT_FETCH_MODE => PDO::FETCH_ASSOC,
    PDO::ATTR_EMULATE_PREPARES   => false,
];

try {
    $pdo = new PDO($dsn, $user, $pass, $options);
} catch (\PDOException $e) {
    // If database does not exist, we try to create it. For production, this should be handled differently.
    if ($e->getCode() == 1049) {
        try {
            $pdo_temp = new PDO("mysql:host=$host;charset=$charset", $user, $pass, $options);
            $sql = file_get_contents('database.sql');
            $pdo_temp->exec($sql);
            $pdo = new PDO($dsn, $user, $pass, $options);
        } catch (\PDOException $ex) {
            die(json_encode(['error' => 'Database connection failed: ' . $ex->getMessage()]));
        }
    } else {
        die(json_encode(['error' => 'Database connection failed: ' . $e->getMessage()]));
    }
}
?>
