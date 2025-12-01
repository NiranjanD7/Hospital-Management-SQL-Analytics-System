-- Hospital Management System - Tables (Schema)
-- File: hms_tables.sql

CREATE DATABASE IF NOT EXISTS hospitalmanagment;
USE hospitalmanagment;

-- 1. Patients
CREATE TABLE IF NOT EXISTS patients (
  patient_id INT AUTO_INCREMENT PRIMARY KEY,
  full_name VARCHAR(100) NOT NULL,
  gender VARCHAR(10),
  age INT,
  phone VARCHAR(15),
  email VARCHAR(100),
  address TEXT,
  blood_group VARCHAR(10),
  created_at DATETIME DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

-- 2. Doctors
CREATE TABLE IF NOT EXISTS doctors (
  doctor_id INT AUTO_INCREMENT PRIMARY KEY,
  full_name VARCHAR(100) NOT NULL,
  specialization VARCHAR(100),
  experience_years INT,
  phone VARCHAR(15),
  email VARCHAR(100),
  room_no VARCHAR(10),
  created_at DATETIME DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

-- 3. Departments
CREATE TABLE IF NOT EXISTS departments (
  department_id INT AUTO_INCREMENT PRIMARY KEY,
  department_name VARCHAR(100) NOT NULL,
  head_doctor_id INT,
  created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT fk_departments_head_doctor
    FOREIGN KEY (head_doctor_id)
    REFERENCES doctors(doctor_id)
) ENGINE=InnoDB;

-- 4. Wards
CREATE TABLE IF NOT EXISTS wards (
  ward_id INT AUTO_INCREMENT PRIMARY KEY,
  ward_name VARCHAR(100) NOT NULL,
  capacity INT
) ENGINE=InnoDB;

-- 5. Appointments
CREATE TABLE IF NOT EXISTS appointments (
  appointment_id INT AUTO_INCREMENT PRIMARY KEY,
  patient_id INT NOT NULL,
  doctor_id INT NOT NULL,
  appointment_date DATETIME NOT NULL,
  status VARCHAR(20), -- Scheduled, Completed, Cancelled
  created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT fk_appointments_patient
    FOREIGN KEY (patient_id)
    REFERENCES patients(patient_id),
  CONSTRAINT fk_appointments_doctor
    FOREIGN KEY (doctor_id)
    REFERENCES doctors(doctor_id)
) ENGINE=InnoDB;

-- 6. Treatments
CREATE TABLE IF NOT EXISTS treatments (
  treatment_id INT AUTO_INCREMENT PRIMARY KEY,
  appointment_id INT NOT NULL,
  diagnosis TEXT,
  treatment_notes TEXT,
  prescribed_medicines TEXT,
  next_visit_date DATE,
  created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT fk_treatments_appointment
    FOREIGN KEY (appointment_id)
    REFERENCES appointments(appointment_id)
) ENGINE=InnoDB;

-- 7. Prescriptions
CREATE TABLE IF NOT EXISTS prescriptions (
  prescription_id INT AUTO_INCREMENT PRIMARY KEY,
  treatment_id INT NOT NULL,
  medicine_name VARCHAR(100) NOT NULL,
  dosage VARCHAR(50),
  duration VARCHAR(50),
  CONSTRAINT fk_prescriptions_treatment
    FOREIGN KEY (treatment_id)
    REFERENCES treatments(treatment_id)
) ENGINE=InnoDB;

-- 8. Billing
CREATE TABLE IF NOT EXISTS billing (
  bill_id INT AUTO_INCREMENT PRIMARY KEY,
  appointment_id INT NOT NULL,
  treatment_id INT,
  doctor_fee DECIMAL(10,2) DEFAULT 0.00,
  treatment_fee DECIMAL(10,2) DEFAULT 0.00,
  medicine_fee DECIMAL(10,2) DEFAULT 0.00,
  room_charges DECIMAL(10,2) DEFAULT 0.00,
  total_amount DECIMAL(10,2) DEFAULT 0.00,
  payment_status VARCHAR(20), -- Paid, Unpaid, Pending
  created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT fk_billing_appointment
    FOREIGN KEY (appointment_id)
    REFERENCES appointments(appointment_id),
  CONSTRAINT fk_billing_treatment
    FOREIGN KEY (treatment_id)
    REFERENCES treatments(treatment_id)
) ENGINE=InnoDB;

-- 9. Doctor Schedule
CREATE TABLE IF NOT EXISTS doctor_schedule (
  schedule_id INT AUTO_INCREMENT PRIMARY KEY,
  doctor_id INT NOT NULL,
  available_day VARCHAR(20) NOT NULL,
  start_time TIME,
  end_time TIME,
  CONSTRAINT fk_doctor_schedule_doctor
    FOREIGN KEY (doctor_id)
    REFERENCES doctors(doctor_id)
) ENGINE=InnoDB;

-- 10. Ward Allocation
CREATE TABLE IF NOT EXISTS ward_allocation (
  allocation_id INT AUTO_INCREMENT PRIMARY KEY,
  patient_id INT NOT NULL,
  ward_id INT NOT NULL,
  admit_date DATE NOT NULL,
  discharge_date DATE,
  CONSTRAINT fk_ward_allocation_patient
    FOREIGN KEY (patient_id)
    REFERENCES patients(patient_id),
  CONSTRAINT fk_ward_allocation_ward
    FOREIGN KEY (ward_id)
    REFERENCES wards(ward_id)
) ENGINE=InnoDB;
