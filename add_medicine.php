<?php
declare(strict_types=1);
session_start();
/** @var PDO $pdo */
$pdo = require __DIR__.'/dbconnection.php';
if (empty($_SESSION['csrf_token'])) $_SESSION['csrf_token'] = bin2hex(random_bytes(32));
$escape = static fn ($value): string => htmlspecialchars((string)$value, ENT_QUOTES, 'UTF-8');
$notice = '';
$errors = [];
$form = ['medicine_name'=>'','brand_name'=>'','strength'=>'','dosage_form'=>''];

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
  if (!hash_equals($_SESSION['csrf_token'], $_POST['csrf_token'] ?? '')) { http_response_code(400); exit('Invalid form token.'); }
  foreach ($form as $key => $_) $form[$key] = trim((string)($_POST[$key] ?? ''));
  if ($form['medicine_name'] === '') $errors[] = 'Medicine name is required.';
  if (!$errors) {
    try {
      $statement = $pdo->prepare('INSERT INTO medicines (medicine_name, brand_name, strength, dosage_form, is_active) VALUES (?, ?, ?, ?, 1)');
      $statement->execute([$form['medicine_name'], $form['brand_name'] ?: null, $form['strength'] ?: null, $form['dosage_form'] ?: null]);
      $notice = 'Medicine added.';
      $form = ['medicine_name'=>'','brand_name'=>'','strength'=>'','dosage_form'=>''];
    } catch (PDOException $exception) { $errors[] = 'Could not add medicine: '.$exception->getMessage(); }
  }
}
$medicines = $pdo->query('SELECT medicine_id, medicine_name, brand_name, strength, dosage_form FROM medicines WHERE is_active = 1 ORDER BY medicine_name')->fetchAll();
?>
<!doctype html>
<html lang="en">
<head>
  <meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1">
  <title>Add medicine | Prescript</title>
  <link rel="stylesheet" href="assets/css/app.css">
  <link rel="stylesheet" href="assets/css/add-medicine.css">
</head>
<body>
<div class="app-shell">
  <?php require __DIR__.'/includes/navbar.php'; ?>
  <main class="app-main">
    <header class="topbar"><div class="topbar-mark">‹</div><div>≡ Prescript &nbsp; <span class="topbar-context">Clinical workspace</span></div></header>
    <section class="page-head"><div><h1>Add medicine</h1><p>Add medicines to the shared library used by the prescription maker.</p></div></section>
    <?php if ($notice): ?><div class="notice"><?= $escape($notice) ?></div><?php endif; ?>
    <?php if ($errors): ?><div class="errors"><?php foreach($errors as $error): ?><div><?= $escape($error) ?></div><?php endforeach; ?></div><?php endif; ?>
    <form class="medicine-layout" method="post">
      <input type="hidden" name="csrf_token" value="<?= $escape($_SESSION['csrf_token']) ?>">
      <section class="panel medicine-form-panel">
        <div class="step">01 / MEDICINE DETAILS</div><h2 class="panel-title">New medicine</h2><p class="panel-subtitle">Enter the generic medicine information.</p>
        <div class="field"><label for="medicine_name">Medicine name *</label><input id="medicine_name" name="medicine_name" required value="<?= $escape($form['medicine_name']) ?>"></div>
        <div class="field"><label for="brand_name">Brand name</label><input id="brand_name" name="brand_name" value="<?= $escape($form['brand_name']) ?>"></div>
        <div class="field"><label for="strength">Strength</label><input id="strength" name="strength" placeholder="e.g. 80 mg / 10 mg" value="<?= $escape($form['strength']) ?>"></div>
        <div class="field"><label for="dosage_form">Dosage form</label><input id="dosage_form" name="dosage_form" placeholder="Tablet, capsule, syrup..." value="<?= $escape($form['dosage_form']) ?>"></div>
        <div class="form-actions"><button class="button button-primary" type="submit">Add medicine</button></div>
      </section>
      <section class="panel medicine-list-panel">
        <div class="step">02 / MEDICINE LIBRARY</div><h2 class="panel-title">Available medicines</h2><p class="panel-subtitle"><?= count($medicines) ?> active medicines</p>
        <input class="medicine-search" id="medicine-search" type="search" placeholder="Search medicines...">
        <div class="table-wrap"><table><thead><tr><th>Medicine</th><th>Brand</th><th>Strength</th><th>Form</th></tr></thead><tbody>
          <?php foreach($medicines as $medicine): ?>
            <tr data-search="<?= $escape(strtolower($medicine['medicine_name'].' '.$medicine['brand_name'].' '.$medicine['strength'].' '.$medicine['dosage_form'])) ?>"><td><?= $escape($medicine['medicine_name']) ?></td><td><?= $escape($medicine['brand_name']) ?></td><td><?= $escape($medicine['strength']) ?></td><td><?= $escape($medicine['dosage_form']) ?></td></tr>
          <?php endforeach; ?>
        </tbody></table></div>
      </section>
    </form>
  </main>
</div>
<script src="assets/js/app.js"></script>
<script src="assets/js/add-medicine.js"></script>
</body>
</html>
