-- One-time upgrade for databases created from the original med_pres_maker.sql.
-- Back up the database before running this migration.
USE med_pres_maker;

ALTER TABLE doctors
  ADD COLUMN general_instructions TEXT NULL,
  ADD COLUMN prescription_header TEXT NULL;

ALTER TABLE prescriptions
  ADD COLUMN reference_number VARCHAR(50) NULL,
  ADD COLUMN doctor_snapshot JSON NULL,
  ADD COLUMN patient_snapshot JSON NULL,
  ADD UNIQUE KEY uq_prescriptions_reference_number (reference_number);

ALTER TABLE prescription_items
  MODIFY COLUMN medicine_id INT UNSIGNED NULL,
  ADD COLUMN medicine_name_snapshot VARCHAR(150) NULL,
  ADD COLUMN brand_name_snapshot VARCHAR(150) NULL,
  ADD COLUMN strength_snapshot VARCHAR(80) NULL,
  ADD COLUMN dosage_form_snapshot VARCHAR(80) NULL,
  ADD COLUMN display_order SMALLINT UNSIGNED NOT NULL DEFAULT 1,
  ADD KEY idx_prescription_items_prescription_order (prescription_id, display_order);

UPDATE prescription_items AS pi
JOIN medicines AS m ON m.medicine_id = pi.medicine_id
SET pi.medicine_name_snapshot = m.medicine_name,
    pi.brand_name_snapshot = m.brand_name,
    pi.strength_snapshot = m.strength,
    pi.dosage_form_snapshot = m.dosage_form;

ALTER TABLE prescription_items
  MODIFY COLUMN medicine_name_snapshot VARCHAR(150) NOT NULL;

CREATE TABLE IF NOT EXISTS doctor_clinics (
  clinic_id INT UNSIGNED NOT NULL AUTO_INCREMENT,
  doctor_id INT UNSIGNED NOT NULL,
  clinic_name VARCHAR(150) NOT NULL,
  clinic_address TEXT NULL,
  telephone_number VARCHAR(50) NULL,
  mobile_number VARCHAR(50) NULL,
  is_primary BOOLEAN NOT NULL DEFAULT FALSE,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (clinic_id),
  KEY idx_doctor_clinics_doctor (doctor_id),
  CONSTRAINT fk_doctor_clinics_doctor
    FOREIGN KEY (doctor_id) REFERENCES doctors (doctor_id)
    ON UPDATE CASCADE ON DELETE CASCADE
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS doctor_clinic_schedules (
  schedule_id INT UNSIGNED NOT NULL AUTO_INCREMENT,
  clinic_id INT UNSIGNED NOT NULL,
  day_of_week TINYINT UNSIGNED NOT NULL,
  start_time TIME NULL,
  end_time TIME NULL,
  schedule_notes VARCHAR(255) NULL,
  PRIMARY KEY (schedule_id),
  UNIQUE KEY uq_clinic_schedule_day (clinic_id, day_of_week),
  CONSTRAINT fk_doctor_clinic_schedules_clinic
    FOREIGN KEY (clinic_id) REFERENCES doctor_clinics (clinic_id)
    ON UPDATE CASCADE ON DELETE CASCADE
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS prescription_templates (
  template_id INT UNSIGNED NOT NULL AUTO_INCREMENT,
  doctor_id INT UNSIGNED NOT NULL,
  template_name VARCHAR(150) NOT NULL,
  template_instructions TEXT NULL,
  is_shared BOOLEAN NOT NULL DEFAULT FALSE,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (template_id),
  KEY idx_prescription_templates_doctor (doctor_id),
  KEY idx_prescription_templates_shared (is_shared, template_name),
  CONSTRAINT fk_prescription_templates_doctor
    FOREIGN KEY (doctor_id) REFERENCES doctors (doctor_id)
    ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS prescription_template_items (
  template_item_id INT UNSIGNED NOT NULL AUTO_INCREMENT,
  template_id INT UNSIGNED NOT NULL,
  medicine_id INT UNSIGNED NULL,
  medicine_name_snapshot VARCHAR(150) NOT NULL,
  brand_name_snapshot VARCHAR(150) NULL,
  strength_snapshot VARCHAR(80) NULL,
  dosage_form_snapshot VARCHAR(80) NULL,
  quantity INT UNSIGNED NOT NULL,
  breakfast_dose VARCHAR(50) NULL,
  lunch_dose VARCHAR(50) NULL,
  dinner_dose VARCHAR(50) NULL,
  item_instructions TEXT NULL,
  display_order SMALLINT UNSIGNED NOT NULL DEFAULT 1,
  PRIMARY KEY (template_item_id),
  KEY idx_template_items_template_order (template_id, display_order),
  KEY idx_template_items_medicine (medicine_id),
  CONSTRAINT fk_template_items_template
    FOREIGN KEY (template_id) REFERENCES prescription_templates (template_id)
    ON UPDATE CASCADE ON DELETE CASCADE,
  CONSTRAINT fk_template_items_medicine
    FOREIGN KEY (medicine_id) REFERENCES medicines (medicine_id)
    ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS prescription_documents (
  document_id INT UNSIGNED NOT NULL AUTO_INCREMENT,
  prescription_id INT UNSIGNED NOT NULL,
  version_number SMALLINT UNSIGNED NOT NULL DEFAULT 1,
  storage_path VARCHAR(500) NOT NULL,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (document_id),
  UNIQUE KEY uq_prescription_document_version (prescription_id, version_number),
  CONSTRAINT fk_prescription_documents_prescription
    FOREIGN KEY (prescription_id) REFERENCES prescriptions (prescription_id)
    ON UPDATE CASCADE ON DELETE CASCADE
) ENGINE=InnoDB;
