# Database Design Notes

## Project Context

This project models a relational database for a rehabilitation clinic.

The goal is to represent a realistic clinical workflow using MySQL, including patients, healthcare professionals, specialties, treatment plans, therapy goals, appointments, session notes and functional evaluations.

All data used in this project is fictional and created only for portfolio and learning purposes.

## Design Goals

The database was designed with the following goals:

- Keep clinical information organized in separate normalized tables.
- Avoid unnecessary data duplication.
- Use primary keys and foreign keys to preserve relationships between entities.
- Use constraints to protect data quality.
- Use triggers where needed to enforce scheduling rules that cannot be covered by simple keys or checks.
- Support operational queries, such as appointments by professional or active treatment plans.
- Support analytical queries, such as treatment status, professional workload and patient evaluations.
- Reflect a real healthcare rehabilitation domain using structured SQL design.

## Main Entities

### Patients

The `patients` table stores basic patient information such as name, birth date, gender, contact data, city and active status.

Patients are separated from appointments, treatment plans and evaluations to avoid repeating patient information across the database.

### Professionals

The `professionals` table stores healthcare professionals who provide rehabilitation services.

Each professional has a unique `license_number`, which helps identify them independently from their name or contact information.

### Specialties

The `specialties` table stores the professional specialties available in the clinic, such as kinesiology, neurological rehabilitation, traumatology rehabilitation and respiratory therapy.

This table works as a catalog table.

### Professional Specialties

The `professional_specialties` table represents a many-to-many relationship between professionals and specialties.

A professional can have more than one specialty, and a specialty can belong to many professionals.

This avoids storing multiple specialties in a single column and keeps the model normalized.

### Appointment Status

The `appointment_status` table stores possible appointment states, such as scheduled, completed, cancelled and no-show.

Using a catalog table avoids hardcoding status values in the appointments table and makes the model easier to maintain.

### Treatment Plans

The `treatment_plans` table represents a rehabilitation plan assigned to a patient and managed by a professional.

It includes diagnosis, start date, optional end date, weekly frequency and current status.

This table connects clinical planning with appointments, therapy goals and evaluations.

### Therapy Goals

The `therapy_goals` table stores specific goals associated with a treatment plan.

Each goal can have a target date, an achieved status and an achieved date.

This allows the clinic to track progress over time.

### Appointments

The `appointments` table stores scheduled rehabilitation sessions.

Each appointment is linked to a patient, a professional, an appointment status and optionally a treatment plan.

A unique constraint on `professional_id` and `appointment_datetime` prevents double-booking the same professional at the same date and time.

### Session Notes

The `session_notes` table stores clinical notes related to a specific appointment.

The relationship between `appointments` and `session_notes` is one-to-one because each appointment can have at most one session note.

Session notes include subjective notes, objective notes, assessment, next-session plan and pain level.

### Evaluations

The `evaluations` table stores functional evaluations for patients.

It includes scores such as mobility, strength and pain level, which can be used for clinical tracking and analysis.

Evaluations are linked to patients, professionals and optionally treatment plans.

## Relationships

The database includes the following relationships:

- One patient can have many treatment plans.
- One patient can have many appointments.
- One patient can have many evaluations.
- One professional can manage many treatment plans.
- One professional can attend many appointments.
- One professional can perform many evaluations.
- One treatment plan can have many therapy goals.
- One treatment plan can have many appointments.
- One treatment plan can have many evaluations.
- One appointment has one status.
- One appointment can have one session note.
- Professionals and specialties have a many-to-many relationship.
- When an appointment or evaluation is linked to a treatment plan, the patient and professional must match that same treatment plan.

## Normalization Decisions

The database follows basic normalization principles:

### First Normal Form

Each field stores a single value.

For example, professional specialties are not stored as a comma-separated list inside the `professionals` table. Instead, they are modeled through the `professional_specialties` junction table.

### Second Normal Form

Tables with composite primary keys, such as `professional_specialties`, store only data that depends on the full key.

### Third Normal Form

Data is separated into independent entities to reduce redundancy.

For example:

- Appointment status names are stored in `appointment_status`.
- Specialty names are stored in `specialties`.
- Patient details are stored only in `patients`.
- Professional details are stored only in `professionals`.

## Constraints Used

The schema uses several constraints to protect data quality.

### Primary Keys

Each main table has a primary key to uniquely identify records.

Examples:

- `patient_id`
- `professional_id`
- `treatment_plan_id`
- `appointment_id`

### Foreign Keys

Foreign keys preserve relationships between tables.

Examples:

- `appointments.patient_id` references `patients.patient_id`
- `appointments.professional_id` references `professionals.professional_id`
- `treatment_plans.patient_id` references `patients.patient_id`
- `therapy_goals.treatment_plan_id` references `treatment_plans.treatment_plan_id`

### Unique Constraints

Unique constraints prevent duplicate values where needed.

Examples:

- `professionals.license_number`
- `appointments.professional_id` + `appointments.appointment_datetime`
- `session_notes.appointment_id`

### Check Constraints

Check constraints protect valid value ranges.

Examples:

- `duration_minutes > 0`
- `pain_level BETWEEN 0 AND 10`
- `mobility_score BETWEEN 0 AND 100`
- `strength_score BETWEEN 0 AND 100`
- `end_date IS NULL OR end_date >= start_date`

## Business Rules Represented

This database includes several business rules:

- A professional cannot have two appointments at the same date and time.
- A professional cannot have overlapping appointment time ranges unless the appointment is cancelled.
- A treatment plan must belong to one patient and one professional.
- Therapy goals must belong to a treatment plan.
- A completed goal must have an achieved date.
- An appointment or evaluation cannot reference a treatment plan that belongs to a different patient or professional.
- Pain levels must be between 0 and 10.
- Mobility and strength scores must be between 0 and 100.
- Session notes must be linked to an existing appointment.
- Appointment statuses must come from a controlled catalog table.

## Indexing Strategy

Indexes were added to support common queries and improve performance.

The indexing strategy avoids duplicating indexes that are already covered by unique constraints or by the leftmost columns of composite indexes.

The project includes indexes for:

- Searching patients by city.
- Filtering active patients.
- Filtering treatment plans by status.
- Searching appointments by patient.
- Searching appointments by professional.
- Searching appointments by status.
- Searching appointments by date and time.
- Finding therapy goals by achievement status.
- Filtering evaluations by patient, professional and date.

A composite index on `appointments(professional_id, appointment_datetime)` supports common scheduling queries such as finding appointments for a professional at a specific time.

## Views

The project includes reusable SQL views for reporting and analysis.

Examples:

- `vw_active_treatment_plans`
- `vw_appointment_details`
- `vw_pending_therapy_goals`
- `vw_professional_workload`
- `vw_patient_evaluation_summary`

These views make it easier to query frequently used information without rewriting complex joins.

For example, `vw_professional_workload` separates total appointments from completed, scheduled, cancelled and no-show counts so workload reporting is more meaningful.

## Analytical Use Cases

The database supports questions such as:

- Which patients currently have active treatment plans?
- How many appointments does each professional have?
- Which therapy goals are still pending?
- What is the appointment distribution by status?
- What are the average mobility, strength and pain scores by professional?
- Which patients are receiving treatment in each city?
- What session notes are linked to completed appointments?

## Privacy Considerations

This project uses only fictional data.

In a real healthcare system, patient data would require additional privacy and security measures, such as:

- Access control
- Authentication and authorization
- Audit logs
- Data encryption
- Role-based permissions
- Legal and regulatory compliance
- Secure backup policies

## Future Improvements

Possible future improvements include:

- Add users and roles for authentication and access control.
- Add billing or insurance-related tables.
- Add audit logs for sensitive clinical changes.
- Add appointment cancellation reasons.
- Add treatment plan progress tracking over time.
- Add more realistic evaluation scales.
- Add stored procedures for common workflows.
- Add triggers for audit or validation logic.
- Create an ERD diagram and include it in the repository.
- Build a small dashboard using this database as a source.

## Summary

This database design project shows how relational modeling can support a healthcare rehabilitation workflow.

It demonstrates SQL fundamentals, MySQL database design, normalization, constraints, relationships, indexes, views and analytical queries in a realistic domain.
