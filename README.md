# Hospital Management System: SQL Database

A relational schema for a hospital, with sample data and example queries, written for SQL Server.

## Schema
`hospital_db.sql` creates the `HospitalDB` database with 10 tables:

`Patients`, `Departments`, `Doctors`, `Nurses`, `Rooms`, `Admissions`, `Appointments`, `Bills`, `Medications`, `PatientMedications`

Primary and foreign keys link doctors and nurses to departments, admissions to patients and rooms, appointments to patients and doctors, and medications to patients. Room status is restricted with a `CHECK` constraint (`Available` or `Occupied`), and phone numbers are `UNIQUE`.

## Sample data and queries
The script inserts sample rows into every table and ends with four example queries:
- appointments with patient and doctor names
- medications prescribed to each patient, with dosage and dates
- room occupancy by patient
- total billed amount per patient

## How to run
Open `hospital_db.sql` in SQL Server Management Studio and execute it. It drops and recreates `HospitalDB`, so do not run it against a database you want to keep.

## Tools
SQL Server, T-SQL (DDL, constraints, joins, aggregation).
