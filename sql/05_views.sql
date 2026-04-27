-- Views for Rehabilitation Clinic Database
-- These views provide reusable summaries for clinical and operational analysis.

USE rehab_clinic_db;

-- 1. Active treatment plans with patient and professional information
CREATE OR REPLACE VIEW vw_active_treatment_plans AS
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
WHERE tp.status = 'active';

-- 2. Appointment details
CREATE OR REPLACE VIEW vw_appointment_details AS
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
    ON a.status_id = aps.status_id;

-- 3. Pending therapy goals
CREATE OR REPLACE VIEW vw_pending_therapy_goals AS
SELECT
    tg.goal_id,
    CONCAT(p.first_name, ' ', p.last_name) AS patient_name,
    tp.diagnosis,
    tg.goal_description,
    tg.target_date,
    tg.achieved
FROM therapy_goals tg
JOIN treatment_plans tp
    ON tg.treatment_plan_id = tp.treatment_plan_id
JOIN patients p
    ON tp.patient_id = p.patient_id
WHERE tg.achieved = FALSE;

-- 4. Professional workload summary
CREATE OR REPLACE VIEW vw_professional_workload AS
SELECT
    pr.professional_id,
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
GROUP BY pr.professional_id, professional_name;

-- 5. Evaluation summary by patient
CREATE OR REPLACE VIEW vw_patient_evaluation_summary AS
SELECT
    p.patient_id,
    CONCAT(p.first_name, ' ', p.last_name) AS patient_name,
    e.evaluation_date,
    e.evaluation_type,
    e.mobility_score,
    e.strength_score,
    e.pain_level,
    e.notes
FROM evaluations e
JOIN patients p
    ON e.patient_id = p.patient_id;
