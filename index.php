<?php
require_once __DIR__ . '/config.php';
require_once __DIR__ . '/functions.php';

$error = null;
$counts = [];
$loans = [];

try {
    $pdo = get_pdo();
    $counts = get_table_counts($pdo);
    $loans = get_loans_summary($pdo);
} catch (Throwable $e) {
    $error = $e->getMessage();
}
?>
<!DOCTYPE html>
<html lang="ms">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>MK05 - Lab Loan Database</title>
  <link rel="stylesheet"
        href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css">
</head>
<body>
  <main class="container py-4">
    <h1 class="h3 mb-3">DFP40443 MK05: lab_loan Dashboard</h1>

    <?php if ($error !== null): ?>
      <div class="alert alert-danger"><?= htmlspecialchars($error) ?></div>
    <?php else: ?>
      <div class="row g-3 mb-4">
        <?php foreach ($counts as $table => $total): ?>
          <div class="col-6 col-md-3">
            <div class="card p-3">
              <div class="text-muted small"><?= htmlspecialchars($table) ?></div>
              <div class="fs-4 fw-bold"><?= $total ?></div>
            </div>
          </div>
        <?php endforeach; ?>
      </div>

      <div class="table-responsive">
        <table class="table table-bordered table-striped">
          <thead>
            <tr>
              <th>ID</th>
              <th>Peminjam</th>
              <th>Kod</th>
              <th>Item</th>
              <th>Pinjam</th>
              <th>Pulang Sepatutnya</th>
              <th>Status</th>
            </tr>
          </thead>
          <tbody>
            <?php foreach ($loans as $row): ?>
              <tr>
                <td><?= (int)$row['loan_id'] ?></td>
                <td><?= htmlspecialchars($row['borrower']) ?></td>
                <td><?= htmlspecialchars($row['item_code']) ?></td>
                <td><?= htmlspecialchars($row['item_name']) ?></td>
                <td><?= htmlspecialchars($row['loan_date']) ?></td>
                <td><?= htmlspecialchars($row['due_date']) ?></td>
                <td><?= htmlspecialchars($row['status']) ?></td>
              </tr>
            <?php endforeach; ?>
          </tbody>
        </table>
      </div>
    <?php endif; ?>
  </main>
</body>
</html>