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
│
├── sql/
│   ├── 01_create_database.sql
│   ├── 02_create_tables.sql
│   ├── 03_insert_sample_data.sql
│   ├── 04_queries.sql
│   ├── 05_views.sql
│   └── 06_indexes.sql
│
├── docs/
│   └── database_design_notes.md
│
├── diagrams/
│   └── .gitkeep
│
├── README.md
└── .gitignore