-- Sample data for Rehabilitation Clinic Database
-- All data is fictional and created for portfolio purposes.

USE rehab_clinic_db;

INSERT INTO appointment_status (status_name, description) VALUES
('scheduled', 'Appointment is scheduled'),
('completed', 'Appointment was completed'),
('cancelled', 'Appointment was cancelled'),
('no_show', 'Patient did not attend the appointment');

INSERT INTO specialties (specialty_name, description) VALUES
('Kinesiology', 'Movement rehabilitation and physical therapy'),
('Neurological Rehabilitation', 'Rehabilitation for neurological conditions'),
('Traumatology Rehabilitation', 'Rehabilitation after trauma or orthopedic injuries'),
('Respiratory Therapy', 'Respiratory rehabilitation and breathing therapy');

INSERT INTO patients (
    first_name, last_name, birth_date, gender, phone, email, city
) VALUES
('Lucia', 'Fernandez', '1985-04-12', 'Female', '3415551001', 'lucia.fernandez@example.com', 'Rosario'),
('Martin', 'Gomez', '1978-09-23', 'Male', '3415551002', 'martin.gomez@example.com', 'Granadero Baigorria'),
('Ana', 'Perez', '1992-01-30', 'Female', '3415551003', 'ana.perez@example.com', 'Rosario'),
('Carlos', 'Lopez', '1965-11-05', 'Male', '3415551004', 'carlos.lopez@example.com', 'San Lorenzo'),
('Sofia', 'Acosta', '2001-07-18', 'Female', '3415551005', 'sofia.acosta@example.com', 'Rosario');

INSERT INTO professionals (
    first_name, last_name, license_number, email, phone
) VALUES
('Maria', 'Suarez', 'KIN-1001', 'maria.suarez@example.com', '3415552001'),
('Diego', 'Ramirez', 'KIN-1002', 'diego.ramirez@example.com', '3415552002'),
('Valeria', 'Molina', 'KIN-1003', 'valeria.molina@example.com', '3415552003');

INSERT INTO professional_specialties (professional_id, specialty_id) VALUES
(1, 1),
(1, 3),
(2, 1),
(2, 2),
(3, 4);

INSERT INTO treatment_plans (
    patient_id, professional_id, diagnosis, start_date, end_date, frequency_per_week, status
) VALUES
(1, 1, 'Postural cervical pain with reduced mobility', '2026-04-01', NULL, 2, 'active'),
(2, 2, 'Post-stroke motor rehabilitation', '2026-03-15', NULL, 3, 'active'),
(3, 1, 'Knee rehabilitation after sports injury', '2026-04-10', NULL, 2, 'active'),
(4, 3, 'Respiratory rehabilitation after prolonged hospitalization', '2026-02-20', '2026-04-20', 2, 'completed'),
(5, 1, 'Ankle mobility limitation after sprain', '2026-04-12', NULL, 2, 'active');

INSERT INTO therapy_goals (
    treatment_plan_id, goal_description, target_date, achieved, achieved_date
) VALUES
(1, 'Reduce cervical pain and improve range of motion', '2026-05-15', FALSE, NULL),
(2, 'Improve gait stability and balance', '2026-06-01', FALSE, NULL),
(3, 'Recover knee mobility and functional strength', '2026-05-30', FALSE, NULL),
(4, 'Improve breathing capacity and daily activity tolerance', '2026-04-15', TRUE, '2026-04-12'),
(5, 'Recover ankle mobility for daily activities', '2026-05-20', FALSE, NULL);

INSERT INTO appointments (
    patient_id, professional_id, treatment_plan_id, status_id, appointment_datetime, duration_minutes, session_type
) VALUES
(1, 1, 1, 2, '2026-04-03 09:00:00', 45, 'individual rehabilitation'),
(1, 1, 1, 1, '2026-04-10 09:00:00', 45, 'individual rehabilitation'),
(2, 2, 2, 2, '2026-04-04 10:00:00', 60, 'neurological rehabilitation'),
(3, 1, 3, 1, '2026-04-11 11:00:00', 45, 'sports injury rehabilitation'),
(4, 3, 4, 2, '2026-04-05 08:30:00', 40, 'respiratory therapy'),
(5, 1, 5, 1, '2026-04-13 12:00:00', 45, 'ankle rehabilitation');

INSERT INTO session_notes (
    appointment_id, subjective_notes, objective_notes, assessment, plan_for_next_session, pain_level
) VALUES
(1, 'Patient reports moderate cervical discomfort.', 'Limited cervical rotation observed.', 'Good tolerance to manual therapy.', 'Continue mobility and strengthening exercises.', 5),
(3, 'Patient reports fatigue while walking.', 'Balance instability during gait training.', 'Progress is slow but consistent.', 'Continue assisted gait and balance exercises.', 3),
(5, 'Patient reports improved breathing during daily activities.', 'Better respiratory rhythm observed.', 'Functional tolerance improved.', 'Plan discharge recommendations.', 1);

INSERT INTO evaluations (
    patient_id, professional_id, treatment_plan_id, evaluation_date, evaluation_type, mobility_score, strength_score, pain_level, notes
) VALUES
(1, 1, 1, '2026-04-01', 'Initial evaluation', 55, 60, 6, 'Initial cervical mobility limitation.'),
(2, 2, 2, '2026-03-15', 'Initial neurological evaluation', 40, 45, 3, 'Motor control and balance affected.'),
(3, 1, 3, '2026-04-10', 'Initial sports injury evaluation', 50, 55, 7, 'Knee mobility reduced after injury.'),
(4, 3, 4, '2026-04-20', 'Final respiratory evaluation', 80, 75, 1, 'Functional respiratory improvement observed.'),
(5, 1, 5, '2026-04-12', 'Initial ankle evaluation', 60, 58, 5, 'Ankle mobility limitation after sprain.');