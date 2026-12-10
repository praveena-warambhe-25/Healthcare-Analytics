# Healthcare Analytics: Hospital Operations, Financial Performance & Patient Outcomes

## Project Overview

This project analyzes hospital admission data to understand hospital operations, financial performance, patient outcomes, and readmission patterns.

The project follows an end-to-end data analytics workflow using **Microsoft Excel, Microsoft SQL Server, and Power BI**. It includes initial data inspection and preparation, SQL-based data validation and business analysis, and the development of interactive dashboards.

The analysis covers hospital admissions from **January 2024 to December 2025**.

## Project Objectives

- Analyze hospital admission trends and department performance.
- Evaluate hospital revenue and billing patterns.
- Understand patient demographics and admission characteristics.
- Investigate readmission rates across departments and admission types.
- Analyze patient satisfaction and discharge outcomes.
- Identify operational and financial patterns that can support data-driven decision-making.

## Dataset Information

The project uses a synthetic hospital admissions dataset containing **13,266 admission records** and **14 columns**.

| Attribute | Details |
|---|---|
| Total Records | 13,266 |
| Total Columns | 14 |
| Unique Patients | 8,436 |
| Departments | 10 |
| Date Range | January 2024 – December 2025 |
| Data Type | Synthetic healthcare data |

### Dataset Columns

- Admission_ID
- Patient_ID
- Admission_Date
- Department
- Diagnosis
- Age
- Gender
- Insurance_Type
- Admission_Type
- Length_of_Stay
- Billing_Amount
- Discharge_Status
- Readmission_30_Days
- Patient_Satisfaction

**Dataset source:** [Hospital Patient and Healthcare Analytics – GitHub Repository](https://github.com/Lakshmisundaramoorthy/Hospital-patient-and-healthcare-analytics)

**Original CSV file:** [hospital_admissions_data.csv](https://github.com/Lakshmisundaramoorthy/Hospital-patient-and-healthcare-analytics/blob/main/data/hospital_admissions_data.csv)

The dataset is synthetic and is used for educational and portfolio purposes. The original dataset and modified working copies are maintained locally and are **not included in this public repository**. The `Dataset` folder contains source information and attribution only.

`Patient_ID` identifies patients and can appear in multiple admission records because one patient may have more than one admission.

## Tools & Technologies

| Tool | Purpose |
|---|---|
| Microsoft Excel | Initial data inspection, data type review, and preparation |
| Microsoft SQL Server | Data import, validation, cleaning, and business analysis |
| SQL | Data transformation, aggregation, joins, and analytical queries |
| Power BI | Data modeling, DAX measures, and interactive dashboards |
| GitHub | Project version control and portfolio documentation |

## Technical Skills Demonstrated

- Data inspection and preparation
- Data type and format validation
- SQL Server database and table creation
- Data import and staging
- Data cleaning and transformation
- Data quality checks and reconciliation
- SQL aggregations, filtering, grouping, and joins
- Business analysis and KPI development
- Power BI data modeling
- DAX measures and calculated columns
- Interactive dashboard development
- Business insights and recommendations
- Project documentation

## 1. Excel – Data Inspection & Preparation

The project began with an initial inspection of the hospital admissions dataset in Microsoft Excel.

### Activities performed

- Reviewed the dataset structure and all 14 columns.
- Inspected date, numeric, text, and Boolean-style fields.
- Reviewed data formats and types.
- Made relevant format and data type adjustments.
- Prepared and saved the working dataset in Excel format.
- Exported the prepared data as CSV UTF-8 for the SQL Server import process.

The Excel stage focused on understanding and preparing the source data before carrying out detailed validation and analysis in SQL Server.

## 2. SQL Server – Data Import, Cleaning & Validation

The prepared dataset was imported into Microsoft SQL Server using SQL Server Management Studio (SSMS).

### Database and tables

**Database:** `Healthcare_Analytics`

The SQL workflow used separate tables for importing, staging, and maintaining the cleaned analytical dataset:

- `dbo.Hospital_Admissions_Import`
- `dbo.Hospital_Admissions_Staging`
- `dbo.Hospital_Admissions_Clean`

### Data preparation and cleaning

The SQL workflow included:

- Creating the database and required tables.
- Importing the source data into SQL Server.
- Preparing staging and clean tables.
- Converting fields into appropriate data types.
- Handling invalid or missing values.
- Validating admission and patient identifiers.
- Checking duplicate admission records.
- Reconciling record counts and key metrics.

### Important data quality decisions

- **Age:** 254 records contained an age value of zero. These values were treated as missing and converted to `NULL` because zero did not provide a reliable age for analysis.
- **Patient Satisfaction:** 255 records had missing satisfaction values. These were preserved as `NULL`.
- **Patient_ID:** Repeated patient IDs were retained because a patient can have multiple hospital admissions.
- **Admission_ID:** Duplicate admission IDs were checked; no duplicate records were found.

### Data validation results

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

## 3. SQL Server – Business Analysis

A total of **20 business analysis questions** were investigated using SQL queries.

The analysis covered the following areas:

1. Department-wise admission volume.
2. Department-wise billing and revenue.
3. Admission distribution by admission type.
4. Average length of stay by department.
5. Department-wise readmission analysis.
6. Average billing and billing per patient day.
7. Monthly admissions and revenue trends.
8. Patient satisfaction by department.
9. Diagnosis-wise admission and billing analysis.
10. Insurance type analysis.
11. Discharge outcome analysis.
12. Age group-wise admissions and revenue.
13. Gender-wise admission distribution.
14. Readmission rate by admission type.
15. Patient days by department.
16. Readmission burden relative to patient days.
17. Revenue per patient day by department.
18. Patient satisfaction and readmission comparison.
19. Year-over-year performance analysis.
20. Department revenue contribution analysis.

### Key SQL Findings

| Area | Key Finding |
|---|---|
| Admissions | General Medicine recorded the highest admissions with 2,089 records. |
| Department Revenue | Oncology generated the highest billing amount of approximately ₹23.84 Cr. |
| Admission Type | Emergency admissions accounted for 6,634 records. |
| Length of Stay | Oncology had the highest average stay at approximately 8.54 days. |
| Readmission Rate | Pulmonology had the highest department readmission rate at 11.88%. |
| Patient Satisfaction | Orthopedics recorded the highest average satisfaction score at approximately 3.80. |
| Insurance | Private insurance had the highest admission volume with 4,551 records. |
| Discharge Outcomes | Recovered cases accounted for approximately 89.45% of admissions. |
| Age Groups | The 36–50 age group recorded the highest admission volume. |
| Patient Days | Orthopedics recorded the highest patient days at 10,176. |
| Revenue per Patient Day | Oncology recorded the highest value at approximately ₹25,798.89. |
| Revenue Contribution | Oncology, Orthopedics, and Cardiology together contributed approximately 56.43% of total billing. |

### Year-over-Year Analysis

| Metric | 2024 | 2025 |
|---|---:|---:|
| Admissions | 6,665 | 6,601 |
| Total Billing | ₹56.84 Cr | ₹56.25 Cr |
| Readmissions | 672 | 734 |
| Readmission Rate | 10.08% | 11.12% |

The analysis showed a slight decrease in admissions and billing in 2025, while the readmission rate increased from 10.08% to 11.12%.

## 4. Power BI – Data Modeling & Dashboard Development

The cleaned SQL Server dataset was connected to Power BI for data modeling, KPI development, and dashboard creation.

### Data Modeling and DAX

The Power BI development included:

- Connecting Power BI to SQL Server.
- Importing the cleaned hospital admissions table.
- Verifying column data types.
- Creating DAX measures for key business metrics.
- Creating calculated columns for analytical grouping.
- Formatting currency, percentage, and numerical measures.
- Configuring slicers, filters, and interactive navigation.

### Key KPIs

| KPI | Value |
|---|---:|
| Total Admissions | 13,266 |
| Unique Patients | 8,436 |
| Total Billing | ₹113.09 Cr |
| Average Billing | ₹85,245.62 |
| Average Age | 42.62 years |
| Average Length of Stay | 4.57 days |
| Total Readmissions | 1,406 |
| Readmission Rate | 10.60% |
| Average Patient Satisfaction | 3.76 |

### Interactive Dashboards

The Power BI report contains four dashboard pages.

#### 1. Executive Overview

Provides a high-level summary of hospital performance.

Includes:
- Total admissions and revenue KPIs.
- Readmission rate and average length of stay.
- Patient satisfaction.
- Monthly admission and revenue trends.
- Discharge outcomes.
- Admission type analysis.

#### 2. Patient Analysis

Focuses on patient demographics, diagnoses, satisfaction, and readmissions.

Includes:
- Unique patient count and average age.
- Readmission KPIs.
- Admissions by age group and gender.
- Top diagnoses.
- Readmissions by admission type.
- Discharge outcomes.
- Patient satisfaction by department.

#### 3. Financial Analysis

Analyzes hospital billing and revenue distribution.

Includes:
- Total billing and average billing KPIs.
- Revenue per unique patient.
- Monthly revenue trends.
- Revenue by department.
- Revenue by insurance type.
- Revenue by admission type.
- Revenue by age group.

#### 4. Department Performance

Compares operational and financial performance across hospital departments.

Includes:
- Department-wise admissions.
- Department-wise revenue.
- Average length of stay.
- Readmission rate.
- Patient satisfaction.
- Average billing by department.

### Dashboard Interactivity

- Interactive slicers and filters.
- Synchronized slicers where appropriate.
- Clear filter buttons.
- Page navigation.
- Dynamic KPI cards and charts.
- Consistent visual formatting.

## 5. Key Business Insights

1. **Department performance:** General Medicine recorded the highest admission volume, while Oncology generated the highest billing amount.
2. **Length of stay:** Oncology had the highest average length of stay, indicating an area for further operational investigation.
3. **Readmissions:** Pulmonology recorded the highest department readmission rate.
4. **Revenue concentration:** Oncology, Orthopedics, and Cardiology together accounted for more than half of total billing.
5. **Patient satisfaction:** Orthopedics recorded the highest average satisfaction score, while Oncology recorded the lowest.
6. **Year-over-year performance:** The readmission rate increased in 2025 despite a slight decrease in admissions.
7. **Admission type:** Emergency admissions represented the largest admission category and showed a substantially higher recorded readmission rate than elective and referral admissions.

### Recommendations

- Investigate factors contributing to higher readmission rates in Pulmonology and Emergency admissions.
- Review operational processes and patient-care pathways in departments with longer average stays.
- Monitor department-level revenue and patient-day performance.
- Investigate patient satisfaction differences across departments.
- Monitor readmission trends over time and validate the underlying readmission data definition.
- Use consistent KPI tracking to support operational and financial decision-making.

## 6. Project Limitations

- The dataset is synthetic and does not represent actual hospital operations.
- Billing amount is used as a financial measure; it should not be interpreted as profit.
- Patient days are not equivalent to bed occupancy.
- Age values of zero were treated as missing because their meaning was unclear.
- Patient satisfaction contains 255 missing values.
- The recorded readmission indicator and its unusually high concentration among Emergency admissions should be validated before drawing clinical conclusions.
- The analysis is descriptive and does not establish causation or adjust for patient risk.
- The dataset covers two years and is not sufficient to establish long-term trends.

## 7. Project Folder Structure

The public repository is organized as follows:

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
│
└── README.md
```

The raw dataset and modified working copies are intentionally excluded from the public repository. The `Dataset/README.md` file provides the source link and attribution.

## 8. Conclusion

This project demonstrates an end-to-end healthcare analytics workflow, starting with data inspection and preparation in Excel, followed by data validation and business analysis in SQL Server, and concluding with interactive dashboard development in Power BI.

It demonstrates the application of data analytics tools to investigate hospital operations, financial performance, patient outcomes, and readmission patterns, while documenting important data quality considerations and analytical limitations.
