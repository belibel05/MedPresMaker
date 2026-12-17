<?php $escape = static fn ($value): string => htmlspecialchars((string)$value, ENT_QUOTES, 'UTF-8'); ?>
<!doctype html>
<html lang="en">
<head><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1"><title>Homepage | Prescript</title><link rel="stylesheet" href="assets/css/app.css"><link rel="stylesheet" href="assets/css/simple-pages.css"></head>
<body><div class="app-shell">
<?php require __DIR__.'/includes/navbar.php'; ?>
<main class="app-main">
  <header class="topbar"><div class="topbar-mark">‹</div><div>≡ Prescript &nbsp; <span class="topbar-context">Clinical workspace</span></div></header>
  <section class="page-head"><div><h1>Homepage</h1><p>Prescription workspace overview.</p></div></section>
  <div class="quick-links"><a class="panel quick-link" href="index.php"><strong>New prescription</strong><span>Open the prescription maker</span></a><a class="panel quick-link" href="add_medicine.php"><strong>Add medicine</strong><span>Manage the medicine library</span></a><a class="panel quick-link" href="prescription_history.php"><strong>Prescription history</strong><span>Review saved prescriptions</span></a></div>
</main></div><script src="assets/js/app.js"></script></body></html>
