-- Business question: for each hospital facility, find its top 3 APR-DRGs
-- (diagnosis-related groups) by total charges.
--
-- Concept: two-level aggregation + window function (top-N per group).
-- Step 1 aggregates raw discharges up to (facility, DRG) totals inside a CTE.
-- Step 2 ranks those totals within each facility with ROW_NUMBER() and
-- filters to the top 3. This is the escalation the sql-instructor skill's
-- own task board named as the learner's next focus: ROW_NUMBER/RANK over
-- PARTITION BY, applied on top of an aggregated result rather than raw rows.
--
-- Source: healthcare-ops-finance portfolio project, fact_discharges.csv
-- (143,613 real rows), joined to dim_facility and dim_drg. Same dataset
-- already referenced in the Work With Me page copy ("a Power BI dashboard
-- over 143,613 real hospital discharge records"), so this exercise draws on
-- data already load-bearing elsewhere in the portfolio rather than a new
-- artificial set.
--
-- Verified against real data via two independent methods (pandas
-- groupby/rank and DuckDB execution): 72 rows out of 24 facilities x top 3
-- DRGs each, both methods agree exactly.

WITH facility_drg_totals AS (
  SELECT
    f.facility_name,
    d.apr_drg_description,
    SUM(fd.total_charges) AS total_charges
  FROM fact_discharges fd
  JOIN dim_facility f ON fd.facility_key = f.facility_key
  JOIN dim_drg d ON fd.drg_key = d.drg_key
  GROUP BY f.facility_name, d.apr_drg_description
),
ranked AS (
  SELECT
    facility_name,
    apr_drg_description,
    total_charges,
    ROW_NUMBER() OVER (PARTITION BY facility_name ORDER BY total_charges DESC) AS rn
  FROM facility_drg_totals
)
SELECT facility_name, apr_drg_description, total_charges, rn
FROM ranked
WHERE rn <= 3
ORDER BY facility_name, rn;
