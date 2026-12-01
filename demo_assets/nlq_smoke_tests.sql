-- nlq_smoke_tests.sql: medclaims_insight (Databricks SQL, Unity Catalog)
-- One banner per NLQ (NLQ 1 to NLQ 6) plus one totals check. The NLQs are RECONSTRUCTED: the SML repo's
-- context/ folder (use_case.md with 8 brief NLQs, the original nlq_smoke_tests.sql) is not in the repo, so the
-- questions were rebuilt from the model's metrics, hierarchies and the README's "NLQ coverage" list (README items
-- 1, 2, 3, 4, 5 and 6; items 7 ER visits by diagnosis and 8 claim-line listing are not covered). The repo owner
-- should confirm or replace the wording.
-- Each query is the SQL a semantic layer should generate, written against the RAW tables and following the SML
-- definitions exactly:
--   Member Months = SUM(fact_member_month.member_month_count) -- the denominator of every PMPM and per-1,000.
--   Allowed / Paid PMPM = SUM(claim header amount) / SUM(member months), each summed at the answer grain.
--   Per 1,000 = SUM(events) * 12000 / SUM(member months) (annualized per 1,000 members).
--   Medical Loss Ratio = SUM(paid_amount WHERE lob_id <> 2, i.e. excluding self-funded ASO) / SUM(premium_amount).
--   Admissions = SUM(admission_count); Allowed per Admission = SUM(allowed_amount WHERE admission_count = 1) / Admissions.
-- Claims and eligibility are aggregated SEPARATELY to the answer grain and then joined (never join claims to
-- member months row by row). The model joins claims on the incurred basis (service_from_date_key) and reaches
-- Line of Business through plan_id -> dim_plan.lob_id; the queries do the same. Member months repeat across
-- claim-only dimensions (service category, provider, DRG), so "PMPM by service category" divides by TOTAL member
-- months, exactly as the model does (unrelated dimensions: repeat).
--
-- Names: LITERAL fully-qualified names, se_library.medclaims_insight.<table>, as provided by the SE. Run in a
-- Databricks SQL editor or: databricks sql ... -f nlq_smoke_tests.sql
--
-- EXECUTED 2026-11-28 against Databricks (read-only, one statement at a time): all 9 statements returned rows
-- and every result matches its Expect: line. Every Expect: line comes from the deployed AtScale
-- model on demo2 (catalog claims_cost_trend_catalog_main, model claims_cost_trend) via the AtScale MCP on
-- 2026-11-26. Compare each result with its Expect: line and report any difference.
--
-- Time: calendar years 2024-2026 by service (incurred) date. Claims run through September 2026; 2026 is
-- partial, and September 2026 is badly under-reported (claims lag), although dim_date.is_complete_month marks every
-- month through Sep 2026 complete (see finding in README). "Last year" / the latest full year = 2025; YoY = 2025
-- vs 2024.

-- ============================================================
-- TOTALS CHECK: Allowed PMPM, Paid PMPM and MLR by year.
-- Expect: AtScale demo2 model, 2026-11-26:
--   2024: member months 240,033; allowed 136,669,125.40; Allowed PMPM 569.38; Paid PMPM 504.59; MLR 86.82%; claims 165,508
--   2025: member months 264,290; allowed 187,581,793.26; Allowed PMPM 709.76 (+24.66% YoY); Paid PMPM 634.13; MLR 96.86%; claims 208,914
--   2026 (Jan-Sep, partial): member months 196,214; Allowed PMPM 681.13; MLR 83.41%; claims 147,785
-- ============================================================
WITH c AS (
  SELECT d.year,
         SUM(h.allowed_amount)                                          AS allowed,
         SUM(h.paid_amount)                                             AS paid,
         SUM(CASE WHEN h.lob_id <> 2 THEN h.paid_amount ELSE 0 END)     AS insured_paid,
         COUNT(h.claim_id)                                              AS claims
  FROM se_library.medclaims_insight.fact_claim_header h
  JOIN se_library.medclaims_insight.dim_date d ON d.date_key = h.service_from_date_key
  GROUP BY d.year
), m AS (
  SELECT d.year, SUM(mm.member_month_count) AS member_months, SUM(mm.premium_amount) AS premium
  FROM se_library.medclaims_insight.fact_member_month mm
  JOIN se_library.medclaims_insight.dim_date d ON d.date_key = mm.month_key
  GROUP BY d.year
)
SELECT m.year, m.member_months, c.allowed, c.claims,
       c.allowed / m.member_months       AS allowed_pmpm,
       c.paid / m.member_months          AS paid_pmpm,
       c.insured_paid / NULLIF(m.premium, 0) AS medical_loss_ratio
FROM m JOIN c ON c.year = m.year
ORDER BY m.year;

-- ============================================================
-- NLQ 1: "What are Allowed PMPM, Paid PMPM and the medical loss ratio by line of business for each year?"
-- (reconstructed; README NLQ coverage item 1)
-- Metrics: Allowed PMPM, Paid PMPM, Premium PMPM, Medical Loss Ratio (fully insured only; ASO MLR is NULL
-- because premium is 0). LOB via plan_id -> dim_plan.lob_id.
-- Expect: AtScale demo2 model, 2026-11-26 (Allowed PMPM / Paid PMPM / MLR):
--   Medicare Advantage   2024 1,063.33 / 984.15 / 89.00%;  2025 1,289.10 / 1,193.88 / 102.18%;  2026 1,211.05 / 1,120.58 / 87.58%
--   Commercial Fully Ins 2024   545.41 / 473.62 / 85.00%;  2025   630.66 /   547.55 /  92.00%;  2026   651.11 /   559.24 / 79.74%
--   ACA Individual       2024   577.10 / 459.89 / 86.00%;  2025   639.76 /   514.02 /  95.00%;  2026   678.96 /   526.16 / 81.22%
--   Medicaid Managed Care 2024  364.42 / 364.42 / 88.00%;  2025   399.46 /   399.46 /  92.00%;  2026   337.71 /   337.71 / 81.07%
--   Commercial Self-Funded (ASO) 2024 540.66 / 472.20 / NULL; 2025 603.66 / 525.56 / NULL; 2026 573.91 / 493.94 / NULL
--   Medicare Advantage member months doubled 24,288 -> 48,992 (2024 -> 2025).
-- ============================================================
WITH c AS (
  SELECT d.year, lob.lob_name,
         SUM(h.allowed_amount) AS allowed, SUM(h.paid_amount) AS paid,
         SUM(CASE WHEN h.lob_id <> 2 THEN h.paid_amount ELSE 0 END) AS insured_paid
  FROM se_library.medclaims_insight.fact_claim_header h
  JOIN se_library.medclaims_insight.dim_date d ON d.date_key = h.service_from_date_key
  JOIN se_library.medclaims_insight.dim_plan p ON p.plan_id = h.plan_id
  JOIN se_library.medclaims_insight.dim_line_of_business lob ON lob.lob_id = p.lob_id
  GROUP BY d.year, lob.lob_name
), m AS (
  SELECT d.year, lob.lob_name, SUM(mm.member_month_count) AS member_months, SUM(mm.premium_amount) AS premium
  FROM se_library.medclaims_insight.fact_member_month mm
  JOIN se_library.medclaims_insight.dim_date d ON d.date_key = mm.month_key
  JOIN se_library.medclaims_insight.dim_plan p ON p.plan_id = mm.plan_id
  JOIN se_library.medclaims_insight.dim_line_of_business lob ON lob.lob_id = p.lob_id
  GROUP BY d.year, lob.lob_name
)
SELECT m.lob_name, m.year, m.member_months,
       c.allowed / m.member_months           AS allowed_pmpm,
       c.paid / m.member_months              AS paid_pmpm,
       m.premium / m.member_months           AS premium_pmpm,
       c.insured_paid / NULLIF(m.premium, 0) AS medical_loss_ratio
FROM m LEFT JOIN c ON c.year = m.year AND c.lob_name = m.lob_name
ORDER BY m.lob_name, m.year;

-- ============================================================
-- NLQ 2: "Which service categories drove the increase in Allowed PMPM from 2024 to 2025, and which specialty
--         drugs (J-codes) are behind the specialty-drug trend?"
-- (reconstructed; README NLQ coverage item 3)
-- Metrics: Allowed PMPM by service category (denominator = total member months, repeated), Allowed PMPM Prior
-- Year, Allowed PMPM YoY Change; drill: Line Allowed Amount, Service Units, Line Allowed per Unit by HCPCS
-- procedure for the specialty-drug service category.
-- Expect: AtScale demo2 model, 2026-11-26 (2025 vs 2024 Allowed PMPM): total 709.76 vs 569.38 (+24.66%).
--   Largest absolute driver Inpatient Medical 154.45 vs 117.47 (+31.5%); Specialty Drugs (Medical Benefit)
--   109.57 vs 71.00 (+54.3%); highest rates Skilled Nursing Facility 11.22 vs 6.24 (+80.0%), Inpatient
--   Behavioral Health 11.26 vs 7.32 (+53.8%); only Inpatient Maternity & Newborn fell (22.00 vs 25.65, -14.2%).
--   J-code drill: J9271 pembrolizumab 5,763,118.26 -> 9,738,740.98; J2350 ocrelizumab 1,243,465.00 ->
--   3,001,007.33 (allowed per unit 23.82 -> 30.13); J7192 Factor VIII 2,284,786.44 -> 3,923,340.43.
-- ============================================================
WITH c AS (
  SELECT d.year, sc.service_category_rollup, sc.service_category, SUM(h.allowed_amount) AS allowed
  FROM se_library.medclaims_insight.fact_claim_header h
  JOIN se_library.medclaims_insight.dim_date d ON d.date_key = h.service_from_date_key
  JOIN se_library.medclaims_insight.dim_service_category sc ON sc.service_category_id = h.service_category_id
  WHERE d.year IN (2024, 2025)
  GROUP BY d.year, sc.service_category_rollup, sc.service_category
), m AS (
  SELECT d.year, SUM(mm.member_month_count) AS member_months
  FROM se_library.medclaims_insight.fact_member_month mm
  JOIN se_library.medclaims_insight.dim_date d ON d.date_key = mm.month_key
  WHERE d.year IN (2024, 2025)
  GROUP BY d.year
), pmpm AS (
  SELECT c.service_category_rollup, c.service_category, c.year, c.allowed / m.member_months AS allowed_pmpm
  FROM c JOIN m ON m.year = c.year
)
SELECT cur.service_category_rollup, cur.service_category,
       cur.allowed_pmpm AS allowed_pmpm_2025, py.allowed_pmpm AS allowed_pmpm_2024,
       (cur.allowed_pmpm - py.allowed_pmpm) / py.allowed_pmpm AS allowed_pmpm_yoy_change
FROM pmpm cur
JOIN pmpm py ON py.service_category = cur.service_category AND py.year = 2024
WHERE cur.year = 2025
ORDER BY cur.allowed_pmpm - py.allowed_pmpm DESC;

-- NLQ 2 drill: specialty-drug J-codes on claim lines, 2024 vs 2025 (line service date).
SELECT d.year, pr.procedure_code, pr.procedure_description,
       SUM(l.allowed_amount)                    AS line_allowed_amount,
       SUM(l.units)                             AS service_units,
       SUM(l.allowed_amount) / NULLIF(SUM(l.units), 0) AS line_allowed_per_unit
FROM se_library.medclaims_insight.fact_claim_line l
JOIN se_library.medclaims_insight.dim_date d ON d.date_key = l.service_date_key
JOIN se_library.medclaims_insight.dim_service_category sc ON sc.service_category_id = l.service_category_id
JOIN se_library.medclaims_insight.dim_procedure pr ON pr.procedure_id = l.procedure_id
WHERE d.year IN (2024, 2025) AND sc.is_specialty_drug AND pr.code_type = 'HCPCS'
GROUP BY d.year, pr.procedure_code, pr.procedure_description
ORDER BY pr.procedure_code, d.year;

-- ============================================================
-- NLQ 3: "For Texas Medicare Advantage, how do Allowed PMPM and admits per 1,000 compare between the 2025
--         acquisition cohort and the legacy membership, and which DRGs drive the acquired members' admissions?"
-- (reconstructed; README NLQ coverage item 2)
-- Metrics: Member Months, Allowed PMPM, Admissions, Admits per 1,000 = Admissions * 12000 / Member Months.
-- State = member geography (geo_id -> dim_geography.state_name); LOB via dim_plan.
-- Expect: AtScale demo2 model, 2026-11-26:
--   2025 acquisition cohort (2025): 17,863 member months; Allowed PMPM 1,396.46; 468 admissions; 314.4 admits/1,000
--   Legacy 2025: 8,860 member months; Allowed PMPM 1,104.35; 176 admissions; 238.4 admits/1,000
--   Legacy 2024: 8,939 member months; Allowed PMPM 1,066.50; 178 admissions; 239.0 admits/1,000
--   Top DRGs for the acquired cohort in 2025: DRG 871 septicemia w MCC 66 admissions (2,375,764.27 inpatient
--   allowed), DRG 291 heart failure w MCC 47, DRG 193 simple pneumonia w MCC 37, DRG 194 34, DRG 392 26.
-- ============================================================
WITH c AS (
  SELECT d.year, mem.acquisition_cohort,
         SUM(h.allowed_amount) AS allowed, SUM(h.admission_count) AS admissions
  FROM se_library.medclaims_insight.fact_claim_header h
  JOIN se_library.medclaims_insight.dim_date d ON d.date_key = h.service_from_date_key
  JOIN se_library.medclaims_insight.dim_geography g ON g.geo_id = h.geo_id
  JOIN se_library.medclaims_insight.dim_plan p ON p.plan_id = h.plan_id
  JOIN se_library.medclaims_insight.dim_line_of_business lob ON lob.lob_id = p.lob_id
  JOIN se_library.medclaims_insight.dim_member mem ON mem.member_id = h.member_id
  WHERE g.state_name = 'Texas' AND lob.lob_name = 'Medicare Advantage' AND d.year IN (2024, 2025)
  GROUP BY d.year, mem.acquisition_cohort
), m AS (
  SELECT d.year, mem.acquisition_cohort, SUM(mm.member_month_count) AS member_months
  FROM se_library.medclaims_insight.fact_member_month mm
  JOIN se_library.medclaims_insight.dim_date d ON d.date_key = mm.month_key
  JOIN se_library.medclaims_insight.dim_geography g ON g.geo_id = mm.geo_id
  JOIN se_library.medclaims_insight.dim_plan p ON p.plan_id = mm.plan_id
  JOIN se_library.medclaims_insight.dim_line_of_business lob ON lob.lob_id = p.lob_id
  JOIN se_library.medclaims_insight.dim_member mem ON mem.member_id = mm.member_id
  WHERE g.state_name = 'Texas' AND lob.lob_name = 'Medicare Advantage' AND d.year IN (2024, 2025)
  GROUP BY d.year, mem.acquisition_cohort
)
SELECT m.year, m.acquisition_cohort, m.member_months,
       c.allowed / m.member_months              AS allowed_pmpm,
       c.admissions,
       c.admissions * 12000.0 / m.member_months AS admits_per_1000
FROM m LEFT JOIN c ON c.year = m.year AND c.acquisition_cohort = m.acquisition_cohort
ORDER BY m.year, m.acquisition_cohort;

-- NLQ 3 drill: DRGs of the acquired cohort's 2025 admissions.
SELECT pr.procedure_code AS drg_code, pr.procedure_description AS drg_description,
       SUM(h.admission_count) AS admissions,
       SUM(CASE WHEN h.admission_count = 1 THEN h.allowed_amount ELSE 0 END) AS inpatient_allowed_amount
FROM se_library.medclaims_insight.fact_claim_header h
JOIN se_library.medclaims_insight.dim_date d ON d.date_key = h.service_from_date_key
JOIN se_library.medclaims_insight.dim_geography g ON g.geo_id = h.geo_id
JOIN se_library.medclaims_insight.dim_plan p ON p.plan_id = h.plan_id
JOIN se_library.medclaims_insight.dim_line_of_business lob ON lob.lob_id = p.lob_id
JOIN se_library.medclaims_insight.dim_member mem ON mem.member_id = h.member_id
JOIN se_library.medclaims_insight.dim_procedure pr ON pr.procedure_id = h.drg_procedure_id AND pr.code_type = 'MS-DRG'
WHERE g.state_name = 'Texas' AND lob.lob_name = 'Medicare Advantage' AND d.year = 2025
  AND mem.acquisition_cohort = '2025 Medicare Acquisition'
GROUP BY pr.procedure_code, pr.procedure_description
ORDER BY admissions DESC
LIMIT 5;

-- ============================================================
-- NLQ 4: "How did behavioral health paid claims per 1,000 members change by state from 2024 to 2025?"
-- (reconstructed; README NLQ coverage item 4)
-- Metrics: Paid Claim Count (claim_status = 'Paid'), Paid Claims per 1,000 = paid claims * 12000 / member
-- months, where member months are the state's TOTAL member months (the BH flag is claim-only, so the model
-- repeats the denominator across it). BH = dim_service_category.is_behavioral_health.
-- Expect: AtScale demo2 model, 2026-11-26 (paid BH claims; per 1,000), 2024 -> 2025:
--   Illinois 5,511 (763.2) -> 7,185 (943.9); Texas 5,837 (768.9) -> 8,196 (907.1); Oklahoma 1,739 (781.5) ->
--   2,327 (955.2); New Mexico 1,180 (754.8) -> 1,515 (978.8); Montana 1,054 (752.0) -> 1,371 (984.5).
--   Every state rises 18-31%.
-- ============================================================
WITH c AS (
  SELECT d.year, g.state_name,
         SUM(CASE WHEN h.claim_status = 'Paid' THEN 1 ELSE 0 END) AS paid_claims
  FROM se_library.medclaims_insight.fact_claim_header h
  JOIN se_library.medclaims_insight.dim_date d ON d.date_key = h.service_from_date_key
  JOIN se_library.medclaims_insight.dim_geography g ON g.geo_id = h.geo_id
  JOIN se_library.medclaims_insight.dim_service_category sc ON sc.service_category_id = h.service_category_id
  WHERE sc.is_behavioral_health AND d.year IN (2024, 2025)
  GROUP BY d.year, g.state_name
), m AS (
  SELECT d.year, g.state_name, SUM(mm.member_month_count) AS member_months
  FROM se_library.medclaims_insight.fact_member_month mm
  JOIN se_library.medclaims_insight.dim_date d ON d.date_key = mm.month_key
  JOIN se_library.medclaims_insight.dim_geography g ON g.geo_id = mm.geo_id
  WHERE d.year IN (2024, 2025)
  GROUP BY d.year, g.state_name
)
SELECT m.state_name, m.year, c.paid_claims,
       c.paid_claims * 12000.0 / m.member_months AS bh_paid_claims_per_1000
FROM m JOIN c ON c.year = m.year AND c.state_name = m.state_name
ORDER BY m.state_name, m.year;

-- ============================================================
-- NLQ 5: "For DRG 470 (major hip and knee joint replacement) in 2025, how does allowed cost per admission vary
--         by health system?"
-- (reconstructed; README NLQ coverage item 6)
-- Metrics: Admissions, Allowed per Admission = SUM(allowed where admission_count = 1) / SUM(admission_count),
-- Average Length of Stay = inpatient days / admissions. Health system of the billing provider.
-- Expect: AtScale demo2 model, 2026-11-26: 159 admissions at 30,352.21 per admission overall. Highest Lakeshore
--   Health System 40,744.36 (21 admissions); lowest Mesa Verde Health 23,117.34 (4); Independent providers
--   28,727.39 (53). Spread 1.76x.
-- ============================================================
SELECT pv.health_system,
       SUM(h.admission_count) AS admissions,
       SUM(CASE WHEN h.admission_count = 1 THEN h.allowed_amount ELSE 0 END) / NULLIF(SUM(h.admission_count), 0)
                                                                             AS allowed_per_admission,
       SUM(CASE WHEN h.admission_count = 1 THEN h.length_of_stay ELSE 0 END) / NULLIF(SUM(h.admission_count), 0)
                                                                             AS average_length_of_stay
FROM se_library.medclaims_insight.fact_claim_header h
JOIN se_library.medclaims_insight.dim_date d ON d.date_key = h.service_from_date_key
JOIN se_library.medclaims_insight.dim_provider pv ON pv.provider_id = h.billing_provider_id
JOIN se_library.medclaims_insight.dim_procedure pr ON pr.procedure_id = h.drg_procedure_id AND pr.code_type = 'MS-DRG'
WHERE pr.procedure_code = '470' AND d.year = 2025
GROUP BY ROLLUP (pv.health_system)
ORDER BY allowed_per_admission DESC;

-- ============================================================
-- NLQ 6: "Who were the ten highest-cost claimants by paid amount in 2025, and how many claims did each have?"
-- (reconstructed; README NLQ coverage item 5)
-- Metrics: Paid Amount, Claim Count by member (client-side top 10; the model has no ranking calc).
-- Member identifiers are restricted PHI-like data (synthetic): show them only to authorized users.
-- Expect: AtScale demo2 model, 2026-11-26: top claimant 582,109.79 paid on 18 claims (Commercial Fully Insured);
--   10th 378,400.81 (ACA Individual, 43 claims); the top 10 are 5 Commercial Fully Insured, 4 ASO and 1 ACA
--   Individual. For context: 23,212 claimants in 2025, Paid per Claimant 7,220.19, Denial Rate 4.55%.
-- ============================================================
SELECT mem.member_number, lob.lob_name,
       SUM(h.paid_amount) AS paid_amount,
       COUNT(h.claim_id)  AS claim_count
FROM se_library.medclaims_insight.fact_claim_header h
JOIN se_library.medclaims_insight.dim_date d ON d.date_key = h.service_from_date_key
JOIN se_library.medclaims_insight.dim_member mem ON mem.member_id = h.member_id
JOIN se_library.medclaims_insight.dim_plan p ON p.plan_id = h.plan_id
JOIN se_library.medclaims_insight.dim_line_of_business lob ON lob.lob_id = p.lob_id
WHERE d.year = 2025
GROUP BY mem.member_number, lob.lob_name
ORDER BY paid_amount DESC
LIMIT 10;
