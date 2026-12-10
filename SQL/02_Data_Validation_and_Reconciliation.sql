/*
Healthcare Analytics - Data Validation and Reconciliation
Run after dbo.Hospital_Admissions_Clean has been populated.
Expected project baseline: 13,266 admissions; 8,436 unique patients.
*/
USE Healthcare_Analytics;
GO

-- 1. Overall row, identifier, age, satisfaction and readmission checks
SELECT
    COUNT(*) AS Total_Records,
    COUNT(DISTINCT Admission_ID) AS Unique_Admission_IDs,
    COUNT(DISTINCT Patient_ID) AS Unique_Patient_IDs,
    SUM(CASE WHEN Age IS NULL THEN 1 ELSE 0 END) AS Missing_Age,
    MIN(Age) AS Minimum_Age,
    MAX(Age) AS Maximum_Age,
    SUM(CASE WHEN Patient_Satisfaction IS NULL THEN 1 ELSE 0 END) AS Missing_Satisfaction,
    MIN(Patient_Satisfaction) AS Minimum_Satisfaction,
    MAX(Patient_Satisfaction) AS Maximum_Satisfaction,
    SUM(CASE WHEN Readmission_30_Days = 1 THEN 1 ELSE 0 END) AS Readmitted,
    SUM(CASE WHEN Readmission_30_Days = 0 THEN 1 ELSE 0 END) AS Not_Readmitted,
    SUM(CASE WHEN Readmission_30_Days IS NULL THEN 1 ELSE 0 END) AS Missing_Readmission
FROM dbo.Hospital_Admissions_Clean;

-- 2. Duplicate admission IDs (expected: no rows)
SELECT Admission_ID, COUNT(*) AS Duplicate_Count
FROM dbo.Hospital_Admissions_Clean
GROUP BY Admission_ID
HAVING COUNT(*) > 1;

-- 3. Date range, length of stay and billing checks
SELECT
    MIN(Admission_Date) AS First_Admission_Date,
    MAX(Admission_Date) AS Last_Admission_Date,
    MIN(Length_of_Stay) AS Minimum_LOS,
    MAX(Length_of_Stay) AS Maximum_LOS,
    AVG(CAST(Length_of_Stay AS DECIMAL(10,6))) AS Average_LOS,
    MIN(Billing_Amount) AS Minimum_Billing,
    MAX(Billing_Amount) AS Maximum_Billing,
    AVG(Billing_Amount) AS Average_Billing,
    SUM(Billing_Amount) AS Total_Billing
FROM dbo.Hospital_Admissions_Clean;

-- 4. NULL checks across all analytical columns
SELECT
    SUM(CASE WHEN Admission_ID IS NULL THEN 1 ELSE 0 END) AS Null_Admission_ID,
    SUM(CASE WHEN Patient_ID IS NULL THEN 1 ELSE 0 END) AS Null_Patient_ID,
    SUM(CASE WHEN Admission_Date IS NULL THEN 1 ELSE 0 END) AS Null_Admission_Date,
    SUM(CASE WHEN Department IS NULL THEN 1 ELSE 0 END) AS Null_Department,
    SUM(CASE WHEN Diagnosis IS NULL THEN 1 ELSE 0 END) AS Null_Diagnosis,
    SUM(CASE WHEN Age IS NULL THEN 1 ELSE 0 END) AS Null_Age,
    SUM(CASE WHEN Gender IS NULL THEN 1 ELSE 0 END) AS Null_Gender,
    SUM(CASE WHEN Insurance_Type IS NULL THEN 1 ELSE 0 END) AS Null_Insurance,
    SUM(CASE WHEN Admission_Type IS NULL THEN 1 ELSE 0 END) AS Null_Admission_Type,
    SUM(CASE WHEN Length_of_Stay IS NULL THEN 1 ELSE 0 END) AS Null_LOS,
    SUM(CASE WHEN Billing_Amount IS NULL THEN 1 ELSE 0 END) AS Null_Billing,
    SUM(CASE WHEN Discharge_Status IS NULL THEN 1 ELSE 0 END) AS Null_Discharge,
    SUM(CASE WHEN Readmission_30_Days IS NULL THEN 1 ELSE 0 END) AS Null_Readmission,
    SUM(CASE WHEN Patient_Satisfaction IS NULL THEN 1 ELSE 0 END) AS Null_Satisfaction
FROM dbo.Hospital_Admissions_Clean;

-- 5. Validate readmission counts by admission type
SELECT
    Admission_Type,
    COUNT(*) AS Total,
    SUM(CASE WHEN Readmission_30_Days = 1 THEN 1 ELSE 0 END) AS Readmitted,
    SUM(CASE WHEN Readmission_30_Days = 0 THEN 1 ELSE 0 END) AS Not_Readmitted,
    SUM(CASE WHEN Readmission_30_Days IS NULL THEN 1 ELSE 0 END) AS Missing
FROM dbo.Hospital_Admissions_Clean
GROUP BY Admission_Type
ORDER BY Admission_Type;

-- 6. Inspect distinct category values
SELECT DISTINCT Department FROM dbo.Hospital_Admissions_Clean ORDER BY Department;
SELECT DISTINCT Admission_Type FROM dbo.Hospital_Admissions_Clean ORDER BY Admission_Type;
SELECT DISTINCT Insurance_Type FROM dbo.Hospital_Admissions_Clean ORDER BY Insurance_Type;
SELECT DISTINCT Discharge_Status FROM dbo.Hospital_Admissions_Clean ORDER BY Discharge_Status;
SELECT DISTINCT Gender FROM dbo.Hospital_Admissions_Clean ORDER BY Gender;
SELECT DISTINCT Diagnosis FROM dbo.Hospital_Admissions_Clean ORDER BY Diagnosis;

-- 7. Check invalid numeric values
SELECT
    SUM(CASE WHEN Age < 0 THEN 1 ELSE 0 END) AS Negative_Age,
    SUM(CASE WHEN Length_of_Stay <= 0 THEN 1 ELSE 0 END) AS Invalid_LOS,
    SUM(CASE WHEN Billing_Amount <= 0 THEN 1 ELSE 0 END) AS Invalid_Billing,
    SUM(CASE WHEN Patient_Satisfaction < 1 OR Patient_Satisfaction > 5 THEN 1 ELSE 0 END)
        AS Out_Of_Range_Satisfaction
FROM dbo.Hospital_Admissions_Clean;

/* Expected validated baseline:
   Rows/admissions: 13,266; unique patients: 8,436; duplicate Admission_IDs: 0.
   Age NULLs: 254; non-NULL age range: 1-95.
   Satisfaction NULLs: 255; valid score range: 1-5.
   Readmitted: 1,406; not readmitted: 11,860; missing readmission: 0.
   Date range: 2024-01-01 to 2025-12-31; LOS: 1-19; average LOS: ~4.572441.
   Average billing: ~85,245.62; total billing: 1,130,868,407.37.
*/
