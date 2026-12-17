<?php
declare(strict_types=1);
/** @var PDO $pdo */
$pdo = require __DIR__.'/dbconnection.php';
$prescriptions = $pdo->query('SELECT p.prescription_id,p.prescription_date,p.next_checkup_date,pa.patient_name FROM prescriptions p JOIN patients pa ON pa.patient_id=p.patient_id ORDER BY p.prescription_date DESC,p.prescription_id DESC LIMIT 100')->fetchAll();
$escape = static fn ($value): string => htmlspecialchars((string)$value, ENT_QUOTES, 'UTF-8');
?>
<!doctype html>
<html lang="en">
<head><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1"><title>Prescription history | Prescript</title><link rel="stylesheet" href="assets/css/app.css"><link rel="stylesheet" href="assets/css/simple-pages.css"></head>
<body><div class="app-shell">
<?php require __DIR__.'/includes/navbar.php'; ?>
<main class="app-main">
  <header class="topbar"><div class="topbar-mark">‹</div><div>≡ Prescript &nbsp; <span class="topbar-context">Clinical workspace</span></div></header>
  <section class="page-head"><div><h1>Prescription history</h1><p>Saved prescriptions.</p></div></section>
  <section class="panel history-panel"><table><thead><tr><th>ID</th><th>Patient</th><th>Prescription date</th><th>Next check-up</th></tr></thead><tbody>
    <?php if(!$prescriptions): ?><tr><td class="empty" colspan="4">No prescriptions saved yet.</td></tr><?php else: foreach($prescriptions as $prescription): ?><tr><td>#<?= (int)$prescription['prescription_id'] ?></td><td><?= $escape($prescription['patient_name']) ?></td><td><?= $escape($prescription['prescription_date']) ?></td><td><?= $escape($prescription['next_checkup_date']) ?></td></tr><?php endforeach; endif; ?>
  </tbody></table></section>
</main></div><script src="assets/js/app.js"></script></body></html>
