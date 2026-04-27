-- Analytical queries for Rehabilitation Clinic Database
-- These queries show how the database can support clinical and operational analysis.

USE rehab_clinic_db;

-- 1. List all active patients
SELECT
    patient_id,
    first_name,
    last_name,
    city,
    active
FROM patients
WHERE active = TRUE;

-- 2. Active treatment plans with patient and professional information
SELECT
    tp.treatment_plan_id,
    CONCAT(p.first_name, ' ', p.last_name) AS patient_name,
    CONCAT(pr.first_name, ' ', pr.last_name) AS professional_name,
    tp.diagnosis,
    tp.start_date,
    tp.frequency_per_week,
    tp.status
FROM treatment_plans tp
JOIN patients p
    ON tp.patient_id = p.patient_id
JOIN professionals pr
    ON tp.professional_id = pr.professional_id
WHERE tp.status = 'active'
ORDER BY tp.start_date;

-- 3. Appointments with patient, professional and status
SELECT
    a.appointment_id,
    a.appointment_datetime,
    CONCAT(p.first_name, ' ', p.last_name) AS patient_name,
    CONCAT(pr.first_name, ' ', pr.last_name) AS professional_name,
    aps.status_name,
    a.session_type,
    a.duration_minutes
FROM appointments a
JOIN patients p
    ON a.patient_id = p.patient_id
JOIN professionals pr
    ON a.professional_id = pr.professional_id
JOIN appointment_status aps
    ON a.status_id = aps.status_id
ORDER BY a.appointment_datetime;

-- 4. Number of appointments by status
SELECT
    aps.status_name,
    COUNT(*) AS total_appointments
FROM appointments a
JOIN appointment_status aps
    ON a.status_id = aps.status_id
GROUP BY aps.status_name
ORDER BY total_appointments DESC;

-- 5. Number of appointments by professional
SELECT
    CONCAT(pr.first_name, ' ', pr.last_name) AS professional_name,
    COUNT(a.appointment_id) AS total_appointments,
    SUM(CASE WHEN aps.status_name = 'completed' THEN 1 ELSE 0 END) AS completed_appointments,
    SUM(CASE WHEN aps.status_name = 'scheduled' THEN 1 ELSE 0 END) AS scheduled_appointments,
    SUM(CASE WHEN aps.status_name = 'cancelled' THEN 1 ELSE 0 END) AS cancelled_appointments,
    SUM(CASE WHEN aps.status_name = 'no_show' THEN 1 ELSE 0 END) AS no_show_appointments
FROM professionals pr
LEFT JOIN appointments a
    ON pr.professional_id = a.professional_id
LEFT JOIN appointment_status aps
    ON a.status_id = aps.status_id
GROUP BY pr.professional_id, professional_name
ORDER BY total_appointments DESC;

-- 6. Pending therapy goals
SELECT
    tg.goal_id,
    CONCAT(p.first_name, ' ', p.last_name) AS patient_name,
    tg.goal_description,
    tg.target_date,
    tg.achieved
FROM therapy_goals tg
JOIN treatment_plans tp
    ON tg.treatment_plan_id = tp.treatment_plan_id
JOIN patients p
    ON tp.patient_id = p.patient_id
WHERE tg.achieved = FALSE
ORDER BY tg.target_date;

-- 7. Completed therapy goals
SELECT
    tg.goal_id,
    CONCAT(p.first_name, ' ', p.last_name) AS patient_name,
    tg.goal_description,
    tg.target_date,
    tg.achieved_date
FROM therapy_goals tg
JOIN treatment_plans tp
    ON tg.treatment_plan_id = tp.treatment_plan_id
JOIN patients p
    ON tp.patient_id = p.patient_id
WHERE tg.achieved = TRUE
ORDER BY tg.achieved_date;

-- 8. Session notes with pain level
SELECT
    sn.session_note_id,
    a.appointment_datetime,
    CONCAT(p.first_name, ' ', p.last_name) AS patient_name,
    sn.subjective_notes,
    sn.objective_notes,
    sn.assessment,
    sn.pain_level
FROM session_notes sn
JOIN appointments a
    ON sn.appointment_id = a.appointment_id
JOIN patients p
    ON a.patient_id = p.patient_id
ORDER BY a.appointment_datetime;

-- 9. Initial and final evaluations by patient
SELECT
    e.evaluation_id,
    CONCAT(p.first_name, ' ', p.last_name) AS patient_name,
    e.evaluation_date,
    e.evaluation_type,
    e.mobility_score,
    e.strength_score,
    e.pain_level,
    e.notes
FROM evaluations e
JOIN patients p
    ON e.patient_id = p.patient_id
ORDER BY p.last_name, e.evaluation_date;

-- 10. Average scores by professional
SELECT
    CONCAT(pr.first_name, ' ', pr.last_name) AS professional_name,
    ROUND(AVG(e.mobility_score), 2) AS avg_mobility_score,
    ROUND(AVG(e.strength_score), 2) AS avg_strength_score,
    ROUND(AVG(e.pain_level), 2) AS avg_pain_level
FROM evaluations e
JOIN professionals pr
    ON e.professional_id = pr.professional_id
GROUP BY pr.professional_id, professional_name;

-- 11. Professionals and their specialties
SELECT
    CONCAT(pr.first_name, ' ', pr.last_name) AS professional_name,
    s.specialty_name
FROM professional_specialties ps
JOIN professionals pr
    ON ps.professional_id = pr.professional_id
JOIN specialties s
    ON ps.specialty_id = s.specialty_id
ORDER BY professional_name, s.specialty_name;

-- 12. Patients by city
SELECT
    city,
    COUNT(*) AS total_patients
FROM patients
GROUP BY city
ORDER BY total_patients DESC;
