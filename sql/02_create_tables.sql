-- Rehabilitation Clinic Database Design
-- MySQL relational database project
-- Author: Savina Gabba

USE rehab_clinic_db;

SET FOREIGN_KEY_CHECKS = 0;

DROP TABLE IF EXISTS session_notes;
DROP TABLE IF EXISTS evaluations;
DROP TABLE IF EXISTS appointments;
DROP TABLE IF EXISTS therapy_goals;
DROP TABLE IF EXISTS treatment_plans;
DROP TABLE IF EXISTS professional_specialties;
DROP TABLE IF EXISTS professionals;
DROP TABLE IF EXISTS specialties;
DROP TABLE IF EXISTS patients;
DROP TABLE IF EXISTS appointment_status;

SET FOREIGN_KEY_CHECKS = 1;

CREATE TABLE patients (
    patient_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    birth_date DATE NOT NULL,
    gender VARCHAR(20),
    phone VARCHAR(30),
    email VARCHAR(100),
    city VARCHAR(80),
    active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

CREATE TABLE professionals (
    professional_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    license_number VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(100) UNIQUE,
    phone VARCHAR(30),
    active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

CREATE TABLE specialties (
    specialty_id INT AUTO_INCREMENT PRIMARY KEY,
    specialty_name VARCHAR(80) NOT NULL UNIQUE,
    description TEXT
) ENGINE=InnoDB;

CREATE TABLE professional_specialties (
    professional_id INT NOT NULL,
    specialty_id INT NOT NULL,
    PRIMARY KEY (professional_id, specialty_id),
    CONSTRAINT fk_professional_specialties_professional
        FOREIGN KEY (professional_id)
        REFERENCES professionals(professional_id),
    CONSTRAINT fk_professional_specialties_specialty
        FOREIGN KEY (specialty_id)
        REFERENCES specialties(specialty_id)
) ENGINE=InnoDB;

CREATE TABLE appointment_status (
    status_id INT AUTO_INCREMENT PRIMARY KEY,
    status_name VARCHAR(30) NOT NULL UNIQUE,
    description TEXT
) ENGINE=InnoDB;

CREATE TABLE treatment_plans (
    treatment_plan_id INT AUTO_INCREMENT PRIMARY KEY,
    patient_id INT NOT NULL,
    professional_id INT NOT NULL,
    diagnosis TEXT NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    frequency_per_week INT,
    status VARCHAR(30) NOT NULL DEFAULT 'active',
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_treatment_plans_patient
        FOREIGN KEY (patient_id)
        REFERENCES patients(patient_id),

    CONSTRAINT fk_treatment_plans_professional
        FOREIGN KEY (professional_id)
        REFERENCES professionals(professional_id),

    CONSTRAINT uq_treatment_plan_patient_professional
        UNIQUE (treatment_plan_id, patient_id, professional_id),

    CONSTRAINT chk_frequency_per_week
        CHECK (frequency_per_week IS NULL OR frequency_per_week > 0),

    CONSTRAINT chk_treatment_dates
        CHECK (end_date IS NULL OR end_date >= start_date)
) ENGINE=InnoDB;

CREATE TABLE therapy_goals (
    goal_id INT AUTO_INCREMENT PRIMARY KEY,
    treatment_plan_id INT NOT NULL,
    goal_description TEXT NOT NULL,
    target_date DATE,
    achieved BOOLEAN NOT NULL DEFAULT FALSE,
    achieved_date DATE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_therapy_goals_treatment_plan
        FOREIGN KEY (treatment_plan_id)
        REFERENCES treatment_plans(treatment_plan_id),

    CONSTRAINT chk_goal_achievement_date
        CHECK (
            (achieved = FALSE AND achieved_date IS NULL)
            OR
            (achieved = TRUE AND achieved_date IS NOT NULL)
        )
) ENGINE=InnoDB;

CREATE TABLE appointments (
    appointment_id INT AUTO_INCREMENT PRIMARY KEY,
    patient_id INT NOT NULL,
    professional_id INT NOT NULL,
    treatment_plan_id INT,
    status_id INT NOT NULL,
    appointment_datetime DATETIME NOT NULL,
    duration_minutes INT NOT NULL,
    session_type VARCHAR(80) NOT NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_appointments_patient
        FOREIGN KEY (patient_id)
        REFERENCES patients(patient_id),

    CONSTRAINT fk_appointments_professional
        FOREIGN KEY (professional_id)
        REFERENCES professionals(professional_id),

    CONSTRAINT fk_appointments_treatment_plan_context
        FOREIGN KEY (treatment_plan_id, patient_id, professional_id)
        REFERENCES treatment_plans(treatment_plan_id, patient_id, professional_id),

    CONSTRAINT fk_appointments_status
        FOREIGN KEY (status_id)
        REFERENCES appointment_status(status_id),

    CONSTRAINT uq_professional_appointment_datetime
        UNIQUE (professional_id, appointment_datetime),

    CONSTRAINT chk_appointment_duration
        CHECK (duration_minutes > 0)
) ENGINE=InnoDB;

CREATE TABLE session_notes (
    session_note_id INT AUTO_INCREMENT PRIMARY KEY,
    appointment_id INT NOT NULL UNIQUE,
    subjective_notes TEXT,
    objective_notes TEXT,
    assessment TEXT,
    plan_for_next_session TEXT,
    pain_level INT,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_session_notes_appointment
        FOREIGN KEY (appointment_id)
        REFERENCES appointments(appointment_id),

    CONSTRAINT chk_session_pain_level
        CHECK (pain_level IS NULL OR pain_level BETWEEN 0 AND 10)
) ENGINE=InnoDB;

CREATE TABLE evaluations (
    evaluation_id INT AUTO_INCREMENT PRIMARY KEY,
    patient_id INT NOT NULL,
    professional_id INT NOT NULL,
    treatment_plan_id INT,
    evaluation_date DATE NOT NULL,
    evaluation_type VARCHAR(80) NOT NULL,
    mobility_score INT,
    strength_score INT,
    pain_level INT,
    notes TEXT,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_evaluations_patient
        FOREIGN KEY (patient_id)
        REFERENCES patients(patient_id),

    CONSTRAINT fk_evaluations_professional
        FOREIGN KEY (professional_id)
        REFERENCES professionals(professional_id),

    CONSTRAINT fk_evaluations_treatment_plan_context
        FOREIGN KEY (treatment_plan_id, patient_id, professional_id)
        REFERENCES treatment_plans(treatment_plan_id, patient_id, professional_id),

    CONSTRAINT chk_mobility_score
        CHECK (mobility_score IS NULL OR mobility_score BETWEEN 0 AND 100),

    CONSTRAINT chk_strength_score
        CHECK (strength_score IS NULL OR strength_score BETWEEN 0 AND 100),

    CONSTRAINT chk_evaluation_pain_level
        CHECK (pain_level IS NULL OR pain_level BETWEEN 0 AND 10)
) ENGINE=InnoDB;

DELIMITER $$

CREATE TRIGGER trg_appointments_prevent_overlap_insert
BEFORE INSERT ON appointments
FOR EACH ROW
BEGIN
    IF NEW.status_id <> (
        SELECT status_id
        FROM appointment_status
        WHERE status_name = 'cancelled'
    ) THEN
        IF EXISTS (
            SELECT 1
            FROM appointments a
            JOIN appointment_status aps
                ON a.status_id = aps.status_id
            WHERE a.professional_id = NEW.professional_id
              AND aps.status_name <> 'cancelled'
              AND NEW.appointment_datetime < DATE_ADD(a.appointment_datetime, INTERVAL a.duration_minutes MINUTE)
              AND DATE_ADD(NEW.appointment_datetime, INTERVAL NEW.duration_minutes MINUTE) > a.appointment_datetime
        ) THEN
            SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Appointment overlaps with another appointment for the same professional.';
        END IF;
    END IF;
END$$

CREATE TRIGGER trg_appointments_prevent_overlap_update
BEFORE UPDATE ON appointments
FOR EACH ROW
BEGIN
    IF NEW.status_id <> (
        SELECT status_id
        FROM appointment_status
        WHERE status_name = 'cancelled'
    ) THEN
        IF EXISTS (
            SELECT 1
            FROM appointments a
            JOIN appointment_status aps
                ON a.status_id = aps.status_id
            WHERE a.professional_id = NEW.professional_id
              AND aps.status_name <> 'cancelled'
              AND a.appointment_id <> NEW.appointment_id
              AND NEW.appointment_datetime < DATE_ADD(a.appointment_datetime, INTERVAL a.duration_minutes MINUTE)
              AND DATE_ADD(NEW.appointment_datetime, INTERVAL NEW.duration_minutes MINUTE) > a.appointment_datetime
        ) THEN
            SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Appointment overlaps with another appointment for the same professional.';
        END IF;
    END IF;
END$$

DELIMITER ;
