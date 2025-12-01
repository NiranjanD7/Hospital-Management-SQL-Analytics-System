-- Hospital Management System - Sample Data (INSERTs)
-- File: hms_inserts.sql

USE hospitalmanagment;

-- 1. Patients
INSERT INTO patients (full_name, gender, age, phone, email, address, blood_group, created_at) VALUES
('Rahul Patil', 'Male', 28, '9876543210', 'rahul.patil@example.com', 'Pune, Maharashtra', 'B+', '2025-11-25 09:00:00'),
('Ananya Desai', 'Female', 32, '9876501234', 'ananya.desai@example.com', 'Mumbai, Maharashtra', 'O+', '2025-11-25 09:10:00'),
('Vikram Singh', 'Male', 45, '9876009876', 'vikram.singh@example.com', 'Nashik, Maharashtra', 'A+', '2025-11-25 09:20:00'),
('Sneha Kulkarni', 'Female', 26, '9876123456', 'sneha.k@example.com', 'Aurangabad, Maharashtra', 'AB+', '2025-11-25 09:30:00'),
('Amit Shah', 'Male', 52, '9876345678', 'amit.shah@example.com', 'Ahmednagar, Maharashtra', 'O-', '2025-11-25 09:40:00'),
('Priya Gupta', 'Female', 36, '9876987654', 'priya.gupta@example.com', 'Karjat, Maharashtra', 'B-', '2025-11-25 09:50:00');

-- 2. Doctors
INSERT INTO doctors (full_name, specialization, experience_years, phone, email, room_no, created_at) VALUES
('Dr. Arjun Mehta', 'Cardiologist', 12, '9811111111', 'arjun.mehta@hospital.com', 'C101', '2025-11-01 10:00:00'),
('Dr. Neha Sharma', 'Neurologist', 10, '9822222222', 'neha.sharma@hospital.com', 'N201', '2025-11-01 10:10:00'),
('Dr. Rakesh Verma', 'Orthopedic', 15, '9833333333', 'rakesh.verma@hospital.com', 'O301', '2025-11-01 10:20:00'),
('Dr. Priya Nair', 'Pediatrician', 8, '9844444444', 'priya.nair@hospital.com', 'P401', '2025-11-01 10:30:00'),
('Dr. Sameer Khan', 'General Physician', 6, '9855555555', 'sameer.khan@hospital.com', 'G501', '2025-11-01 10:40:00');

-- 3. Departments
INSERT INTO departments (department_name, head_doctor_id, created_at) VALUES
('Cardiology', 1, '2025-11-02 09:00:00'),
('Neurology', 2, '2025-11-02 09:10:00'),
('Orthopedics', 3, '2025-11-02 09:20:00'),
('Pediatrics', 4, '2025-11-02 09:30:00');

-- 4. Wards
INSERT INTO wards (ward_name, capacity) VALUES
('General Ward - 1', 20),
('General Ward - 2', 25),
('ICU - 1', 10),
('Pediatric Ward', 15);

-- 5. Appointments
INSERT INTO appointments (patient_id, doctor_id, appointment_date, status, created_at) VALUES
(1, 1, '2025-11-25 10:30:00', 'Completed', '2025-11-24 09:00:00'), -- appointment_id = 1
(2, 2, '2025-11-25 11:00:00', 'Completed', '2025-11-24 09:05:00'), -- appointment_id = 2
(3, 5, '2025-11-26 09:30:00', 'Scheduled', '2025-11-24 09:10:00'), -- appointment_id = 3
(4, 3, '2025-11-26 12:00:00', 'Completed', '2025-11-24 09:15:00'), -- appointment_id = 4
(5, 4, '2025-11-27 10:00:00', 'Cancelled', '2025-11-24 09:20:00'), -- appointment_id = 5
(1, 5, '2025-11-28 16:00:00', 'Scheduled', '2025-11-24 09:25:00'), -- appointment_id = 6
(6, 1, '2025-11-28 11:30:00', 'Completed', '2025-11-24 09:30:00'), -- appointment_id = 7
(2, 3, '2025-11-29 15:00:00', 'Scheduled', '2025-11-24 09:35:00');  -- appointment_id = 8

-- 6. Treatments (for appointments 1,2,4,7)
INSERT INTO treatments (appointment_id, diagnosis, treatment_notes, prescribed_medicines, next_visit_date, created_at) VALUES
(1,
 'Hypertension',
 'BP high, advised lifestyle changes and medication.',
 'Amlodipine, Telmisartan',
 '2025-12-15', '2025-11-25 11:30:00'), -- treatment_id = 1

(2,
 'Migraine',
 'Frequent headaches, advised MRI and medication.',
 'Paracetamol, Sumatriptan',
 '2025-12-10', '2025-11-25 12:00:00'), -- treatment_id = 2

(4,
 'Knee Pain',
 'Suspected ligament strain, advised physiotherapy.',
 'Ibuprofen, Calcium supplements',
 '2025-12-05', '2025-11-26 13:00:00'), -- treatment_id = 3

(7,
 'Chest Pain',
 'Ruled out major cardiac event, mild angina suspected.',
 'Aspirin, Nitroglycerin',
 '2025-12-20', '2025-11-28 12:30:00'); -- treatment_id = 4

-- 7. Prescriptions
INSERT INTO prescriptions (treatment_id, medicine_name, dosage, duration) VALUES
-- For treatment 1 (Hypertension)
(1, 'Amlodipine 5mg', '1 tablet once daily', '30 days'),
(1, 'Telmisartan 40mg', '1 tablet once daily', '30 days'),

-- For treatment 2 (Migraine)
(2, 'Paracetamol 500mg', '1 tablet when pain', '7 days'),
(2, 'Sumatriptan 50mg', '1 tablet during migraine attack', 'As needed'),

-- For treatment 3 (Knee Pain)
(3, 'Ibuprofen 400mg', '1 tablet twice daily after food', '10 days'),
(3, 'Calcium 500mg', '1 tablet once daily', '60 days'),

-- For treatment 4 (Chest Pain)
(4, 'Aspirin 75mg', '1 tablet once daily', '30 days'),
(4, 'Nitroglycerin 0.5mg', '1 tablet under tongue when chest pain', 'As needed');

-- 8. Doctor Schedule
INSERT INTO doctor_schedule (doctor_id, available_day, start_time, end_time) VALUES
(1, 'Monday',    '10:00:00', '13:00:00'),
(1, 'Wednesday', '15:00:00', '18:00:00'),
(2, 'Tuesday',   '11:00:00', '14:00:00'),
(2, 'Thursday',  '16:00:00', '19:00:00'),
(3, 'Monday',    '09:00:00', '12:00:00'),
(4, 'Friday',    '10:00:00', '13:00:00'),
(5, 'Saturday',  '10:00:00', '14:00:00');

-- 9. Ward Allocation
INSERT INTO ward_allocation (patient_id, ward_id, admit_date, discharge_date) VALUES
(3, 3, '2025-11-20', NULL),           -- Vikram in ICU, still admitted
(5, 1, '2025-11-18', '2025-11-22'),   -- Amit discharged
(2, 4, '2025-11-21', NULL),           -- Ananya in Pediatric ward (example)
(6, 2, '2025-11-19', '2025-11-24');

-- 10. Billing
INSERT INTO billing (
  appointment_id, treatment_id,
  doctor_fee, treatment_fee, medicine_fee, room_charges,
  total_amount, payment_status, created_at
) VALUES
(1, 1,
  800.00, 1200.00, 450.00, 0.00,
  2450.00, 'Paid', '2025-11-25 14:00:00'),

(2, 2,
  900.00, 1500.00, 600.00, 0.00,
  3000.00, 'Paid', '2025-11-25 15:00:00'),

(4, 3,
  700.00, 1000.00, 300.00, 1500.00,
  3500.00, 'Unpaid', '2025-11-26 16:00:00'),

(7, 4,
  850.00, 1300.00, 500.00, 0.00,
  2650.00, 'Pending', '2025-11-28 13:00:00'),

(5, NULL,
  0.00, 0.00, 0.00, 0.00,
  0.00, 'Cancelled', '2025-11-27 11:00:00');
