-- Indexes for Rehabilitation Clinic Database
-- These indexes support common search, filtering and join operations.

USE rehab_clinic_db;

-- Patients
CREATE INDEX idx_patients_city
ON patients(city);

CREATE INDEX idx_patients_active
ON patients(active);

-- Treatment plans
CREATE INDEX idx_treatment_plans_patient_id
ON treatment_plans(patient_id);

CREATE INDEX idx_treatment_plans_professional_id
ON treatment_plans(professional_id);

CREATE INDEX idx_treatment_plans_status
ON treatment_plans(status);

CREATE INDEX idx_treatment_plans_start_date
ON treatment_plans(start_date);

-- Appointments
CREATE INDEX idx_appointments_patient_id
ON appointments(patient_id);

CREATE INDEX idx_appointments_professional_id
ON appointments(professional_id);

CREATE INDEX idx_appointments_status_id
ON appointments(status_id);

CREATE INDEX idx_appointments_datetime
ON appointments(appointment_datetime);

CREATE INDEX idx_appointments_professional_datetime
ON appointments(professional_id, appointment_datetime);

-- Therapy goals
CREATE INDEX idx_therapy_goals_treatment_plan_id
ON therapy_goals(treatment_plan_id);

CREATE INDEX idx_therapy_goals_achieved
ON therapy_goals(achieved);

CREATE INDEX idx_therapy_goals_target_date
ON therapy_goals(target_date);

-- Session notes
CREATE INDEX idx_session_notes_appointment_id
ON session_notes(appointment_id);

CREATE INDEX idx_session_notes_pain_level
ON session_notes(pain_level);

-- Evaluations
CREATE INDEX idx_evaluations_patient_id
ON evaluations(patient_id);

CREATE INDEX idx_evaluations_professional_id
ON evaluations(professional_id);

CREATE INDEX idx_evaluations_treatment_plan_id
ON evaluations(treatment_plan_id);

CREATE INDEX idx_evaluations_evaluation_date
ON evaluations(evaluation_date);

CREATE INDEX idx_evaluations_pain_level
ON evaluations(pain_level);

-- Professional specialties
CREATE INDEX idx_professional_specialties_specialty_id
ON professional_specialties(specialty_id);