<?php
declare(strict_types=1);

session_start();

/** @var PDO $pdo */
$pdo = require __DIR__ . '/dbconnection.php';

if (empty($_SESSION['csrf_token'])) {
    $_SESSION['csrf_token'] = bin2hex(random_bytes(32));
}

$escape = static fn ($value): string => htmlspecialchars((string) $value, ENT_QUOTES, 'UTF-8');
$notice = '';
$errors = [];
$form = [
    'doctor_id' => '',
    'patient_name' => '',
    'age' => '',
    'sex' => '',
    'address' => '',
    'prescription_date' => '' . date('Y-m-d'),
    'next_checkup_date' => '',
    'next_checkup_time' => '',
    'items' => [],
];

$doctorRows = $pdo->query(
    'SELECT d.doctor_id, d.doctor_name, d.extensions, d.specialty,
            d.license_number, d.ptr_number, d.general_instructions,
            c.clinic_name, c.clinic_address, c.telephone_number, c.mobile_number
     FROM doctors d
     LEFT JOIN doctor_clinics c ON c.doctor_id = d.doctor_id AND c.is_primary = 1
     ORDER BY d.doctor_name'
)->fetchAll();

if (!$form['doctor_id'] && $doctorRows) {
    foreach ($doctorRows as $doctor) {
        if ($doctor['license_number'] === '53608') {
            $form['doctor_id'] = (string) $doctor['doctor_id'];
            break;
        }
    }
    if ($form['doctor_id'] === '') {
        $form['doctor_id'] = (string) $doctorRows[0]['doctor_id'];
    }
}

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $form = array_replace_recursive($form, $_POST);
    $form = array_map(static fn ($value) => is_string($value) ? trim($value) : $value, $form);

    if (!hash_equals($_SESSION['csrf_token'], $_POST['csrf_token'] ?? '')) {
        http_response_code(400);
        exit('Invalid form token.');
    }

    $doctorId = filter_var($form['doctor_id'], FILTER_VALIDATE_INT);
    $age = filter_var($form['age'], FILTER_VALIDATE_INT);
    if ($doctorId === false || $doctorId < 1) $errors[] = 'Select a doctor.';
    if ($form['patient_name'] === '') $errors[] = 'Patient name is required.';
    if ($age === false || $age < 0 || $age > 120) $errors[] = 'Enter a valid age.';

    if (!$errors) {
        try {
            $pdo->beginTransaction();
            $patientStatement = $pdo->prepare('SELECT patient_id FROM patients WHERE patient_name = ? AND sex = ? ORDER BY patient_id DESC LIMIT 1');
            $patientStatement->execute([$form['patient_name'], $form['sex']]);
            $patientId = $patientStatement->fetchColumn();
            $dateOfBirth = sprintf('%04d-01-01', (int) date('Y') - $age);

            if ($patientId) {
                $update = $pdo->prepare('UPDATE patients SET date_of_birth = ?, sex = ?, address = ? WHERE patient_id = ?');
                $update->execute([$dateOfBirth, $form['sex'] ?: null, $form['address'] ?: null, $patientId]);
            } else {
                $insert = $pdo->prepare('INSERT INTO patients (patient_name, date_of_birth, sex, address) VALUES (?, ?, ?, ?)');
                $insert->execute([$form['patient_name'], $dateOfBirth, $form['sex'] ?: null, $form['address'] ?: null]);
                $patientId = (int) $pdo->lastInsertId();
            }

            $doctorStatement = $pdo->prepare('SELECT d.*, c.clinic_name, c.clinic_address, c.telephone_number, c.mobile_number FROM doctors d LEFT JOIN doctor_clinics c ON c.doctor_id = d.doctor_id AND c.is_primary = 1 WHERE d.doctor_id = ? LIMIT 1');
            $doctorStatement->execute([$doctorId]);
            $doctor = $doctorStatement->fetch();

            $prescription = $pdo->prepare('INSERT INTO prescriptions (doctor_id, patient_id, prescription_date, next_checkup_date, next_checkup_time, prescription_instructions, doctor_snapshot, patient_snapshot) VALUES (?, ?, ?, ?, ?, ?, ?, ?)');
            $prescription->execute([
                $doctorId, $patientId, $form['prescription_date'], $form['next_checkup_date'] ?: null,
                $form['next_checkup_time'] ?: null, $doctor['general_instructions'] ?: null,
                json_encode($doctor, JSON_UNESCAPED_UNICODE),
                json_encode(['patient_name'=>$form['patient_name'], 'age'=>$age, 'sex'=>$form['sex'], 'address'=>$form['address']], JSON_UNESCAPED_UNICODE),
            ]);
            $prescriptionId = (int) $pdo->lastInsertId();

            $itemStatement = $pdo->prepare('INSERT INTO prescription_items (prescription_id, medicine_name_snapshot, brand_name_snapshot, quantity, breakfast_dose, lunch_dose, dinner_dose, display_order) VALUES (?, ?, ?, ?, ?, ?, ?, ?)');
            foreach (array_values($form['items']) as $index => $item) {
                $quantity = filter_var($item['quantity'], FILTER_VALIDATE_INT);
                if ($item['medicine_name'] === '' || $quantity === false || $quantity < 0) continue;
                $itemStatement->execute([$prescriptionId, $item['medicine_name'], $item['brand_name'] ?: null, $quantity, $item['breakfast'] ?: '0', $item['lunch'] ?: '0', $item['dinner'] ?: '0', $index + 1]);
            }
            $pdo->commit();
            $notice = 'Prescription saved.';
        } catch (Throwable $exception) {
            if ($pdo->inTransaction()) $pdo->rollBack();
            $errors[] = 'Could not save the prescription: ' . $exception->getMessage();
        }
    }
}

$selectedDoctor = null;
foreach ($doctorRows as $doctor) {
    if ((string) $doctor['doctor_id'] === (string) $form['doctor_id']) {
        $selectedDoctor = $doctor;
        break;
    }
}
if (!$selectedDoctor && $doctorRows) $selectedDoctor = $doctorRows[0];

$formattedDate = $form['prescription_date'] ? date('F j, Y', strtotime($form['prescription_date'])) : '';
$nextDate = $form['next_checkup_date'] ? date('F j', strtotime($form['next_checkup_date'])) : '';
$nextTime = $form['next_checkup_time'] ? date('g:i A', strtotime($form['next_checkup_time'])) : '';
?>
<!doctype html>
<html lang="en">
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>Prescription Maker | Prescript</title>
  <link rel="stylesheet" href="assets/css/app.css">
</head>
<body>
<div class="app-shell">
  <?php require __DIR__ . '/includes/navbar.php'; ?>
  <main class="app-main">
    <header class="topbar"><div class="topbar-mark">‹</div><div>≡ Prescript &nbsp; <span class="topbar-context">Clinical workspace</span></div></header>
    <section class="page-head">
      <div><h1>New prescription</h1><p>Add medicines, set meal-time doses, and check the PDF before export.</p></div>
      <div class="page-actions"><select class="button" aria-label="Template"><option>Cardiology template</option></select> <button class="button button-primary" type="button" onclick="window.print()">⇩ Export PDF</button></div>
    </section>
    <?php if ($notice): ?><div class="notice"><?= $escape($notice) ?></div><?php endif; ?>
    <?php if ($errors): ?><div class="errors"><?php foreach ($errors as $error): ?><div><?= $escape($error) ?></div><?php endforeach; ?></div><?php endif; ?>

    <form class="builder-grid" method="post">
      <input type="hidden" name="csrf_token" value="<?= $escape($_SESSION['csrf_token']) ?>">
      <input type="hidden" name="doctor_id" value="<?= $escape($form['doctor_id']) ?>">

      <section class="panel library-panel">
        <div class="step">01 / FIND</div><h2 class="panel-title">Medicine library</h2><p class="panel-subtitle">Search by generic or brand name.</p>
        <input class="medicine-search" type="search" placeholder="Search medicines...">
        <div class="library-tabs"><button class="library-tab active" type="button">All medicines</button><button class="library-tab" type="button">Favorites</button></div>
        <div class="medicine-library">
          <div class="medicine-library-item" data-favorite="true" data-brand="Valugan" data-medicine="TELMISARTAN 80 MG / AMLODIPINE 10 MG"><div><strong>Valugan</strong><small>Telmisartan / Amlodipine</small></div><button class="add-medicine" type="button" aria-label="Add Valugan">+</button></div>
          <div class="medicine-library-item" data-favorite="true" data-brand="Dilabloc" data-medicine="CARVEDILOL 25 MG"><div><strong>Dilabloc</strong><small>Carvedilol</small></div><button class="add-medicine" type="button" aria-label="Add Dilabloc">+</button></div>
          <div class="medicine-library-item" data-favorite="true" data-brand="Tonvasca" data-medicine="PITAVASTATIN 2 MG / EZETIMIBE 10 MG"><div><strong>Tonvasca</strong><small>Pitavastatin / Ezetimibe</small></div><button class="add-medicine" type="button" aria-label="Add Tonvasca">+</button></div>
          <div class="medicine-library-item" data-favorite="false" data-brand="Losartan" data-medicine="LOSARTAN"><div><strong>Losartan</strong><small>Generic</small></div><button class="add-medicine" type="button" aria-label="Add Losartan">+</button></div>
          <div class="medicine-library-item" data-favorite="false" data-brand="Metformin" data-medicine="METFORMIN"><div><strong>Metformin</strong><small>Generic</small></div><button class="add-medicine" type="button" aria-label="Add Metformin">+</button></div>
          <div class="medicine-library-item" data-favorite="false" data-brand="Atorvastatin" data-medicine="ATORVASTATIN"><div><strong>Atorvastatin</strong><small>Generic</small></div><button class="add-medicine" type="button" aria-label="Add Atorvastatin">+</button></div>
        </div>
        <div class="library-tip">ⓘ Click + or drag the medicine into the prescription.</div>
      </section>

      <section class="panel editor-panel">
        <div class="step">02 / PRESCRIBE</div><h2 class="panel-title">Prescription editor</h2>
        <div class="details-card">
          <div class="field"><label>Patient</label><input name="patient_name" value="<?= $escape($form['patient_name']) ?>"></div>
          <div class="field"><label>Age</label><input name="age" type="number" value="<?= $escape($form['age']) ?>"></div>
          <div class="field"><label>Sex</label><select name="sex"><option <?= $form['sex']==='M'?'selected':'' ?>>M</option><option <?= $form['sex']==='F'?'selected':'' ?>>F</option></select></div>
          <div class="field"><label>Date</label><input name="prescription_date" type="date" value="<?= $escape($form['prescription_date']) ?>"></div>
          <div class="field field-address"><label>Address</label><input name="address" value="<?= $escape($form['address']) ?>" placeholder="Enter address"></div>
        </div>
        <div class="prescribed-heading"><div><div class="step">PRESCRIBED MEDICINES</div><h3>Prescribed medicines</h3></div><span class="medicine-count"><?= count($form['items']) ?> medicines</span></div>
        <p class="panel-subtitle">Enter the number of units to take at each meal (e.g. ½).</p>
        <div class="prescribed-items">
          <?php foreach ($form['items'] as $index => $item): ?>
            <div class="prescribed-item">
              <div class="prescribed-name"><strong><?= $escape($item['brand_name']) ?> · <?= $escape($item['medicine_name']) ?></strong><span>Strength (mg or g)</span><input type="hidden" name="items[<?= $index ?>][medicine_name]" value="<?= $escape($item['medicine_name']) ?>"><input type="hidden" name="items[<?= $index ?>][brand_name]" value="<?= $escape($item['brand_name']) ?>"></div>
              <div class="dose-field"><label>Breakfast</label><input name="items[<?= $index ?>][breakfast]" value="<?= $escape($item['breakfast']) ?>"></div>
              <div class="dose-field"><label>Lunch</label><input name="items[<?= $index ?>][lunch]" value="<?= $escape($item['lunch']) ?>"></div>
              <div class="dose-field"><label>Dinner</label><input name="items[<?= $index ?>][dinner]" value="<?= $escape($item['dinner']) ?>"></div>
              <div class="dose-field"><label>Quantity</label><input name="items[<?= $index ?>][quantity]" type="number" min="0" value="<?= $escape($item['quantity']) ?>"></div>
              <button type="button" class="remove-item" aria-label="Remove medicine">×</button>
            </div>
          <?php endforeach; ?>
        </div>
        <div class="drop-zone">＋ &nbsp;Drag a medicine here or click + in the library</div>
        <div class="instructions-row">
          <div class="field"><label>Patient instructions</label><input value="We require all patients to monitor home BP 2x a day and list them down." readonly></div>
          <div class="field"><label>Next check-up</label><input name="next_checkup_date" type="date" value="<?= $escape($form['next_checkup_date']) ?>"></div>
        </div>
        <input type="hidden" name="next_checkup_time" value="<?= $escape($form['next_checkup_time']) ?>">
        <div class="editor-actions"><button class="button button-primary" type="submit">Save prescription</button></div>
      </section>

      <aside class="panel preview-panel">
        <div class="step">03 / REVIEW</div><h2 class="panel-title">PDF preview</h2>
        <div class="pdf-preview-wrap"><div class="pdf-page-scale"><div class="pdf-page">
          <div class="pdf-header">
            <img class="pdf-logo" src="LOGO/MSMFHI.svg" alt="Marilao Saint Michael Family Hospital logo">
            <div class="pdf-header-center">
              <div class="pdf-doctor"><?= $escape(strtoupper($selectedDoctor['doctor_name'] ?? 'GILBERT C. VILELA')) ?>, <?= $escape(strtoupper($selectedDoctor['extensions'] ?? 'M.D.,FPCP,FPCC')) ?></div>
              <div class="pdf-specialty"><?= $escape(strtoupper($selectedDoctor['specialty'] ?? 'INTERNAL MEDICINE – CARDIOLOGY')) ?></div>
              <div class="pdf-clinics"><div>PHILIPPINE HEART CENTER<br>Suite 437 MAB East Ave., Q.C.<br>Telefax 928-0918<br>Mon.-Wed.-Fri. : 10:00am-2:00pm</div><div class="pdf-clinic-right">MARILAO SAINT MICHAEL FAMILY HOSPITAL, INC.<br>C. Santiago Street, Poblacion 2, Marilao, Bulacan<br>Tel. No. (044)7699012 / 09983328283<br>T-Th : 2:00pm – 7:00pm</div></div>
            </div>
            <img class="pdf-logo" src="LOGO/PHILIPPINEHEARTCENTER.svg" alt="Philippine Heart Center logo">
          </div>
          <div class="pdf-patient"><div>Patient: <span><?= $escape($form['patient_name']) ?></span></div><div>Age: <span><?= $escape($form['age']) ?></span></div><div>Sex: <span><?= $escape($form['sex']) ?></span></div><div>Address: <span><?= $escape($form['address']) ?></span></div><div>Date: <span><?= $escape(strtoupper($formattedDate)) ?></span></div></div>
          <table class="pdf-table"><thead><tr><th>MEDICINE</th><th>QTY</th><th>BREAKFAST<br>(AGAHAN)</th><th>LUNCH<br>(TANGHALIAN)</th><th>DINNER<br>(HAPUNAN)</th></tr></thead><tbody>
            <?php foreach ($form['items'] as $item): ?><tr><td><div class="pdf-medicine"><?= $escape($item['medicine_name']) ?></div><div class="pdf-brand">(<?= $escape($item['brand_name']) ?>)</div></td><td>#<?= $escape($item['quantity']) ?></td><td><?= $escape($item['breakfast']) ?></td><td><?= $escape($item['lunch']) ?></td><td><?= $escape($item['dinner']) ?></td></tr><?php endforeach; ?>
            <?php for ($i=count($form['items']); $i<5; $i++): ?><tr><td>&nbsp;</td><td></td><td></td><td></td><td></td></tr><?php endfor; ?>
          </tbody></table>
          <div class="pdf-signature"><strong><?= $escape(strtoupper($selectedDoctor['doctor_name'] ?? 'GILBERT C. VILELA')) ?>, <?= $escape(strtoupper($selectedDoctor['extensions'] ?? 'M.D.,FPCP,FPCC')) ?></strong><p>Licence No. <u><?= $escape($selectedDoctor['license_number'] ?? '53608') ?></u></p><p>PTR No: <u><?= $escape($selectedDoctor['ptr_number'] ?? '1227863') ?></u></p></div>
          <div class="pdf-instructions">WE REQUIRE ALL PATIENTS TO MONITOR HOME BP 2X A DAY<br>AND LIST THEM DOWN.</div>
          <div class="pdf-checkup"><div>Next Check-up:</div><div class="pdf-checkup-box"><?= $escape(strtoupper($nextDate)) ?>&nbsp;&nbsp; <?= $escape(strtoupper($nextTime)) ?></div></div>
        </div></div></div>
        <div class="template-card"><strong>Cardiology template</strong><small>Sample PDF · 1 of 1</small></div>
        <div class="preview-actions"><button class="button button-secondary" type="button" onclick="window.print()">Fit page</button></div>
      </aside>
    </form>
    <footer class="statusbar"><span style="color:#075e5b">✓ Draft saved · <?= count($form['items']) ?> medicines</span><span>ⓘ Verify patient details, doses, and quantities before exporting.</span></footer>
  </main>
</div>
<script src="assets/js/app.js"></script>
<script src="assets/js/prescription-builder.js"></script>
</body>
</html>
