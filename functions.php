<?php
function get_pdo(): PDO
{
    $dsn = sprintf(
        'mysql:host=%s;port=%s;dbname=%s;charset=utf8mb4',
        DB_HOST,
        DB_PORT,
        DB_NAME
    );

    return new PDO($dsn, DB_USER, DB_PASS, [
        PDO::ATTR_ERRMODE => PDO::ERRMODE_EXCEPTION,
        PDO::ATTR_DEFAULT_FETCH_MODE => PDO::FETCH_ASSOC,
        PDO::ATTR_EMULATE_PREPARES => false,
    ]);
}

function get_loans_summary(PDO $pdo): array
{
    $sql = "
        SELECT
            l.loan_id,
            m.full_name AS borrower,
            i.item_code,
            i.item_name,
            l.loan_date,
            l.due_date,
            l.return_date,
            l.status
        FROM loans l
        JOIN members m ON m.member_id = l.member_id
        JOIN items i ON i.item_id = l.item_id
        ORDER BY l.loan_id DESC
    ";
    return $pdo->query($sql)->fetchAll();
}

function get_table_counts(PDO $pdo): array
{
    $tables = ['members', 'categories', 'items', 'loans'];
    $counts = [];

    foreach ($tables as $table) {
        $stmt = $pdo->query("SELECT COUNT(*) AS total FROM {$table}");
        $counts[$table] = (int)($stmt->fetch()['total'] ?? 0);
    }

    return $counts;
}