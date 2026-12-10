# SQL Scripts - Healthcare Analytics

These scripts document the SQL Server workflow used in the Healthcare Analytics project.

## Files and execution order

1. `01_Database_Setup_Import_and_Cleaning.sql` - database/table setup, staging, data conversion and clean-table loading. The CSV import itself was performed through SSMS **Tasks > Import Flat File** into `dbo.Hospital_Admissions_Import`.
2. `02_Data_Validation_and_Reconciliation.sql` - row counts, uniqueness, NULL checks, category checks, date/LOS/billing validation and readmission reconciliation.
3. `03_Twenty_Business_Analysis_Questions.sql` - all 20 analytical business queries.

## Important execution notes

- The setup script contains `CREATE DATABASE` and `CREATE TABLE` statements. Do not rerun these against existing tables; use a fresh database or skip already completed creation steps.
- The import destination table may already have been created by the SSMS Import Flat File wizard. In that case, skip its optional `CREATE TABLE` statement.
- Do not rerun the `INSERT` statements on populated staging/clean tables unless you have reset the tables, otherwise duplicate-key errors or duplicated data may occur.
- The source dataset is synthetic. Billing is not profit; patient-days are not bed occupancy; the readmission flag's clinical definition is not independently validated.
