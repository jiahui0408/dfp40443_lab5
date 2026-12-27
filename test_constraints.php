<?php
require_once __DIR__ . '/config.php';
require_once __DIR__ . '/functions.php';

header('Content-Type: text/plain; charset=utf-8');

try {
    $pdo = get_pdo();
} catch (Throwable $e) {
    exit("DB connection failed: " . $e->getMessage() . PHP_EOL);
}

$tests = [
    'FK_invalid_member' => function () use ($pdo) {
        $stmt = $pdo->prepare(
            "INSERT INTO loans (member_id, item_id, loan_date, due_date, status)
             VALUES (999999, 1, CURDATE(), DATE_ADD(CURDATE(), INTERVAL 7 DAY), 'borrowed')"
        );
        $stmt->execute();
    },
    'UNIQUE_duplicate_item_code' => function () use ($pdo) {
        $stmt = $pdo->prepare(
            "INSERT INTO items (category_id, item_code, item_name, total_qty, available_qty)
             VALUES (1, 'ITM-001', 'Duplicate Test', 1, 1)"
        );
        $stmt->execute();
    },
    'CHECK_negative_qty' => function () use ($pdo) {
        $stmt = $pdo->prepare(
            "INSERT INTO items (category_id, item_code, item_name, total_qty, available_qty)
             VALUES (1, 'ITM-ERR', 'Negative Test', -1, 0)"
        );
        $stmt->execute();
    },
];

foreach ($tests as $name => $fn) {
    try {
        $fn();
        echo "[FAIL] {$name}: constraint did NOT block invalid row" . PHP_EOL;
    } catch (PDOException $e) {
        echo "[PASS] {$name}: blocked (" . $e->getCode() . ") - " . $e->getMessage() . PHP_EOL;
    }
}