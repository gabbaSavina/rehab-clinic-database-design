# Rehabilitation Clinic Database Design

Relational database design project for a rehabilitation clinic using MySQL.

This project focuses on data modeling, normalization, constraints, relationships and analytical SQL queries in a healthcare rehabilitation context.

## Project Overview

This database models the core operations of a rehabilitation clinic, including patients, healthcare professionals, specialties, treatment plans, therapy goals, appointments, session notes and functional evaluations.

The goal is to show how relational database design can support clinical workflows, data integrity and useful analytical queries.

## Why This Project Matters

This project connects my previous background in healthcare with my current learning path in SQL, MySQL, database design and data-oriented software development.

It demonstrates how domain knowledge can help design better data structures for real-world systems.

## Database Engine

- MySQL 8.0

## Tech Stack

- MySQL
- SQL
- MySQL Workbench
- Relational database design
- Data modeling
- ERD documentation

## Main Entities

- Patients
- Professionals
- Specialties
- Professional specialties
- Treatment plans
- Therapy goals
- Appointments
- Appointment status
- Session notes
- Evaluations

## Main Concepts Practiced

- Primary keys
- Foreign keys
- Many-to-many relationships
- One-to-many relationships
- One-to-one relationships
- CHECK constraints
- UNIQUE constraints
- Catalog tables
- Normalization
- Sample data creation
- Analytical SQL queries

## Project Structure

```text
rehab-clinic-database-design/
|-- sql/
|   |-- 01_create_database.sql
|   |-- 02_create_tables.sql
|   |-- 03_insert_sample_data.sql
|   |-- 04_queries.sql
|   |-- 05_views.sql
|   `-- 06_indexes.sql
|-- docs/
|   `-- database_design_notes.md
|-- diagrams/
|   `-- .gitkeep
|-- README.MD
`-- .gitignore
```

## Database Design Summary

The database separates core clinical concepts into normalized tables.

For example:

- Patients are separated from appointments.
- Professionals are separated from specialties.
- Professionals and specialties use a many-to-many relationship.
- Treatment plans group therapy goals, sessions and evaluations.
- Appointment statuses are stored in a catalog table.
- Session notes are linked to appointments.
- Evaluations track functional measures such as mobility, strength and pain level.

## Key Design Decisions

- Patient, professional and clinical activity data are stored in separate tables to reduce duplication and keep the model normalized.
- Professional specialties are modeled through a junction table to support a many-to-many relationship without storing multiple values in one column.
- Appointment statuses are stored in a catalog table so status values stay consistent and easy to extend.
- Session notes use a one-to-one relationship with appointments, which reflects the rule that each appointment can have at most one clinical note.
- Treatment plans act as the central clinical context for goals, appointments and evaluations, helping connect planning, execution and follow-up.
- Composite referential integrity is used so appointments and evaluations cannot reference a treatment plan belonging to a different patient or professional.
- Triggers are used to prevent overlapping appointment time ranges for the same professional unless the appointment is cancelled.
- CHECK constraints are used to protect business rules such as positive duration, valid score ranges and coherent date logic.

## ERD

The following entity relationship diagram summarizes the main tables and relationships in the database.

![Rehabilitation Clinic ERD](diagrams/erd-diagram.png)

## SQL Files

This project includes the following SQL scripts:

- `01_create_database.sql`: creates the MySQL database.
- `02_create_tables.sql`: creates all relational tables, constraints and relationships.
- `03_insert_sample_data.sql`: inserts fictional sample data.
- `04_queries.sql`: includes analytical SQL queries.
- `05_views.sql`: creates reusable SQL views for reporting.
- `06_indexes.sql`: adds indexes for common search and filtering operations.

## Analytical Queries Included

The project includes queries to analyze:

- Active patients.
- Active treatment plans.
- Appointments by patient, professional and status.
- Number of appointments by status.
- Number of appointments by professional.
- Pending therapy goals.
- Completed therapy goals.
- Session notes with pain level.
- Patient evaluations.
- Average mobility, strength and pain scores by professional.
- Professionals and their specialties.
- Patients by city.

## Views Included

The project includes reusable views such as:

- `vw_active_treatment_plans`
- `vw_appointment_details`
- `vw_pending_therapy_goals`
- `vw_professional_workload`
- `vw_patient_evaluation_summary`

These views make it easier to reuse common joins for reporting and analysis.

The professional workload view separates scheduled, completed, cancelled and no-show appointments so workload is not interpreted only from raw totals.

## Indexing Strategy

Indexes were added to support common queries related to:

- Patients by city.
- Active patients.
- Treatment plans by patient, professional and status.
- Appointments by patient, professional, status and date.
- Therapy goals by achievement status.
- Evaluations by patient, professional and date.

A composite index on `appointments(professional_id, appointment_datetime)` supports scheduling queries and helps search appointments for a professional at a specific date and time.

The indexing strategy also avoids redundant indexes when the same access pattern is already covered by a unique constraint or a composite index.

## How to Run

Open MySQL Workbench or the MySQL command line and execute the scripts in this order:

1. `sql/01_create_database.sql`
2. `sql/02_create_tables.sql`
3. `sql/03_insert_sample_data.sql`
4. `sql/04_queries.sql`
5. `sql/05_views.sql`
6. `sql/06_indexes.sql`

Example using MySQL command line:

```sql
SOURCE C:/Users/Savina/Desktop/rehab-clinic-database-design/sql/01_create_database.sql;
SOURCE C:/Users/Savina/Desktop/rehab-clinic-database-design/sql/02_create_tables.sql;
SOURCE C:/Users/Savina/Desktop/rehab-clinic-database-design/sql/03_insert_sample_data.sql;
SOURCE C:/Users/Savina/Desktop/rehab-clinic-database-design/sql/04_queries.sql;
SOURCE C:/Users/Savina/Desktop/rehab-clinic-database-design/sql/05_views.sql;
SOURCE C:/Users/Savina/Desktop/rehab-clinic-database-design/sql/06_indexes.sql;
```

## Documentation

Additional database design documentation is available in:

`docs/database_design_notes.md`

This file explains the design goals, entities, relationships, normalization decisions, constraints, indexing strategy, views and future improvements.

## Privacy Note

All data used in this project is fictional and created only for portfolio and learning purposes.

No real patient data is included.

## Future Improvements

- Add stored procedures for common workflows.
- Add audit triggers for sensitive clinical changes.
- Add user and role tables for access control.
- Add appointment cancellation reasons.
- Add more realistic rehabilitation evaluation scales.
- Build a small dashboard using this database as a source.

## Status

First version completed.

The project includes database creation, table design, sample data, analytical queries, reusable views, indexes and design documentation.
