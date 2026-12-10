/*
Healthcare Analytics - SQL Setup, Import, Staging and Cleaning
Database: Healthcare_Analytics
Source: synthetic hospital admissions dataset

IMPORTANT:
1. The actual project import used SSMS > Tasks > Import Flat File to create
   dbo.Hospital_Admissions_Import from hospital_admissions_prepared.csv.
2. Run CREATE DATABASE only if it does not already exist.
3. Do not rerun CREATE TABLE / INSERT sections on top of existing populated
   tables. These scripts document the original workflow and are intended for
   a fresh database or careful step-by-step execution.
*/

-- 1. Create and select the database (skip CREATE DATABASE if it exists)
CREATE DATABASE Healthcare_Analytics;
GO

USE Healthcare_Analytics;
GO

-- 2. Optional DDL for the import destination.
-- If Import Flat File already created this table, do NOT run this statement.
CREATE TABLE dbo.Hospital_Admissions_Import
(
    admission_id NVARCHAR(50) NOT NULL PRIMARY KEY,
    patient_id NVARCHAR(50) NULL,
    admission_date DATE NULL,
    department NVARCHAR(50) NULL,
    diagnosis NVARCHAR(50) NULL,
    age TINYINT NULL,
    gender NVARCHAR(50) NULL,
    insurance_type NVARCHAR(50) NULL,
    admission_type NVARCHAR(50) NULL,
    length_of_stay_days TINYINT NULL,
    billing_amount DECIMAL(12,2) NULL,
    discharge_status NVARCHAR(50) NULL,
    is_readmission_30d BIT NULL,
    patient_satisfaction DECIMAL(4,2) NULL
);
GO

-- 3. Actual import method used:
-- SSMS > Healthcare_Analytics > Tasks > Import Flat File
-- Source: hospital_admissions_prepared.csv (saved as CSV UTF-8)
-- Destination: dbo.Hospital_Admissions_Import
-- Confirm 13,266 imported rows before continuing.

-- 4. Create raw-text staging table
CREATE TABLE dbo.Hospital_Admissions_Staging
(
    Patient_ID VARCHAR(20),
    Admission_ID VARCHAR(20),
    Admission_Date VARCHAR(30),
    Department VARCHAR(100),
    Diagnosis VARCHAR(150),
    Age VARCHAR(20),
    Gender VARCHAR(20),
    Insurance_Type VARCHAR(50),
    Admission_Type VARCHAR(50),
    Length_of_Stay VARCHAR(20),
    Billing_Amount VARCHAR(30),
    Discharge_Status VARCHAR(100),
    Readmission_30_Days VARCHAR(10),
    Patient_Satisfaction VARCHAR(20)
);
GO

-- 5. Move typed import data into staging as text
INSERT INTO dbo.Hospital_Admissions_Staging
(
    Patient_ID, Admission_ID, Admission_Date, Department, Diagnosis,
    Age, Gender, Insurance_Type, Admission_Type, Length_of_Stay,
    Billing_Amount, Discharge_Status, Readmission_30_Days,
    Patient_Satisfaction
)
SELECT
    patient_id,
    admission_id,
    CONVERT(VARCHAR(30), admission_date, 23),
    department,
    diagnosis,
    CONVERT(VARCHAR(20), age),
    gender,
    insurance_type,
    admission_type,
    CONVERT(VARCHAR(20), length_of_stay_days),
    CONVERT(VARCHAR(30), billing_amount),
    discharge_status,
    CASE
        WHEN is_readmission_30d = 1 THEN 'TRUE'
        WHEN is_readmission_30d = 0 THEN 'FALSE'
        ELSE NULL
    END,
    CONVERT(VARCHAR(20), patient_satisfaction)
FROM dbo.Hospital_Admissions_Import;
GO

-- Staging verification
SELECT COUNT(*) AS Staging_Records
FROM dbo.Hospital_Admissions_Staging;

SELECT TOP (10) *
FROM dbo.Hospital_Admissions_Staging;

-- 6. Create cleaned analytical table
CREATE TABLE dbo.Hospital_Admissions_Clean
(
    Admission_ID NVARCHAR(50) PRIMARY KEY,
    Patient_ID NVARCHAR(50),
    Admission_Date DATE,
    Department NVARCHAR(50),
    Diagnosis NVARCHAR(100),
    Age TINYINT,
    Gender NVARCHAR(20),
    Insurance_Type NVARCHAR(50),
    Admission_Type NVARCHAR(50),
    Length_of_Stay TINYINT,
    Billing_Amount DECIMAL(12,2),
    Discharge_Status NVARCHAR(100),
    Readmission_30_Days BIT,
    Patient_Satisfaction DECIMAL(4,2)
);
GO

-- 7. Convert staging values and insert into the clean table
INSERT INTO dbo.Hospital_Admissions_Clean
(
    Admission_ID, Patient_ID, Admission_Date, Department, Diagnosis,
    Age, Gender, Insurance_Type, Admission_Type, Length_of_Stay,
    Billing_Amount, Discharge_Status, Readmission_30_Days,
    Patient_Satisfaction
)
SELECT
    Admission_ID,
    Patient_ID,
    TRY_CONVERT(DATE, Admission_Date, 23),
    Department,
    Diagnosis,
    CASE
        WHEN TRY_CONVERT(INT, Age) = 0 THEN NULL
        ELSE TRY_CONVERT(TINYINT, Age)
    END,
    Gender,
    Insurance_Type,
    Admission_Type,
    TRY_CONVERT(TINYINT, Length_of_Stay),
    TRY_CONVERT(DECIMAL(12,2), Billing_Amount),
    Discharge_Status,
    CASE
        WHEN UPPER(LTRIM(RTRIM(Readmission_30_Days))) = 'TRUE' THEN 1
        WHEN UPPER(LTRIM(RTRIM(Readmission_30_Days))) = 'FALSE' THEN 0
        ELSE NULL
    END,
    TRY_CONVERT(DECIMAL(4,2), NULLIF(LTRIM(RTRIM(Patient_Satisfaction)), ''))
FROM dbo.Hospital_Admissions_Staging;
GO

-- Cleaning decisions documented in the project:
-- Age = 0 (254 records) was changed to NULL, not deleted.
-- Blank Patient_Satisfaction (255 records) was preserved as NULL.
-- TRUE/FALSE readmission values were normalized to BIT 1/0.
-- Patient_ID repeats legitimately; Admission_ID is the admission-level key.
