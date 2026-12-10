/*
Healthcare Analytics - 20 SQL Business Analysis Questions
Run after dbo.Hospital_Admissions_Clean has been populated.
Each numbered section addresses one business question from the project.
Source dataset is synthetic; findings are descriptive, not clinical conclusions.
*/
USE Healthcare_Analytics;
GO

-- QUESTION 1
SELECT Department, COUNT(Admission_ID) AS Admissions
FROM dbo.Hospital_Admissions_Clean
GROUP BY Department
ORDER BY Admissions DESC;

-- QUESTION 2
SELECT
    Department,
    COUNT(Admission_ID) AS Admissions,
    SUM(Billing_Amount) AS Total_Revenue,
    AVG(Billing_Amount) AS Average_Billing
FROM dbo.Hospital_Admissions_Clean
GROUP BY Department
ORDER BY Total_Revenue DESC;

-- QUESTION 3
SELECT
    Admission_Type,
    COUNT(Admission_ID) AS Admissions,
    SUM(Billing_Amount) AS Total_Revenue,
    AVG(Billing_Amount) AS Average_Billing
FROM dbo.Hospital_Admissions_Clean
GROUP BY Admission_Type
ORDER BY Admissions DESC;

-- QUESTION 4
SELECT
    Department,
    COUNT(Admission_ID) AS Admissions,
    AVG(CAST(Length_of_Stay AS DECIMAL(10,2))) AS Average_Stay,
    MAX(Length_of_Stay) AS Maximum_Stay
FROM dbo.Hospital_Admissions_Clean
GROUP BY Department
ORDER BY Average_Stay DESC;

-- QUESTION 5
SELECT
    Department,
    COUNT(Admission_ID) AS Admissions,
    SUM(CAST(Readmission_30_Days AS INT)) AS Readmissions,
    CAST(SUM(CAST(Readmission_30_Days AS INT)) * 100.0 /
         COUNT(Admission_ID) AS DECIMAL(10,2)) AS Readmission_Rate
FROM dbo.Hospital_Admissions_Clean
GROUP BY Department
ORDER BY Readmission_Rate DESC;

-- QUESTION 6
SELECT
    Department,
    COUNT(Admission_ID) AS Admissions,
    AVG(Billing_Amount) AS Average_Billing,
    AVG(CAST(Length_of_Stay AS DECIMAL(10,2))) AS Average_Stay,
    AVG(Billing_Amount / NULLIF(Length_of_Stay, 0)) AS Average_Billing_Per_Day
FROM dbo.Hospital_Admissions_Clean
GROUP BY Department
ORDER BY Average_Billing DESC;

-- QUESTION 7
SELECT
    YEAR(Admission_Date) AS Admission_Year,
    MONTH(Admission_Date) AS Admission_Month,
    COUNT(Admission_ID) AS Admissions,
    SUM(Billing_Amount) AS Total_Revenue
FROM dbo.Hospital_Admissions_Clean
GROUP BY YEAR(Admission_Date), MONTH(Admission_Date)
ORDER BY Admission_Year, Admission_Month;

-- QUESTION 8
SELECT
    Department,
    COUNT(Admission_ID) AS Admissions,
    COUNT(Patient_Satisfaction) AS Satisfaction_Responses,
    AVG(Patient_Satisfaction) AS Average_Satisfaction,
    MIN(Patient_Satisfaction) AS Minimum_Satisfaction,
    MAX(Patient_Satisfaction) AS Maximum_Satisfaction
FROM dbo.Hospital_Admissions_Clean
GROUP BY Department
ORDER BY Average_Satisfaction DESC;

-- QUESTION 9
SELECT
    Diagnosis,
    COUNT(Admission_ID) AS Admissions,
    SUM(Billing_Amount) AS Total_Revenue,
    AVG(Billing_Amount) AS Average_Billing
FROM dbo.Hospital_Admissions_Clean
GROUP BY Diagnosis
ORDER BY Admissions DESC;

-- QUESTION 10
SELECT
    Insurance_Type,
    COUNT(Admission_ID) AS Admissions,
    SUM(Billing_Amount) AS Total_Revenue,
    AVG(Billing_Amount) AS Average_Billing,
    COUNT(Admission_ID) * 100.0 /
        SUM(COUNT(Admission_ID)) OVER () AS Admission_Percentage
FROM dbo.Hospital_Admissions_Clean
GROUP BY Insurance_Type
ORDER BY Admissions DESC;

-- QUESTION 11
SELECT
    Discharge_Status,
    COUNT(Admission_ID) AS Admissions,
    COUNT(Admission_ID) * 100.0 /
        SUM(COUNT(Admission_ID)) OVER () AS Admission_Percentage,
    AVG(Billing_Amount) AS Average_Billing,
    AVG(CAST(Length_of_Stay AS DECIMAL(10,2))) AS Average_Stay
FROM dbo.Hospital_Admissions_Clean
GROUP BY Discharge_Status
ORDER BY Admissions DESC;

-- QUESTION 12
SELECT
    CASE
         WHEN Age BETWEEN 1 AND 18 THEN '01-18'
         WHEN Age BETWEEN 19 AND 35 THEN '19-35'
         WHEN Age BETWEEN 36 AND 50 THEN '36-50'
         WHEN Age BETWEEN 51 AND 65 THEN '51-65'
         WHEN Age > 65 THEN 'Above 65'
    END AS Age_Group,
    COUNT(Admission_ID) AS Admissions,
    AVG(Billing_Amount) AS Average_Billing,
    SUM(Billing_Amount) AS Total_Revenue,
    AVG(CAST(Length_of_Stay AS DECIMAL(10,2))) AS Average_Stay
FROM dbo.Hospital_Admissions_Clean
WHERE Age IS NOT NULL
GROUP BY
    CASE
         WHEN Age BETWEEN 1 AND 18 THEN '01-18'
         WHEN Age BETWEEN 19 AND 35 THEN '19-35'
         WHEN Age BETWEEN 36 AND 50 THEN '36-50'
         WHEN Age BETWEEN 51 AND 65 THEN '51-65'
         WHEN Age > 65 THEN 'Above 65'
    END
ORDER BY MIN(Age);

-- QUESTION 13
SELECT
    Gender,
    COUNT(Admission_ID) AS Admissions,
    SUM(Billing_Amount) AS Total_Revenue,
    AVG(Billing_Amount) AS Average_Billing,
    AVG(CAST(Length_of_Stay AS DECIMAL(10,2))) AS Average_LOS
FROM dbo.Hospital_Admissions_Clean
GROUP BY Gender
ORDER BY Admissions DESC;

-- QUESTION 14
SELECT
    Admission_Type,
    COUNT(Admission_ID) AS Admissions,
    SUM(CAST(Readmission_30_Days AS INT)) AS Readmissions,
    CAST(SUM(CAST(Readmission_30_Days AS INT)) * 100.0 /
         COUNT(Admission_ID) AS DECIMAL(10,2)) AS Readmission_Rate,




    AVG(Billing_Amount) AS Average_Billing
FROM dbo.Hospital_Admissions_Clean
GROUP BY Admission_Type
ORDER BY Readmission_Rate DESC;

SELECT
    Admission_Type,
    COUNT(*) AS Total,
    SUM(CASE WHEN Readmission_30_Days = 1 THEN 1 ELSE 0 END) AS Readmitted,
    SUM(CASE WHEN Readmission_30_Days = 0 THEN 1 ELSE 0 END) AS Not_Readmitted,
    SUM(CASE WHEN Readmission_30_Days IS NULL THEN 1 ELSE 0 END) AS Missing
FROM dbo.Hospital_Admissions_Clean
GROUP BY Admission_Type;

-- QUESTION 15
SELECT
    Department,
    COUNT(Admission_ID) AS Admissions,
    SUM(Length_of_Stay) AS Total_Patient_Days,
    AVG(CAST(Length_of_Stay AS DECIMAL(10,2))) AS Average_LOS,
    SUM(Length_of_Stay) * 100.0 /
        SUM(SUM(Length_of_Stay)) OVER () AS Patient_Day_Percentage
FROM dbo.Hospital_Admissions_Clean
GROUP BY Department
ORDER BY Total_Patient_Days DESC;

-- QUESTION 16
SELECT
    Department,
    COUNT(Admission_ID) AS Total_Admissions,
    SUM(CAST(Readmission_30_Days AS INT)) AS Total_Readmissions,
    SUM(Length_of_Stay) AS Total_Patient_Days,
    CAST(SUM(CAST(Readmission_30_Days AS INT)) * 100.0 /
         COUNT(Admission_ID) AS DECIMAL(10,2)) AS Readmission_Rate,
    CAST(SUM(CAST(Readmission_30_Days AS INT)) * 100.0 /
         NULLIF(SUM(Length_of_Stay), 0)
         AS DECIMAL(10,2)) AS Readmissions_Per_100_Patient_Days
FROM dbo.Hospital_Admissions_Clean
GROUP BY Department
ORDER BY Readmission_Rate DESC;

-- QUESTION 17
SELECT
    Department,
    COUNT(Admission_ID) AS Total_Admissions,
    SUM(Billing_Amount) AS Total_Revenue,
    SUM(Length_of_Stay) AS Total_Patient_Days,
    CAST(SUM(Billing_Amount) /
         NULLIF(SUM(Length_of_Stay), 0) AS DECIMAL(12,2))
         AS Revenue_Per_Patient_Day
FROM dbo.Hospital_Admissions_Clean
GROUP BY Department
ORDER BY Revenue_Per_Patient_Day DESC;

-- QUESTION 18
SELECT
    Department,
    COUNT(Admission_ID) AS Total_Admissions,
    CAST(AVG(Patient_Satisfaction) AS DECIMAL(10,2)) AS Average_Satisfaction,
    SUM(CAST(Readmission_30_Days AS INT)) AS Total_Readmissions,
    CAST(SUM(CAST(Readmission_30_Days AS INT)) * 100.0 /
         COUNT(Admission_ID) AS DECIMAL(10,2)) AS Readmission_Rate
FROM dbo.Hospital_Admissions_Clean
GROUP BY Department
ORDER BY Average_Satisfaction ASC;

-- QUESTION 19
SELECT
    YEAR(Admission_Date) AS Admission_Year,
    COUNT(Admission_ID) AS Total_Admissions,
    SUM(Billing_Amount) AS Total_Revenue,
    AVG(Billing_Amount) AS Average_Billing,
    AVG(CAST(Length_of_Stay AS DECIMAL(10,2))) AS Average_Length_of_Stay,
    SUM(CAST(Readmission_30_Days AS INT)) AS Total_Readmissions,
    CAST(SUM(CAST(Readmission_30_Days AS INT)) * 100.0 /
         COUNT(Admission_ID) AS DECIMAL(10,2)) AS Readmission_Rate
FROM dbo.Hospital_Admissions_Clean
GROUP BY YEAR(Admission_Date)
ORDER BY Admission_Year;

-- QUESTION 20
WITH DepartmentRevenue AS
(
    SELECT
        Department,
        SUM(Billing_Amount) AS Department_Revenue
    FROM dbo.Hospital_Admissions_Clean
    GROUP BY Department
)
SELECT
    Department,
    Department_Revenue,
    CAST(
        Department_Revenue * 100.0 /
        SUM(Department_Revenue) OVER ()
        AS DECIMAL(10,2)
    ) AS Revenue_Contribution_Percentage
FROM DepartmentRevenue
ORDER BY Department_Revenue DESC;
