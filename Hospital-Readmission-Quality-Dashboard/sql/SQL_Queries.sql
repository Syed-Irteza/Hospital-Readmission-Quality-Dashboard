-- ============================================================
-- Hospital Readmission & Quality Performance Dashboard
-- CMS FY2026 HRRP Data
-- SQL Business Insight Queries
-- Note:
-- These queries are designed to run on the cleaned analysis-ready table:
-- hrrp_analysis_ready
-- ============================================================

-- Query 1: Overall KPI Summary
-- Business Question:
-- What is the overall hospital readmission performance?

SELECT
    COUNT(*) AS total_hospital_measure_records,
    COUNT(DISTINCT facility_id) AS total_hospitals,
    COUNT(DISTINCT state) AS total_states,
    COUNT(DISTINCT measure_short) AS total_measures,
    SUM(number_of_discharges) AS total_discharges,
    SUM(number_of_readmissions) AS total_readmissions,
    ROUND(AVG(excess_readmission_ratio), 4) AS avg_excess_readmission_ratio,
    SUM(worse_than_expected) AS worse_than_expected_records,
    SUM(better_than_expected) AS better_than_expected_records,
    SUM(CASE WHEN priority_category = 'High Priority' THEN 1 ELSE 0 END) AS high_priority_records
FROM hrrp_analysis_ready;


-- Query 2: Readmission Burden by Measure
-- Business Question:
-- Which readmission conditions create the biggest patient and business burden?

SELECT
    measure_short,
    COUNT(DISTINCT facility_id) AS total_hospitals,
    SUM(number_of_discharges) AS total_discharges,
    SUM(number_of_readmissions) AS total_readmissions,
    ROUND(AVG(excess_readmission_ratio), 4) AS avg_err,
    SUM(CASE WHEN priority_category = 'High Priority' THEN 1 ELSE 0 END) AS high_priority_records
FROM hrrp_analysis_ready
GROUP BY measure_short
ORDER BY total_readmissions DESC;


-- Query 3: Top 10 States by Average ERR
-- Business Question:
-- Which states have the worst average readmission performance?

SELECT
    state,
    COUNT(DISTINCT facility_id) AS total_hospitals,
    SUM(number_of_discharges) AS total_discharges,
    SUM(number_of_readmissions) AS total_readmissions,
    ROUND(AVG(excess_readmission_ratio), 4) AS avg_err,
    ROUND(
        SUM(worse_than_expected) * 100.0 / COUNT(*),
        2
    ) AS worse_than_expected_percentage
FROM hrrp_analysis_ready
GROUP BY state
HAVING COUNT(*) >= 30
ORDER BY avg_err DESC
LIMIT 10;


-- Query 4: Top States by High-Priority Records
-- Business Question:
-- Which states have the most high-priority hospital-measure records?

SELECT
    state,
    COUNT(DISTINCT facility_id) AS total_hospitals,
    SUM(number_of_discharges) AS total_discharges,
    SUM(number_of_readmissions) AS total_readmissions,
    SUM(CASE WHEN priority_category = 'High Priority' THEN 1 ELSE 0 END) AS high_priority_records,
    ROUND(
        SUM(worse_than_expected) * 100.0 / COUNT(*),
        2
    ) AS worse_than_expected_percentage,
    ROUND(AVG(excess_readmission_ratio), 4) AS avg_err
FROM hrrp_analysis_ready
GROUP BY state
ORDER BY high_priority_records DESC
LIMIT 10;


-- Query 5: Top High-Priority Hospitals by ERR
-- Business Question:
-- Which hospitals should be prioritized for intervention?

SELECT
    facility_name,
    state,
    measure_short,
    number_of_discharges,
    number_of_readmissions,
    ROUND(excess_readmission_ratio, 4) AS excess_readmission_ratio,
    ROUND(predicted_readmission_rate, 2) AS predicted_readmission_rate,
    ROUND(expected_readmission_rate, 2) AS expected_readmission_rate,
    ROUND(readmission_rate_gap, 2) AS readmission_rate_gap,
    priority_category
FROM hrrp_analysis_ready
WHERE priority_category = 'High Priority'
ORDER BY excess_readmission_ratio DESC, number_of_discharges DESC
LIMIT 20;


-- Query 6: Top State-Measure Improvement Opportunities
-- Business Question:
-- Which condition-state combinations create the biggest improvement opportunity?

SELECT
    state,
    measure_short,
    COUNT(DISTINCT facility_id) AS total_hospitals,
    SUM(number_of_discharges) AS total_discharges,
    SUM(number_of_readmissions) AS total_readmissions,
    ROUND(AVG(excess_readmission_ratio), 4) AS avg_err,
    ROUND(SUM(estimated_excess_readmissions), 1) AS total_estimated_excess_readmissions,
    SUM(CASE WHEN priority_category = 'High Priority' THEN 1 ELSE 0 END) AS high_priority_records
FROM hrrp_analysis_ready
GROUP BY state, measure_short
ORDER BY total_estimated_excess_readmissions DESC
LIMIT 10;


-- Query 7: Hospitals Consistently Worse Than Expected
-- Business Question:
-- Which hospitals are consistently worse than expected across multiple measures?

SELECT
    facility_id,
    facility_name,
    state,
    COUNT(DISTINCT measure_short) AS total_measures_reported,
    SUM(number_of_discharges) AS total_discharges,
    SUM(number_of_readmissions) AS total_readmissions,
    ROUND(AVG(excess_readmission_ratio), 4) AS avg_err,
    SUM(worse_than_expected) AS worse_than_expected_records,
    ROUND(
        SUM(worse_than_expected) * 100.0 / COUNT(DISTINCT measure_short),
        2
    ) AS worse_than_expected_percentage,
    SUM(CASE WHEN priority_category = 'High Priority' THEN 1 ELSE 0 END) AS high_priority_records
FROM hrrp_analysis_ready
GROUP BY facility_id, facility_name, state
HAVING total_measures_reported >= 4
   AND total_discharges >= 1000
ORDER BY avg_err DESC, total_discharges DESC
LIMIT 20;