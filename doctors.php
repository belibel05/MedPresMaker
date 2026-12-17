<?php
declare(strict_types=1);

session_start();

/** @var PDO $pdo */
$pdo = require __DIR__ . '/dbconnection.php';

if (empty($_SESSION['csrf_token'])) {
    $_SESSION['csrf_token'] = bin2hex(random_bytes(32));
}

$errors = [];
$notice = '';
$form = [
    'doctor_id' => '',
    'doctor_name' => '',
    'extensions' => '',
    'specialty' => '',
    'license_number' => '',
    'ptr_number' => '',
    'general_instructions' => '',
    'prescription_header' => '',
    'clinic_name' => '',
    'clinic_address' => '',
    'telephone_number' => '',
    'mobile_number' => '',
];

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $form = array_merge($form, $_POST);
    $form = array_map(
        static fn ($value): string => is_string($value) ? trim($value) : '',
        $form
    );

    if (!hash_equals($_SESSION['csrf_token'], $form['csrf_token'] ?? '')) {
        http_response_code(400);
        exit('Invalid form token. Reload the page and try again.');
    }

    $action = $form['action'] ?? '';

    if ($action === 'delete') {
        $doctorId = filter_var($form['doctor_id'], FILTER_VALIDATE_INT);
        if ($doctorId === false || $doctorId < 1) {
            $errors[] = 'Select a valid doctor to delete.';
        } else {
            try {
                $statement = $pdo->prepare('DELETE FROM doctors WHERE doctor_id = ?');
                $statement->execute([$doctorId]);
                $notice = 'Doctor deleted.';
            } catch (PDOException $exception) {
                if ($exception->getCode() === '23000') {
                    $errors[] = 'This doctor is linked to existing records and cannot be deleted.';
                } else {
                    throw $exception;
                }
            }
        }
    } elseif ($action === 'save') {
        if ($form['doctor_name'] === '') {
            $errors[] = 'Doctor name is required.';
        }

        if (!$errors) {
            try {
                $pdo->beginTransaction();
                if ($form['doctor_id'] !== '') {
                    $doctorId = filter_var($form['doctor_id'], FILTER_VALIDATE_INT);
                    if ($doctorId === false || $doctorId < 1) {
                        throw new InvalidArgumentException('Invalid doctor selected.');
                    }
                    $statement = $pdo->prepare(
                        'UPDATE doctors
                         SET doctor_name = ?, extensions = ?, specialty = ?,
                             license_number = ?, ptr_number = ?,
                             general_instructions = ?, prescription_header = ?
                         WHERE doctor_id = ?'
                    );
                    $statement->execute([
                        $form['doctor_name'],
                        $form['extensions'] ?: null,
                        $form['specialty'] ?: null,
                        $form['license_number'] ?: null,
                        $form['ptr_number'] ?: null,
                        $form['general_instructions'] ?: null,
                        $form['prescription_header'] ?: null,
                        $doctorId,
                    ]);
                    if ($statement->rowCount() === 0) {
                        $exists = $pdo->prepare('SELECT 1 FROM doctors WHERE doctor_id = ?');
                        $exists->execute([$doctorId]);
                        if (!$exists->fetchColumn()) {
                            throw new InvalidArgumentException('Doctor record not found.');
                        }
                    }
                } else {
                    $statement = $pdo->prepare(
                        'INSERT INTO doctors
                         (doctor_name, extensions, specialty, license_number, ptr_number,
                          general_instructions, prescription_header)
                         VALUES (?, ?, ?, ?, ?, ?, ?)'
                    );
                    $statement->execute([
                        $form['doctor_name'],
                        $form['extensions'] ?: null,
                        $form['specialty'] ?: null,
                        $form['license_number'] ?: null,
                        $form['ptr_number'] ?: null,
                        $form['general_instructions'] ?: null,
                        $form['prescription_header'] ?: null,
                    ]);
                    $doctorId = (int) $pdo->lastInsertId();
                }

                if ($form['clinic_name'] !== '') {
                    $clinicQuery = $pdo->prepare(
                        'SELECT clinic_id FROM doctor_clinics
                         WHERE doctor_id = ? AND is_primary = 1
                         ORDER BY clinic_id LIMIT 1'
                    );
                    $clinicQuery->execute([$doctorId]);
                    $clinicId = $clinicQuery->fetchColumn();

                    if ($clinicId) {
                        $clinicSave = $pdo->prepare(
                            'UPDATE doctor_clinics
                             SET clinic_name = ?, clinic_address = ?,
                                 telephone_number = ?, mobile_number = ?
                             WHERE clinic_id = ? AND doctor_id = ?'
                        );
                        $clinicSave->execute([
                            $form['clinic_name'],
                            $form['clinic_address'] ?: null,
                            $form['telephone_number'] ?: null,
                            $form['mobile_number'] ?: null,
                            $clinicId,
                            $doctorId,
                        ]);
                    } else {
                        $clinicSave = $pdo->prepare(
                            'INSERT INTO doctor_clinics
                             (doctor_id, clinic_name, clinic_address, telephone_number,
                              mobile_number, is_primary)
                             VALUES (?, ?, ?, ?, ?, 1)'
                        );
                        $clinicSave->execute([
                            $doctorId,
                            $form['clinic_name'],
                            $form['clinic_address'] ?: null,
                            $form['telephone_number'] ?: null,
                            $form['mobile_number'] ?: null,
                        ]);
                    }
                }

                $pdo->commit();
                header('Location: doctors.php?saved=1');
                exit;
            } catch (InvalidArgumentException $exception) {
                if ($pdo->inTransaction()) {
                    $pdo->rollBack();
                }
                $errors[] = $exception->getMessage();
            } catch (PDOException $exception) {
                if ($pdo->inTransaction()) {
                    $pdo->rollBack();
                }
                if ($exception->getCode() === '23000') {
                    $errors[] = 'That license number is already assigned to another doctor.';
                } else {
                    throw $exception;
                }
            }
        }
    } else {
        $errors[] = 'Unsupported form action.';
    }
}

if (isset($_GET['saved'])) {
    $notice = 'Doctor details saved.';
}

if (isset($_GET['edit'])) {
    $doctorId = filter_var($_GET['edit'], FILTER_VALIDATE_INT);
    if ($doctorId !== false && $doctorId > 0) {
        $editQuery = $pdo->prepare(
            'SELECT d.*, c.clinic_name, c.clinic_address, c.telephone_number, c.mobile_number
             FROM doctors d
             LEFT JOIN doctor_clinics c
               ON c.doctor_id = d.doctor_id AND c.is_primary = 1
             WHERE d.doctor_id = ?
             ORDER BY c.clinic_id
             LIMIT 1'
        );
        $editQuery->execute([$doctorId]);
        $record = $editQuery->fetch();
        if ($record) {
            $form = array_merge($form, $record);
        }
    }
}

$doctors = $pdo->query(
    'SELECT d.doctor_id, d.doctor_name, d.extensions, d.specialty,
            d.license_number, c.clinic_name, c.telephone_number
     FROM doctors d
     LEFT JOIN doctor_clinics c
       ON c.doctor_id = d.doctor_id AND c.is_primary = 1
     ORDER BY d.doctor_name'
)->fetchAll();

$escape = static fn ($value): string => htmlspecialchars((string) $value, ENT_QUOTES, 'UTF-8');
?>
<!doctype html>
<html lang="en">
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>Doctor Management | Prescription Maker</title>
  <link rel="stylesheet" href="assets/css/app.css">
  <link rel="stylesheet" href="assets/css/doctors.css">
</head>
<body>
<div class="app-shell">
<?php require __DIR__ . '/includes/navbar.php'; ?>
<main class="app-main doctor-main">
  <header class="topbar"><div class="topbar-mark">‹</div><div>≡ Prescript &nbsp; <span class="topbar-context">Clinical workspace</span></div></header>
  <h1>Doctor Management</h1>
  <?php if ($notice !== ''): ?><div class="notice"><?= $escape($notice) ?></div><?php endif; ?>
  <?php if ($errors): ?>
    <div class="errors"><ul><?php foreach ($errors as $error): ?><li><?= $escape($error) ?></li><?php endforeach; ?></ul></div>
  <?php endif; ?>
  <div class="layout">
    <section>
      <h2><?= $form['doctor_id'] ? 'Edit doctor' : 'Add doctor' ?></h2>
      <form method="post">
        <input type="hidden" name="csrf_token" value="<?= $escape($_SESSION['csrf_token']) ?>">
        <input type="hidden" name="action" value="save">
        <input type="hidden" name="doctor_id" value="<?= $escape($form['doctor_id']) ?>">
        <label for="doctor_name">Full name *</label>
        <input id="doctor_name" name="doctor_name" maxlength="150" required value="<?= $escape($form['doctor_name']) ?>">
        <label for="extensions">Professional credentials</label>
        <input id="extensions" name="extensions" maxlength="100" placeholder="M.D., FPCP" value="<?= $escape($form['extensions']) ?>">
        <label for="specialty">Specialty</label>
        <input id="specialty" name="specialty" maxlength="100" value="<?= $escape($form['specialty']) ?>">
        <label for="license_number">License number</label>
        <input id="license_number" name="license_number" maxlength="50" value="<?= $escape($form['license_number']) ?>">
        <label for="ptr_number">PTR number</label>
        <input id="ptr_number" name="ptr_number" maxlength="50" value="<?= $escape($form['ptr_number']) ?>">
        <h2 style="margin-top:1.2rem">Primary clinic</h2>
        <label for="clinic_name">Clinic / hospital name</label>
        <input id="clinic_name" name="clinic_name" maxlength="150" value="<?= $escape($form['clinic_name']) ?>">
        <label for="clinic_address">Clinic address</label>
        <textarea id="clinic_address" name="clinic_address"><?= $escape($form['clinic_address']) ?></textarea>
        <label for="telephone_number">Telephone</label>
        <input id="telephone_number" name="telephone_number" maxlength="50" value="<?= $escape($form['telephone_number']) ?>">
        <label for="mobile_number">Mobile</label>
        <input id="mobile_number" name="mobile_number" maxlength="50" value="<?= $escape($form['mobile_number']) ?>">
        <label for="prescription_header">Prescription header</label>
        <textarea id="prescription_header" name="prescription_header"><?= $escape($form['prescription_header']) ?></textarea>
        <label for="general_instructions">General prescription instructions</label>
        <textarea id="general_instructions" name="general_instructions"><?= $escape($form['general_instructions']) ?></textarea>
        <p class="hint">Only the primary clinic can be edited here. The database supports additional clinic locations.</p>
        <div class="actions">
          <button type="submit">Save doctor</button>
          <?php if ($form['doctor_id']): ?><a class="button secondary" href="doctors.php">Cancel</a><?php endif; ?>
        </div>
      </form>
    </section>
    <section>
      <h2>Doctors</h2>
      <?php if (!$doctors): ?>
        <p class="hint">No doctors have been added yet.</p>
      <?php else: ?>
        <div class="table-wrap">
          <table>
            <thead><tr><th>Name</th><th>Specialty</th><th>License</th><th>Clinic / phone</th><th>Actions</th></tr></thead>
            <tbody>
              <?php foreach ($doctors as $doctor): ?>
                <tr>
                  <td><?= $escape($doctor['doctor_name']) ?><br><span class="hint"><?= $escape($doctor['extensions']) ?></span></td>
                  <td><?= $escape($doctor['specialty']) ?></td>
                  <td><?= $escape($doctor['license_number']) ?></td>
                  <td><?= $escape($doctor['clinic_name']) ?><br><span class="hint"><?= $escape($doctor['telephone_number']) ?></span></td>
                  <td><div class="actions">
                    <a class="button" href="?edit=<?= (int) $doctor['doctor_id'] ?>">Edit</a>
                    <form method="post" onsubmit="return confirm('Delete this doctor?');">
                      <input type="hidden" name="csrf_token" value="<?= $escape($_SESSION['csrf_token']) ?>">
                      <input type="hidden" name="action" value="delete">
                      <input type="hidden" name="doctor_id" value="<?= (int) $doctor['doctor_id'] ?>">
                      <button class="danger" type="submit">Delete</button>
                    </form>
                  </div></td>
                </tr>
              <?php endforeach; ?>
            </tbody>
          </table>
        </div>
      <?php endif; ?>
    </section>
  </div>
</main>
</div>
<script src="assets/js/app.js"></script>
</body>
</html>
