# Hospital Readmission & Quality Performance Dashboard Using CMS FY2026 HRRP Data

## Project Overview

This project analyzes hospital readmission performance using the **CMS FY2026 Hospital Readmissions Reduction Program (HRRP)** dataset. The goal is to help healthcare stakeholders identify high-risk hospitals, states, and readmission measures that require quality improvement attention.

The project includes **Python data cleaning**, **SQL business insight queries**, and **Tableau dashboards** to support KPI reporting, readmission risk analysis, geographic analysis, hospital prioritization, and stakeholder recommendations.

---

## Business Problem

Hospital readmissions create major challenges for healthcare organizations, including higher costs, lower patient satisfaction, quality reporting concerns, and potential Medicare payment reductions. Healthcare leaders need a clear way to identify:

- Which hospitals are performing worse than expected
- Which states show higher readmission risk
- Which medical conditions create the largest readmission burden
- Which hospital-condition combinations should be prioritized for intervention
- Where quality improvement resources should be focused first

This dashboard provides a data-driven approach to support readmission reduction and healthcare quality improvement decisions.

---

## Dataset

**Dataset Name:** FY 2026 Hospital Readmissions Reduction Program Hospital Data  
**Source:** Centers for Medicare & Medicaid Services (CMS) Provider Data Catalog  
**Topic:** Hospital-level readmission performance  
**Reporting Period:** 07/01/2021 to 06/30/2024  

### Dataset Fields Used

Key fields used in this project include:

- Facility ID
- Facility Name
- State
- Measure Name
- Measure Short
- Number of Discharges
- Number of Readmissions
- Excess Readmission Ratio
- Predicted Readmission Rate
- Expected Readmission Rate
- Readmission Rate Gap
- Priority Category
- Estimated Excess Readmissions

---

## Tools Used

- **Python / Google Colab** — data cleaning and feature creation
- **SQL / SQLite** — business question analysis and KPI validation
- **Tableau** — dashboard development and visualization
- **Excel / CSV** — data review and export
- **GitHub** — project documentation and portfolio hosting

---

## Project Workflow

```text
Raw CMS HRRP Dataset
        ↓
Data Cleaning in Python / Google Colab
        ↓
Creation of Analysis-Ready Dataset
        ↓
SQL Business Insight Queries
        ↓
Tableau Dashboard Development
        ↓
KPI Reporting and Stakeholder Recommendations
```

---

## Key KPIs

The project tracks the following KPIs:

| KPI | Business Meaning |
|---|---|
| Total Hospitals | Number of unique hospitals analyzed |
| Total Discharges | Patient volume included in the dataset |
| Total Readmissions | Total readmission burden |
| Average Excess Readmission Ratio | Overall readmission performance compared to expected benchmark |
| Worse-than-Expected Records | Hospital-measure records with ERR above 1.0 |
| High-Priority Records | Hospital-measure records needing intervention |
| Readmissions by Measure | Conditions creating the largest readmission burden |
| Estimated Excess Readmissions | Approximate improvement opportunity |
| High-Priority Records by State | Geographic signal for resource allocation |

---

## Business Questions Answered

This project answers seven stakeholder-focused business questions:

1. What is the overall hospital readmission performance?
2. Which readmission conditions create the biggest patient and business burden?
3. Which states have the worst average readmission performance?
4. Which states have the most high-priority hospital-measure records?
5. Which hospitals should be prioritized for intervention?
6. Which condition-state combinations create the biggest improvement opportunity?
7. Which hospitals are consistently worse than expected across multiple measures?

---

## Tableau Dashboards

The Tableau workbook contains five dashboards.

### 1. Executive Overview

Provides a high-level summary of national readmission performance.

**Includes:**

- Total Hospitals
- Total Discharges
- Total Readmissions
- Average ERR
- Performance Category Breakdown
- Total Readmissions by Measure

**Business Value:**  
Helps executives quickly understand overall readmission performance and identify whether readmission outcomes are better or worse than expected.

---

### 2. Geographic Risk Analysis

Identifies states with higher readmission risk.

**Includes:**

- Average ERR by State Map
- Top 10 States by Average ERR
- Top 10 States by High-Priority Records
- Measure Short filter

**Business Value:**  
Helps stakeholders identify geographic areas that may need additional quality improvement resources.

---

### 3. Condition Analysis

Compares readmission burden across medical conditions.

**Includes:**

- Total Readmissions by Measure
- Total Discharges by Measure
- Average ERR by Measure
- High-Priority Records by Measure

**Business Value:**  
Shows which conditions drive the largest readmission burden and should be prioritized for intervention.

---

### 4. Hospital Intervention Priority

Identifies hospitals and hospital-condition combinations that may require immediate attention.

**Includes:**

- Top High-Priority Hospitals by ERR
- Top 10 Hospitals by Average ERR
- Hospital Volume vs Readmission Risk Scatter Plot
- State, Measure, and Priority Category filters

**Business Value:**  
Helps healthcare stakeholders prioritize hospitals with both high readmission risk and high patient volume.

---

### 5. Improvement Opportunities

Highlights the strongest state-condition opportunities for reducing readmissions.

**Includes:**

- State-Measure Heatmap
- Top Improvement Opportunities
- Stakeholder Recommendations
- State filter

**Business Value:**  
Supports targeted intervention planning by identifying where readmission reduction efforts may have the greatest impact.

---

## Key Insights

- **Heart Failure and Pneumonia** create the largest readmission burden and should be prioritized for quality improvement programs.
- **Florida and California** have high numbers of high-priority hospital-measure records, making them important states for intervention planning.
- **Massachusetts, New Jersey, Florida, and Illinois** show elevated readmission risk based on average Excess Readmission Ratio.
- **California - Pneumonia** and **Florida - Heart Failure** represent major state-condition improvement opportunities.
- Hospitals with both **high discharge volume** and **ERR above 1.0** should be prioritized first because they represent the greatest opportunity for measurable readmission reduction.

---

## Stakeholder Recommendations

1. Prioritize Heart Failure and Pneumonia readmission reduction programs.
2. Focus quality improvement efforts on high-risk states such as Florida, California, Massachusetts, New Jersey, and Illinois.
3. Target hospitals with high discharge volume and ERR above 1.0 first.
4. Investigate hospitals that are worse than expected across multiple measures.
5. Use better-performing states and hospitals as benchmarks for best practices.
6. Strengthen discharge planning, post-discharge follow-up, patient education, and care coordination.
7. Create a recurring KPI dashboard to monitor readmission risk over time.

---

## SQL Analysis

SQL was used to validate Tableau KPIs and answer stakeholder-focused business questions.

The SQL file includes queries for:

- Overall KPI summary
- Readmission burden by measure
- Top states by average ERR
- Top states by high-priority records
- Top high-priority hospitals by ERR
- Top state-measure improvement opportunities
- Hospitals consistently worse than expected

SQL file location:

```text
sql/SQL_Queries.sql
```

---

## Repository Structure

```text
Hospital-Readmission-Quality-Dashboard/
│
├── README.md
│
├── data/
│   ├── hrrp_fy2026_clean_full.csv
│   └── hrrp_fy2026_analysis_ready.csv
│
├── notebooks/
│   ├── HRRP_FY2026_Data_Cleaning.ipynb
│   ├── HRRP_FY2026_Business_Insights_Analysis.ipynb
│   └── HRRP_FY2026_SQL_Analysis.ipynb
│
├── sql/
│   └── SQL_Queries.sql
│
├── tableau/
│   └── Hospital_Readmission_Quality_Dashboard.twbx
│
├── documentation/
│   ├── Business_Requirements_Document.pdf
│   ├── User_Stories_and_Acceptance_Criteria.pdf
│   └── Process_Flow_Diagram.png
│
└── dashboard_screenshots/
    ├── executive_overview.png
    ├── geographic_risk_analysis.png
    ├── condition_analysis.png
    ├── hospital_intervention_priority.png
    └── improvement_opportunities.png
```

---

## Dashboard Screenshots

Add dashboard screenshots here after uploading them to the `dashboard_screenshots/` folder.

### Executive Overview

![Executive Overview](dashboard_screenshots/executive_overview.png)

### Geographic Risk Analysis

![Geographic Risk Analysis](dashboard_screenshots/geographic_risk_analysis.png)

### Condition Analysis

![Condition Analysis](dashboard_screenshots/condition_analysis.png)

### Hospital Intervention Priority

![Hospital Intervention Priority](dashboard_screenshots/hospital_intervention_priority.png)

### Improvement Opportunities

![Improvement Opportunities](dashboard_screenshots/improvement_opportunities.png)

---

## Tableau Public Link

Tableau Public Dashboard: [View Dashboard](https://public.tableau.com/app/profile/syed.moinuddin8205/viz/HospitalReadmissionQualityPerformanceDashboard/ImprovementOpportunities?publish=yes)

---

## How to Reproduce This Project

1. Download the CMS FY2026 HRRP dataset.
2. Run the data cleaning notebook in Google Colab.
3. Export the cleaned analysis-ready CSV files.
4. Run the SQL analysis notebook or SQL queries.
5. Open the Tableau packaged workbook.
6. Review the dashboards and stakeholder recommendations.

---

## Skills Demonstrated

- Healthcare analytics
- Business analysis
- Data cleaning
- KPI reporting
- SQL querying
- Tableau dashboard development
- Stakeholder-focused insight generation
- Process documentation
- Data storytelling
- Quality improvement analysis

---

## Project Summary

This project demonstrates how healthcare readmission data can be transformed into actionable business insights. By combining Python, SQL, and Tableau, the project identifies high-risk hospitals, states, and medical conditions, helping stakeholders prioritize readmission reduction initiatives and improve healthcare quality performance.
