-- Hospital Management System - Example Queries
-- File: hms_queries.sql

USE hospitalmanagment;

-- 1. List all patients
SELECT * FROM patients;

-- 2. List all doctors with specialization and experience
SELECT doctor_id, full_name, specialization, experience_years
FROM doctors;

-- 3. All completed appointments with patient and doctor names
SELECT
  a.appointment_id,
  p.full_name AS patient_name,
  d.full_name AS doctor_name,
  a.appointment_date,
  a.status
FROM appointments a
JOIN patients p ON a.patient_id = p.patient_id
JOIN doctors d ON a.doctor_id = d.doctor_id
WHERE a.status = 'Completed';

-- 4. Appointments on a specific date (example: 2025-11-25)
SELECT
  a.appointment_id,
  p.full_name AS patient_name,
  d.full_name AS doctor_name,
  a.appointment_date,
  a.status
FROM appointments a
JOIN patients p ON a.patient_id = p.patient_id
JOIN doctors d ON a.doctor_id = d.doctor_id
WHERE DATE(a.appointment_date) = '2025-11-25';

-- 5. Upcoming scheduled appointments for a specific doctor (doctor_id = 1)
SELECT
  a.appointment_id,
  p.full_name AS patient_name,
  a.appointment_date,
  a.status
FROM appointments a
JOIN patients p ON a.patient_id = p.patient_id
WHERE a.doctor_id = 1
  AND a.status = 'Scheduled'
  AND a.appointment_date >= NOW()
ORDER BY a.appointment_date;

-- 6. Patients older than 40 with blood group O+
SELECT *
FROM patients
WHERE age > 40
  AND blood_group = 'O+';

-- 7. Number of appointments per doctor
SELECT
  d.doctor_id,
  d.full_name AS doctor_name,
  COUNT(a.appointment_id) AS total_appointments
FROM doctors d
LEFT JOIN appointments a ON d.doctor_id = a.doctor_id
GROUP BY d.doctor_id, d.full_name
ORDER BY total_appointments DESC;

-- 8. Department wise average experience of head doctors
SELECT
  dep.department_name,
  d.full_name AS head_doctor,
  d.experience_years AS head_experience
FROM departments dep
JOIN doctors d ON dep.head_doctor_id = d.doctor_id;

-- 9. Total revenue by payment status
SELECT
  payment_status,
  SUM(total_amount) AS total_revenue
FROM billing
GROUP BY payment_status;

-- 10. Total revenue earned by each doctor
SELECT
  d.doctor_id,
  d.full_name AS doctor_name,
  SUM(b.total_amount) AS total_revenue
FROM billing b
JOIN appointments a ON b.appointment_id = a.appointment_id
JOIN doctors d ON a.doctor_id = d.doctor_id
GROUP BY d.doctor_id, d.full_name
ORDER BY total_revenue DESC;

-- 11. Currently admitted patients (discharge_date IS NULL)
SELECT
  wa.allocation_id,
  p.full_name AS patient_name,
  w.ward_name,
  wa.admit_date
FROM ward_allocation wa
JOIN patients p ON wa.patient_id = p.patient_id
JOIN wards w ON wa.ward_id = w.ward_id
WHERE wa.discharge_date IS NULL;

-- 12. Ward-wise current occupancy vs capacity
SELECT
  w.ward_id,
  w.ward_name,
  w.capacity,
  COUNT(wa.allocation_id) AS current_occupied
FROM wards w
LEFT JOIN ward_allocation wa
  ON w.ward_id = wa.ward_id
  AND wa.discharge_date IS NULL
GROUP BY w.ward_id, w.ward_name, w.capacity;

-- 13. Full medical history for a specific patient (patient_id = 1)
SELECT
  p.full_name AS patient_name,
  a.appointment_id,
  a.appointment_date,
  d.full_name AS doctor_name,
  t.diagnosis,
  t.treatment_notes,
  t.next_visit_date
FROM patients p
JOIN appointments a ON p.patient_id = a.patient_id
LEFT JOIN treatments t ON a.appointment_id = t.appointment_id
LEFT JOIN doctors d ON a.doctor_id = d.doctor_id
WHERE p.patient_id = 1
ORDER BY a.appointment_date;

-- 14. All medicines prescribed for a specific treatment (treatment_id = 1)
SELECT
  t.treatment_id,
  t.diagnosis,
  pr.medicine_name,
  pr.dosage,
  pr.duration
FROM treatments t
JOIN prescriptions pr ON t.treatment_id = pr.treatment_id
WHERE t.treatment_id = 1;

-- 15. Treatments whose follow-up date has passed (next_visit_date < today)
SELECT
  p.full_name AS patient_name,
  d.full_name AS doctor_name,
  t.diagnosis,
  t.next_visit_date
FROM treatments t
JOIN appointments a ON t.appointment_id = a.appointment_id
JOIN patients p ON a.patient_id = p.patient_id
JOIN doctors d ON a.doctor_id = d.doctor_id
WHERE t.next_visit_date < CURDATE();

-- 16. Doctors available on a specific day (e.g., Monday)
SELECT
  d.doctor_id,
  d.full_name AS doctor_name,
  d.specialization,
  ds.available_day,
  ds.start_time,
  ds.end_time
FROM doctor_schedule ds
JOIN doctors d ON ds.doctor_id = d.doctor_id
WHERE ds.available_day = 'Monday';

-- 17. Patient-wise bill summary
SELECT
  p.full_name AS patient_name,
  a.appointment_id,
  a.appointment_date,
  b.total_amount,
  b.payment_status
FROM billing b
JOIN appointments a ON b.appointment_id = a.appointment_id
JOIN patients p ON a.patient_id = p.patient_id
ORDER BY p.full_name, a.appointment_date;

-- 18. Unpaid or pending bills with doctor and patient details
SELECT
  b.bill_id,
  p.full_name AS patient_name,
  d.full_name AS doctor_name,
  b.total_amount,
  b.payment_status,
  b.created_at
FROM billing b
JOIN appointments a ON b.appointment_id = a.appointment_id
JOIN patients p ON a.patient_id = p.patient_id
JOIN doctors d ON a.doctor_id = d.doctor_id
WHERE b.payment_status IN ('Unpaid', 'Pending');

-- 19. Mark a specific bill as Paid (example: bill_id = 3)
UPDATE billing
SET payment_status = 'Paid'
WHERE bill_id = 3;

-- 20. List all cancelled appointments
SELECT
  a.appointment_id,
  p.full_name AS patient_name,
  d.full_name AS doctor_name,
  a.appointment_date,
  a.status
FROM appointments a
JOIN patients p ON a.patient_id = p.patient_id
JOIN doctors d ON a.doctor_id = d.doctor_id
WHERE a.status = 'Cancelled';
