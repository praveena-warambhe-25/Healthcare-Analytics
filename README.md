# Healthcare Analytics: Hospital Operations, Financial Performance & Patient Outcomes

## Project Overview

This project analyzes hospital admission data to evaluate operational efficiency, financial performance, patient demographics, clinical outcomes, and patient satisfaction.

Using **Microsoft Excel** for initial data inspection and preparation, **Microsoft SQL Server** for data validation and business analysis, and **Power BI** for interactive visualization, the project transforms hospital admission records into meaningful insights that can support data-driven decision-making.

The analysis covers **13,266 hospital admissions across 10 departments** from January 2024 to December 2025.

### Project Objectives

- Analyze hospital admission trends and patient demographics.
- Evaluate department-wise performance and resource utilization.
- Understand hospital revenue, billing patterns, and insurance contributions.
- Examine readmission rates and patient discharge outcomes.
- Evaluate patient satisfaction across departments.
- Build interactive dashboards to communicate key findings.
- Translate analytical findings into meaningful business insights and recommendations.

## Dataset Information

The project uses a synthetic hospital admissions dataset containing **13,266 admission records and 14 columns**.

- **Time Period:** January 2024 – December 2025
- **Total Records:** 13,266
- **Unique Patients:** 8,436
- **Departments:** 10
- **Data Format Used:** CSV UTF-8 for SQL Server import; Excel workbook for initial preparation

### Dataset Source & Attribution

The dataset was obtained from the following public GitHub repository:

- **Source Repository:** [Hospital Patient and Healthcare Analytics](https://github.com/Lakshmisundaramoorthy/Hospital-patient-and-healthcare-analytics)
- **Original Dataset:** [hospital_admissions_data.csv](https://github.com/Lakshmisundaramoorthy/Hospital-patient-and-healthcare-analytics/blob/main/data/hospital_admissions_data.csv)

The source repository describes the dataset as synthetic. It is used in this project for educational, analytical, and portfolio demonstration purposes.

The original dataset and modified working copies are maintained locally and are **intentionally not included in this public repository**. The `Dataset` folder contains a README with source information and attribution only.

### Dataset Columns

| Column Name | Description |
|---|---|
| Admission_ID | Unique hospital admission identifier |
| Patient_ID | Patient identifier; may appear in multiple admission records |
| Admission_Date | Date of hospital admission |
| Department | Hospital department handling the admission |
| Diagnosis | Patient's medical diagnosis |
| Age | Patient's age in years |
| Gender | Patient gender |
| Insurance_Type | Patient's insurance category |
| Admission_Type | Emergency, Elective, or Referral |
| Length_of_Stay | Number of days the patient stayed in hospital |
| Billing_Amount | Total billing amount for the admission |
| Discharge_Status | Patient's discharge outcome |
| Readmission_30_Days | Indicates whether the patient was readmitted within 30 days |
| Patient_Satisfaction | Patient satisfaction score (1–5) |

**Identifier note:** `Admission_ID` uniquely identifies an admission. `Patient_ID` identifies a patient and can repeat when the same patient has multiple admissions.

## Tools & Technologies

| Tool / Technology | Purpose |
|---|---|
| Microsoft Excel | Initial dataset inspection, data preparation, and formatting |
| Microsoft SQL Server | Data storage, validation, querying, and business analysis |
| SQL Server Management Studio (SSMS) | Database creation, data import, table management, and SQL query execution |
| Microsoft Power BI | Data modeling and interactive dashboard development |
| Power Query | Data preparation and transformation in Power BI |
| DAX | Creating calculated columns, analytical measures, and KPIs |
| GitHub | Project version control, source attribution, and portfolio documentation |

## Technical Skills Demonstrated

### Excel

- Dataset inspection and structural analysis
- Data type and format verification
- Date, numeric, text, and Boolean-style field review
- Data preparation for database import
- Excel workbook preparation
- CSV UTF-8 export for SQL Server import

### SQL

- Database and table creation
- Data import and schema validation
- Staging and clean table preparation
- Data quality checks and duplicate detection
- Data type conversion and missing-value handling
- Aggregate functions and conditional logic
- GROUP BY, ORDER BY, CASE WHEN, and subqueries
- Common Table Expressions (CTEs)
- Window functions and date functions
- Business analysis using SQL queries
- KPI calculation and interpretation

### Power BI

- SQL Server data connection and data import
- Data modeling and relationship management
- Power Query data preparation
- DAX measures and calculated columns
- KPI cards and interactive visualizations
- Slicer synchronization and filter management
- Bookmarks and reset-filter buttons
- Page navigation and dashboard design
- Currency, percentage, and numerical formatting

### Analytical & Business Skills

- Exploratory data analysis
- Healthcare operational analysis
- Financial and revenue analysis
- Patient demographic analysis
- Readmission and patient outcome analysis
- Resource utilization analysis
- KPI development and interpretation
- Translating analytical findings into business insights
- Data storytelling and dashboard presentation

## Excel Data Inspection & Preparation

The project began with an initial inspection and preparation of the hospital admissions dataset using Microsoft Excel.

### Activities Performed in Excel

1. **Dataset Inspection**
   - Opened and examined the original hospital admissions dataset.
   - Reviewed the dataset structure, column headers, and sample records.
   - Identified the 14 available columns.

2. **Data Type Verification**
   - Reviewed the data types of individual columns.
   - Checked date, numeric, text, and Boolean-style fields.
   - Adjusted relevant column formats and data types to support subsequent analysis.

3. **Data Preparation**
   - Prepared the Excel workbook for the database workflow.
   - Saved the prepared dataset in Excel workbook format (`.xlsx`).

4. **Preparation for SQL Analysis**
   - Exported the prepared workbook data as CSV UTF-8.
   - Used the CSV file for import into Microsoft SQL Server through SQL Server Management Studio (SSMS).
   - Continued with detailed data validation and business analysis using SQL.

### Outcome

The Excel preparation stage provided an initial understanding of the dataset, helped review its structure and formats, and prepared the data for the SQL Server import and analysis process.

## SQL Server – Data Import, Cleaning & Validation

After the initial Excel preparation, the dataset was imported into Microsoft SQL Server using SQL Server Management Studio.

### Database Setup

- **Database:** `Healthcare_Analytics`
- **Import Table:** `dbo.Hospital_Admissions_Import`
- **Staging Table:** `dbo.Hospital_Admissions_Staging`
- **Clean Table:** `dbo.Hospital_Admissions_Clean`

### Data Preparation & Cleaning Activities

- Created the Healthcare Analytics database.
- Created the required import, staging, and clean tables.
- Imported the prepared CSV UTF-8 dataset using SSMS Import Flat File.
- Reviewed the table schema and verified column data types.
- Used data type conversions to prepare fields for analysis.
- Handled invalid and missing values where appropriate.
- Validated admission and patient identifiers.
- Checked for duplicate admission records.
- Reconciled record counts and key analytical metrics.

### Important Data Quality Decisions

- **Age:** 254 records contained an age value of zero. These values were treated as missing and converted to `NULL` because zero did not provide a reliable age for analysis.
- **Patient Satisfaction:** 255 records had missing satisfaction values. These were preserved as `NULL` rather than assigning an assumed score.
- **Patient_ID:** Repeated patient IDs were retained because a patient can have multiple hospital admissions.
- **Admission_ID:** Duplicate admission IDs were checked; no duplicate records were found.
- **Readmission_30_Days:** The readmission indicator was prepared and validated for analytical use.

### Data Validation Results

| Validation Metric | Result |
|---|---:|
| Total Admissions | 13,266 |
| Unique Admission IDs | 13,266 |
| Unique Patients | 8,436 |
| Age Values Equal to Zero in Source | 254 |
| Missing Patient Satisfaction Values | 255 |
| Valid Patient Satisfaction Responses | 13,011 |
| Duplicate Admission IDs | 0 |
| Average Length of Stay | 4.57 days |
| Average Billing Amount | ₹85,245.62 |
| Total Billing Amount | ₹113.09 Cr |
| Readmissions | 1,406 |

The validation process established a consistent analytical table for subsequent SQL analysis and Power BI reporting.

## SQL Business Analysis – 20 Business Questions

After data validation, SQL Server was used to investigate **20 business questions** covering hospital operations, patient outcomes, financial performance, resource utilization, and department-level performance.

The analysis used aggregation, conditional logic, grouping, subqueries, Common Table Expressions (CTEs), window functions, and date functions.

### Business Questions Investigated

**Department Performance**

1. Which departments have the highest admission volume?
2. Which departments generate the highest billing revenue?
3. How do admission types compare by volume and billing?
4. Which departments have the longest and shortest stays?
5. Which departments have the highest 30-day readmission rates?
6. What are average billing and average billing per admission-day by department?
7. How do monthly admissions and revenue change over time?
8. How does patient satisfaction vary by department?

**Patient and Financial Analysis**

9. Which diagnoses have the highest admission volume?
10. How do insurance categories compare by admissions and revenue?
11. What are the recorded discharge outcomes?
12. How do admissions and billing vary by age group?
13. How do admissions, revenue, and length of stay differ by gender?

**Readmission and Resource Utilization**

14. How do 30-day readmission rates differ by admission type?
15. Which departments use the most patient-days?
16. Which departments have the highest readmission burden relative to patient-days?
17. Which departments generate the highest revenue per patient-day?
18. How do patient satisfaction and readmission rates compare by department?

**Overall Hospital Performance**

19. How did overall hospital performance change between 2024 and 2025?
20. Which departments contribute the most to total hospital revenue?

### Key SQL Findings

- General Medicine recorded the highest admission volume with **2,089 admissions**.
- Oncology generated the highest department revenue at approximately **₹23.84 Cr**.
- Emergency admissions represented approximately **50.01% of all admissions**.
- Oncology recorded the longest average stay at **8.54 days**.
- Pulmonology had the highest department readmission rate at **11.88%**.
- Orthopedics recorded the highest patient satisfaction score at approximately **3.80/5**.
- The 36–50 age group had the highest admission volume and total revenue.
- Orthopedics accounted for the highest patient-day utilization at **10,176 patient-days**.
- Oncology had the highest revenue per patient-day at **₹25,798.89**.
- The top three revenue-generating departments—Oncology, Orthopedics, and Cardiology—contributed **56.43% of total hospital revenue**.

### Year-over-Year Analysis

A comparison of 2024 and 2025 revealed:

| Metric | 2024 | 2025 |
|---|---:|---:|
| Admissions | 6,665 | 6,601 |
| Revenue | ₹56.84 Cr | ₹56.25 Cr |
| Average Length of Stay | 4.58 days | 4.57 days |
| Readmissions | 672 | 734 |
| Readmission Rate | 10.08% | 11.12% |

The readmission rate increased by approximately **1.04 percentage points**, while admissions and revenue decreased slightly.

### Business Value

The SQL analysis helped identify:

- Departments with high admission workloads.
- Departments contributing significantly to hospital revenue.
- Differences in billing and length of stay.
- Patient satisfaction patterns.
- Readmission trends requiring further investigation.
- Resource utilization patterns based on patient-days.
- Changes in hospital performance between 2024 and 2025.

These findings provide a foundation for operational planning, financial monitoring, and further investigation of patient outcomes.

## Power BI Data Modeling & Dashboard Development

The validated hospital admissions dataset was imported from SQL Server into Power BI to develop a four-page interactive dashboard covering hospital operations, patient demographics, financial performance, and department-level outcomes.

### Data Modeling & DAX

- Connected Power BI to the SQL Server database.
- Imported the `Hospital_Admissions_Clean` table.
- Verified column data types and prepared the data for reporting.
- Created DAX measures for:
  - Total Admissions
  - Unique Patients
  - Total Billing
  - Average Billing
  - Average Length of Stay
  - Average Patient Satisfaction
  - Readmissions
  - Non-Readmissions
  - Readmission Rate
- Created calculated columns for Age Group, Month Year, Month Year Sort, and Readmission Status.
- Developed additional KPI measures for Average Age, Total Revenue in Crores, Revenue per Patient, and Total Departments.
- Applied appropriate currency, percentage, and decimal formatting to improve readability.

### Dashboard 1: Executive Overview

Provides a high-level view of hospital performance across the 2024–2025 period.

**Key Performance Indicators:**

- Total Admissions: 13,266
- Total Revenue: ₹113.09 Cr
- 30-Day Readmission Rate: 10.60%
- Average Length of Stay: 4.57 days
- Average Patient Satisfaction: 3.76 / 5

**Visualizations:**

- Monthly Admission Trend (2024–2025)
- Discharge Outcomes Distribution
- Monthly Revenue Trend (2024–2025)
- Admissions by Type

**Filters:** Admission Date Range, Admission Type, Department, and Insurance Type.

### Dashboard 2: Patient Analysis

Focuses on patient demographics, clinical outcomes, readmissions, and satisfaction.

**Key Performance Indicators:**

- Unique Patients: 8,436
- Average Age: 42.62 years
- 30-Day Readmissions: 1,406
- Average Patient Satisfaction: 3.76 / 5

**Visualizations:**

- Admissions by Age Group
- Admissions by Gender
- Top 10 Diagnoses by Admissions
- Readmissions by Admission Type
- Patient Discharge Outcomes
- Average Patient Satisfaction by Department

**Filters:** Admission Date Range, Admission Type, Department, Age Group, Discharge Status, Gender, and Diagnosis.

### Dashboard 3: Financial Analysis

Evaluates hospital revenue, billing performance, and revenue contribution across departments, insurance categories, admission types, and age groups.

**Key Performance Indicators:**

- Total Revenue: ₹113.09 Cr
- Total Admissions: 13,266
- Average Billing per Admission: ₹85,245.62
- Unique Patients: 8,436
- Revenue per Patient: ₹1,34,052.68

**Visualizations:**

- Monthly Hospital Revenue Trend
- Revenue Contribution by Department
- Revenue Contribution by Insurance Type
- Revenue by Admission Type
- Revenue Contribution by Age Group

**Filters:** Admission Date Range, Admission Type, Department, and Insurance Type.

### Dashboard 4: Department Performance

Compares departments based on admission volume, revenue generation, length of stay, readmissions, patient satisfaction, and billing.

**Key Performance Indicators:**

- Total Departments: 10
- Total Admissions: 13,266
- Total Revenue: ₹113.09 Cr
- Average Length of Stay: 4.57 days
- 30-Day Readmission Rate: 10.60%

**Visualizations:**

- Admissions by Department
- Revenue by Department
- Average Length of Stay by Department
- 30-Day Readmission Rate by Department
- Average Patient Satisfaction by Department
- Average Billing by Department

**Filters:** Admission Date Range, Admission Type, Department, and Insurance Type.

### Dashboard Interactivity & Navigation

- Added slicers to enable interactive filtering across relevant dashboard pages.
- Used synchronized filters for Admission Date Range and Department where appropriate.
- Configured relevant shared filters for Admission Type and Insurance Type.
- Added additional patient-specific filters to the Patient Analysis page.
- Implemented Clear All Filters buttons using bookmarks to reset selected filters.
- Added a page navigator with icons to move between the four dashboard pages.
- Used KPI cards, trend charts, bar charts, and doughnut charts to present information clearly.
- Applied consistent formatting, titles, and visual design across the dashboard.

### Power BI Project Outcome

Developed a four-page interactive Power BI dashboard that brings together hospital operational, financial, demographic, and department-level analysis. The dashboard enables users to explore admission trends, revenue distribution, patient outcomes, readmission patterns, and department performance through interactive filters and visual reports.

## Key Business Insights & Recommendations

The analysis of 13,266 hospital admission records revealed several insights related to hospital operations, financial performance, patient outcomes, and resource utilization.

### 1. Hospital Admission Patterns

**Key Findings:**

- General Medicine recorded the highest number of admissions, with 2,089.
- Emergency admissions accounted for 6,634 records, approximately 50.01% of total admissions.
- The 36–50 age group recorded the highest admission volume, with 3,311 admissions.

**Business Recommendations:**

- Review staffing and resource allocation in departments with high admission volumes.
- Evaluate emergency admission patterns to identify opportunities for improving patient flow.
- Use age-group trends to support demand planning and resource allocation.

### 2. Department Revenue Performance

**Key Findings:**

- Oncology generated the highest department revenue at approximately ₹23.84 Cr.
- Orthopedics generated approximately ₹20.84 Cr.
- Cardiology generated approximately ₹19.13 Cr.
- These three departments contributed approximately 56.43% of total hospital revenue.

**Business Recommendations:**

- Monitor revenue concentration across departments.
- Evaluate department-level operating costs alongside revenue before making resource or investment decisions.
- Investigate the factors contributing to higher revenue in Oncology, Orthopedics, and Cardiology.

### 3. Length of Stay & Resource Utilization

**Key Findings:**

- Oncology recorded the highest average length of stay at approximately 8.54 days.
- Orthopedics accounted for the highest number of patient-days, with 10,176 days.
- Overall average length of stay was approximately 4.57 days.

**Business Recommendations:**

- Review longer hospital stays to understand resource utilization patterns.
- Monitor bed occupancy and patient-day distribution across departments.
- Investigate opportunities to improve discharge planning and operational efficiency without compromising patient care.

### 4. Readmission Analysis

**Key Findings:**

- Overall 30-day readmission rate was approximately 10.60%.
- Pulmonology recorded the highest department-level readmission rate at approximately 11.88%.
- Emergency admissions accounted for approximately 95.59% of all recorded readmissions.
- The overall readmission rate increased from 10.08% in 2024 to 11.12% in 2025.

**Business Recommendations:**

- Investigate factors associated with higher readmission rates.
- Review discharge planning and post-discharge follow-up processes.
- Examine emergency admission records more closely to understand the observed readmission pattern.
- Monitor readmission trends over time and across departments.

### 5. Patient Satisfaction

**Key Findings:**

- Overall average patient satisfaction was approximately 3.76 out of 5.
- Orthopedics recorded the highest average satisfaction at approximately 3.80.
- Oncology recorded the lowest average satisfaction at approximately 3.70.

**Business Recommendations:**

- Investigate factors influencing patient satisfaction across departments.
- Review patient feedback and service processes in departments with comparatively lower scores.
- Monitor satisfaction trends alongside operational performance indicators.

### 6. Year-over-Year Hospital Performance

**Key Findings:**

| Metric | 2024 | 2025 |
|---|---:|---:|
| Admissions | 6,665 | 6,601 |
| Revenue | ₹56.84 Cr | ₹56.25 Cr |
| Average Length of Stay | 4.58 days | 4.57 days |
| Readmissions | 672 | 734 |
| Readmission Rate | 10.08% | 11.12% |

- Admissions and revenue declined slightly in 2025 compared with 2024.
- Average length of stay remained relatively stable.
- Readmissions increased, and the readmission rate rose by approximately 1.04 percentage points.

**Business Recommendations:**

- Monitor admission and revenue trends to understand changes in hospital demand.
- Investigate the increase in readmissions during 2025.
- Track operational and patient-outcome KPIs regularly to identify emerging patterns.

### Overall Business Value

This project demonstrates how Excel, SQL Server, and Power BI can be used together to convert hospital admission data into analytical insights. The findings can support hospital administrators in monitoring operational performance, understanding revenue distribution, evaluating resource utilization, and identifying areas that may require further investigation.

*Note: These findings are based on the available synthetic dataset. Observed relationships indicate areas for investigation and should not be interpreted as evidence of clinical causation.*

## Project Limitations

- The dataset is synthetic and does not represent actual hospital operations.
- Billing amount is used as a financial measure; it should not be interpreted as profit.
- Patient-days are not equivalent to bed occupancy.
- Age values of zero were treated as missing because their meaning was unclear.
- Patient satisfaction contains 255 missing values.
- The recorded readmission indicator, particularly its concentration among Emergency admissions, should be validated before drawing clinical conclusions.
- The analysis is descriptive and does not establish causation or adjust for patient risk.
- The dataset covers two years and is not sufficient to establish long-term trends.

## Project Folder Structure

The public repository is organized into separate folders for dataset source information, SQL scripts, Power BI dashboards, and project documentation.

```text
Healthcare-Analytics/
│
├── Dataset/
│   └── README.md
│
├── SQL/
│   ├── 01_Database_Setup_Import_and_Cleaning.sql
│   ├── 02_Data_Validation_and_Reconciliation.sql
│   ├── 03_Twenty_Business_Analysis_Questions.sql
│   └── README.md
│
├── PowerBI/
│   ├── healthcare_analytics.pbix
│   └── healthcare_analytics_dashboard.pdf
│
├── Documentation/
│   ├── Healthcare_Analytics_End_to_End_Project_Documentation.pdf
│   ├── Healthcare_Analytics_SQL_Project_Detailed_Guide.pdf
│   └── Healthcare_Analytics_SQL_Project_Full_Scripts.pdf
│
└── README.md
```

### Folder Description

- **Dataset:** Contains `README.md` with dataset source information and attribution. The raw dataset and modified working copies are maintained locally and are not included in the public repository.
- **SQL:** Contains SQL scripts for database setup, import and cleaning, data validation, reconciliation, and the 20 business analysis questions.
- **PowerBI:** Contains the interactive Power BI report (`.pbix`) and its PDF export.
- **Documentation:** Contains the detailed end-to-end project documentation and SQL project guides.
- **README.md:** Provides an overview of the project, workflow, tools, analysis, and key findings.

