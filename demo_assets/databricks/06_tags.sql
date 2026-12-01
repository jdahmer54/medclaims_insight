-- 06_tags.sql: medclaims_insight (databricks)
-- Classification tags rendered from metadata/catalog.yaml. OPT-IN: needs tag
-- privileges. Run by hand after 05_metadata.sql.
-- Names are literal (as in 02_ddl.sql): run as-is with the warehouse CLI or a worksheet.

ALTER TABLE se_library.medclaims_insight.dim_date SET TAGS ('data_role' = 'dimension', 'synthetic' = 'true', 'domain' = 'health_insurance', 'grain' = 'one_row_per_calendar_day');
ALTER TABLE se_library.medclaims_insight.dim_date ALTER COLUMN `date_key` SET TAGS ('pii' = 'none', 'sensitivity' = 'internal', 'semantic_role' = 'key');
ALTER TABLE se_library.medclaims_insight.dim_date ALTER COLUMN `full_date` SET TAGS ('pii' = 'none', 'sensitivity' = 'internal', 'semantic_role' = 'time');
ALTER TABLE se_library.medclaims_insight.dim_date ALTER COLUMN `year` SET TAGS ('pii' = 'none', 'sensitivity' = 'internal', 'semantic_role' = 'attribute');
ALTER TABLE se_library.medclaims_insight.dim_date ALTER COLUMN `quarter` SET TAGS ('pii' = 'none', 'sensitivity' = 'internal', 'semantic_role' = 'attribute');
ALTER TABLE se_library.medclaims_insight.dim_date ALTER COLUMN `quarter_label` SET TAGS ('pii' = 'none', 'sensitivity' = 'internal', 'semantic_role' = 'attribute');
ALTER TABLE se_library.medclaims_insight.dim_date ALTER COLUMN `month` SET TAGS ('pii' = 'none', 'sensitivity' = 'internal', 'semantic_role' = 'attribute');
ALTER TABLE se_library.medclaims_insight.dim_date ALTER COLUMN `month_name` SET TAGS ('pii' = 'none', 'sensitivity' = 'internal', 'semantic_role' = 'attribute');
ALTER TABLE se_library.medclaims_insight.dim_date ALTER COLUMN `year_month` SET TAGS ('pii' = 'none', 'sensitivity' = 'internal', 'semantic_role' = 'attribute');
ALTER TABLE se_library.medclaims_insight.dim_date ALTER COLUMN `month_start_key` SET TAGS ('pii' = 'none', 'sensitivity' = 'internal', 'semantic_role' = 'attribute');
ALTER TABLE se_library.medclaims_insight.dim_date ALTER COLUMN `iso_week` SET TAGS ('pii' = 'none', 'sensitivity' = 'internal', 'semantic_role' = 'attribute');
ALTER TABLE se_library.medclaims_insight.dim_date ALTER COLUMN `day_of_week` SET TAGS ('pii' = 'none', 'sensitivity' = 'internal', 'semantic_role' = 'attribute');
ALTER TABLE se_library.medclaims_insight.dim_date ALTER COLUMN `is_weekend` SET TAGS ('pii' = 'none', 'sensitivity' = 'internal', 'semantic_role' = 'flag');
ALTER TABLE se_library.medclaims_insight.dim_date ALTER COLUMN `is_complete_month` SET TAGS ('pii' = 'none', 'sensitivity' = 'internal', 'semantic_role' = 'flag');

ALTER TABLE se_library.medclaims_insight.dim_geography SET TAGS ('data_role' = 'dimension', 'synthetic' = 'true', 'domain' = 'health_insurance', 'grain' = 'one_row_per_market_geo_id');
ALTER TABLE se_library.medclaims_insight.dim_geography ALTER COLUMN `geo_id` SET TAGS ('pii' = 'none', 'sensitivity' = 'internal', 'semantic_role' = 'key');
ALTER TABLE se_library.medclaims_insight.dim_geography ALTER COLUMN `state_code` SET TAGS ('pii' = 'none', 'sensitivity' = 'internal', 'semantic_role' = 'attribute');
ALTER TABLE se_library.medclaims_insight.dim_geography ALTER COLUMN `state_name` SET TAGS ('pii' = 'none', 'sensitivity' = 'internal', 'semantic_role' = 'attribute');
ALTER TABLE se_library.medclaims_insight.dim_geography ALTER COLUMN `state_plan` SET TAGS ('pii' = 'none', 'sensitivity' = 'internal', 'semantic_role' = 'attribute');
ALTER TABLE se_library.medclaims_insight.dim_geography ALTER COLUMN `market_name` SET TAGS ('pii' = 'none', 'sensitivity' = 'internal', 'semantic_role' = 'attribute');
ALTER TABLE se_library.medclaims_insight.dim_geography ALTER COLUMN `urbanicity` SET TAGS ('pii' = 'none', 'sensitivity' = 'internal', 'semantic_role' = 'attribute');

ALTER TABLE se_library.medclaims_insight.dim_line_of_business SET TAGS ('data_role' = 'dimension', 'synthetic' = 'true', 'domain' = 'health_insurance', 'grain' = 'one_row_per_line_of_business');
ALTER TABLE se_library.medclaims_insight.dim_line_of_business ALTER COLUMN `lob_id` SET TAGS ('pii' = 'none', 'sensitivity' = 'internal', 'semantic_role' = 'key');
ALTER TABLE se_library.medclaims_insight.dim_line_of_business ALTER COLUMN `lob_code` SET TAGS ('pii' = 'none', 'sensitivity' = 'internal', 'semantic_role' = 'attribute');
ALTER TABLE se_library.medclaims_insight.dim_line_of_business ALTER COLUMN `lob_name` SET TAGS ('pii' = 'none', 'sensitivity' = 'internal', 'semantic_role' = 'attribute');
ALTER TABLE se_library.medclaims_insight.dim_line_of_business ALTER COLUMN `funding_type` SET TAGS ('pii' = 'none', 'sensitivity' = 'internal', 'semantic_role' = 'attribute');
ALTER TABLE se_library.medclaims_insight.dim_line_of_business ALTER COLUMN `market_segment` SET TAGS ('pii' = 'none', 'sensitivity' = 'internal', 'semantic_role' = 'attribute');

ALTER TABLE se_library.medclaims_insight.dim_plan SET TAGS ('data_role' = 'dimension', 'synthetic' = 'true', 'domain' = 'health_insurance', 'grain' = 'one_row_per_benefit_plan');
ALTER TABLE se_library.medclaims_insight.dim_plan ALTER COLUMN `plan_id` SET TAGS ('pii' = 'none', 'sensitivity' = 'internal', 'semantic_role' = 'key');
ALTER TABLE se_library.medclaims_insight.dim_plan ALTER COLUMN `plan_code` SET TAGS ('pii' = 'none', 'sensitivity' = 'internal', 'semantic_role' = 'attribute');
ALTER TABLE se_library.medclaims_insight.dim_plan ALTER COLUMN `plan_name` SET TAGS ('pii' = 'none', 'sensitivity' = 'internal', 'semantic_role' = 'attribute');
ALTER TABLE se_library.medclaims_insight.dim_plan ALTER COLUMN `lob_id` SET TAGS ('pii' = 'none', 'sensitivity' = 'internal', 'semantic_role' = 'foreign_key');
ALTER TABLE se_library.medclaims_insight.dim_plan ALTER COLUMN `product_type` SET TAGS ('pii' = 'none', 'sensitivity' = 'internal', 'semantic_role' = 'attribute');
ALTER TABLE se_library.medclaims_insight.dim_plan ALTER COLUMN `metal_tier` SET TAGS ('pii' = 'none', 'sensitivity' = 'internal', 'semantic_role' = 'attribute');
ALTER TABLE se_library.medclaims_insight.dim_plan ALTER COLUMN `network_type` SET TAGS ('pii' = 'none', 'sensitivity' = 'internal', 'semantic_role' = 'attribute');
ALTER TABLE se_library.medclaims_insight.dim_plan ALTER COLUMN `annual_deductible` SET TAGS ('pii' = 'none', 'sensitivity' = 'internal', 'semantic_role' = 'measure');

ALTER TABLE se_library.medclaims_insight.dim_member SET TAGS ('data_role' = 'dimension', 'synthetic' = 'true', 'domain' = 'health_insurance', 'grain' = 'one_row_per_member');
ALTER TABLE se_library.medclaims_insight.dim_member ALTER COLUMN `member_id` SET TAGS ('pii' = 'indirect', 'sensitivity' = 'restricted', 'semantic_role' = 'key');
ALTER TABLE se_library.medclaims_insight.dim_member ALTER COLUMN `member_number` SET TAGS ('pii' = 'direct', 'sensitivity' = 'restricted', 'semantic_role' = 'attribute');
ALTER TABLE se_library.medclaims_insight.dim_member ALTER COLUMN `gender` SET TAGS ('pii' = 'indirect', 'sensitivity' = 'restricted', 'semantic_role' = 'attribute');
ALTER TABLE se_library.medclaims_insight.dim_member ALTER COLUMN `birth_year` SET TAGS ('pii' = 'indirect', 'sensitivity' = 'restricted', 'semantic_role' = 'attribute');
ALTER TABLE se_library.medclaims_insight.dim_member ALTER COLUMN `age_band` SET TAGS ('pii' = 'indirect', 'sensitivity' = 'restricted', 'semantic_role' = 'attribute');
ALTER TABLE se_library.medclaims_insight.dim_member ALTER COLUMN `relationship` SET TAGS ('pii' = 'indirect', 'sensitivity' = 'restricted', 'semantic_role' = 'attribute');
ALTER TABLE se_library.medclaims_insight.dim_member ALTER COLUMN `geo_id` SET TAGS ('pii' = 'indirect', 'sensitivity' = 'restricted', 'semantic_role' = 'foreign_key');
ALTER TABLE se_library.medclaims_insight.dim_member ALTER COLUMN `lob_id` SET TAGS ('pii' = 'none', 'sensitivity' = 'internal', 'semantic_role' = 'foreign_key');
ALTER TABLE se_library.medclaims_insight.dim_member ALTER COLUMN `plan_id` SET TAGS ('pii' = 'none', 'sensitivity' = 'internal', 'semantic_role' = 'foreign_key');
ALTER TABLE se_library.medclaims_insight.dim_member ALTER COLUMN `employer_group` SET TAGS ('pii' = 'indirect', 'sensitivity' = 'restricted', 'semantic_role' = 'attribute');
ALTER TABLE se_library.medclaims_insight.dim_member ALTER COLUMN `effective_date` SET TAGS ('pii' = 'indirect', 'sensitivity' = 'restricted', 'semantic_role' = 'attribute');
ALTER TABLE se_library.medclaims_insight.dim_member ALTER COLUMN `termination_date` SET TAGS ('pii' = 'indirect', 'sensitivity' = 'restricted', 'semantic_role' = 'attribute');
ALTER TABLE se_library.medclaims_insight.dim_member ALTER COLUMN `risk_score` SET TAGS ('pii' = 'indirect', 'sensitivity' = 'restricted', 'semantic_role' = 'measure');
ALTER TABLE se_library.medclaims_insight.dim_member ALTER COLUMN `risk_tier` SET TAGS ('pii' = 'indirect', 'sensitivity' = 'restricted', 'semantic_role' = 'attribute');
ALTER TABLE se_library.medclaims_insight.dim_member ALTER COLUMN `pcp_provider_id` SET TAGS ('pii' = 'indirect', 'sensitivity' = 'restricted', 'semantic_role' = 'foreign_key');
ALTER TABLE se_library.medclaims_insight.dim_member ALTER COLUMN `acquisition_cohort` SET TAGS ('pii' = 'indirect', 'sensitivity' = 'restricted', 'semantic_role' = 'attribute');

ALTER TABLE se_library.medclaims_insight.dim_provider SET TAGS ('data_role' = 'dimension', 'synthetic' = 'true', 'domain' = 'health_insurance', 'grain' = 'one_row_per_provider');
ALTER TABLE se_library.medclaims_insight.dim_provider ALTER COLUMN `provider_id` SET TAGS ('pii' = 'none', 'sensitivity' = 'internal', 'semantic_role' = 'key');
ALTER TABLE se_library.medclaims_insight.dim_provider ALTER COLUMN `provider_npi` SET TAGS ('pii' = 'none', 'sensitivity' = 'confidential', 'semantic_role' = 'attribute');
ALTER TABLE se_library.medclaims_insight.dim_provider ALTER COLUMN `provider_name` SET TAGS ('pii' = 'none', 'sensitivity' = 'internal', 'semantic_role' = 'attribute');
ALTER TABLE se_library.medclaims_insight.dim_provider ALTER COLUMN `provider_type` SET TAGS ('pii' = 'none', 'sensitivity' = 'internal', 'semantic_role' = 'attribute');
ALTER TABLE se_library.medclaims_insight.dim_provider ALTER COLUMN `specialty` SET TAGS ('pii' = 'none', 'sensitivity' = 'internal', 'semantic_role' = 'attribute');
ALTER TABLE se_library.medclaims_insight.dim_provider ALTER COLUMN `health_system` SET TAGS ('pii' = 'none', 'sensitivity' = 'internal', 'semantic_role' = 'attribute');
ALTER TABLE se_library.medclaims_insight.dim_provider ALTER COLUMN `geo_id` SET TAGS ('pii' = 'none', 'sensitivity' = 'internal', 'semantic_role' = 'foreign_key');
ALTER TABLE se_library.medclaims_insight.dim_provider ALTER COLUMN `state_code` SET TAGS ('pii' = 'none', 'sensitivity' = 'internal', 'semantic_role' = 'attribute');
ALTER TABLE se_library.medclaims_insight.dim_provider ALTER COLUMN `network_status` SET TAGS ('pii' = 'none', 'sensitivity' = 'internal', 'semantic_role' = 'attribute');

ALTER TABLE se_library.medclaims_insight.dim_service_category SET TAGS ('data_role' = 'dimension', 'synthetic' = 'true', 'domain' = 'health_insurance', 'grain' = 'one_row_per_service_category');
ALTER TABLE se_library.medclaims_insight.dim_service_category ALTER COLUMN `service_category_id` SET TAGS ('pii' = 'none', 'sensitivity' = 'internal', 'semantic_role' = 'key');
ALTER TABLE se_library.medclaims_insight.dim_service_category ALTER COLUMN `service_category` SET TAGS ('pii' = 'none', 'sensitivity' = 'internal', 'semantic_role' = 'attribute');
ALTER TABLE se_library.medclaims_insight.dim_service_category ALTER COLUMN `service_category_rollup` SET TAGS ('pii' = 'none', 'sensitivity' = 'internal', 'semantic_role' = 'attribute');
ALTER TABLE se_library.medclaims_insight.dim_service_category ALTER COLUMN `care_setting` SET TAGS ('pii' = 'none', 'sensitivity' = 'internal', 'semantic_role' = 'attribute');
ALTER TABLE se_library.medclaims_insight.dim_service_category ALTER COLUMN `claim_type` SET TAGS ('pii' = 'none', 'sensitivity' = 'internal', 'semantic_role' = 'attribute');
ALTER TABLE se_library.medclaims_insight.dim_service_category ALTER COLUMN `is_behavioral_health` SET TAGS ('pii' = 'none', 'sensitivity' = 'internal', 'semantic_role' = 'flag');
ALTER TABLE se_library.medclaims_insight.dim_service_category ALTER COLUMN `is_specialty_drug` SET TAGS ('pii' = 'none', 'sensitivity' = 'internal', 'semantic_role' = 'flag');

ALTER TABLE se_library.medclaims_insight.dim_diagnosis SET TAGS ('data_role' = 'dimension', 'synthetic' = 'true', 'domain' = 'health_insurance', 'grain' = 'one_row_per_icd-10-cm_code');
ALTER TABLE se_library.medclaims_insight.dim_diagnosis ALTER COLUMN `diagnosis_id` SET TAGS ('pii' = 'none', 'sensitivity' = 'internal', 'semantic_role' = 'key');
ALTER TABLE se_library.medclaims_insight.dim_diagnosis ALTER COLUMN `icd10_code` SET TAGS ('pii' = 'none', 'sensitivity' = 'internal', 'semantic_role' = 'attribute');
ALTER TABLE se_library.medclaims_insight.dim_diagnosis ALTER COLUMN `diagnosis_description` SET TAGS ('pii' = 'none', 'sensitivity' = 'internal', 'semantic_role' = 'attribute');
ALTER TABLE se_library.medclaims_insight.dim_diagnosis ALTER COLUMN `diagnosis_category` SET TAGS ('pii' = 'none', 'sensitivity' = 'internal', 'semantic_role' = 'attribute');
ALTER TABLE se_library.medclaims_insight.dim_diagnosis ALTER COLUMN `icd10_chapter_letter` SET TAGS ('pii' = 'none', 'sensitivity' = 'internal', 'semantic_role' = 'attribute');
ALTER TABLE se_library.medclaims_insight.dim_diagnosis ALTER COLUMN `is_chronic_category` SET TAGS ('pii' = 'none', 'sensitivity' = 'internal', 'semantic_role' = 'flag');

ALTER TABLE se_library.medclaims_insight.dim_procedure SET TAGS ('data_role' = 'dimension', 'synthetic' = 'true', 'domain' = 'health_insurance', 'grain' = 'one_row_per_procedure_or_drg_code');
ALTER TABLE se_library.medclaims_insight.dim_procedure ALTER COLUMN `procedure_id` SET TAGS ('pii' = 'none', 'sensitivity' = 'internal', 'semantic_role' = 'key');
ALTER TABLE se_library.medclaims_insight.dim_procedure ALTER COLUMN `procedure_code` SET TAGS ('pii' = 'none', 'sensitivity' = 'internal', 'semantic_role' = 'attribute');
ALTER TABLE se_library.medclaims_insight.dim_procedure ALTER COLUMN `code_type` SET TAGS ('pii' = 'none', 'sensitivity' = 'internal', 'semantic_role' = 'attribute');
ALTER TABLE se_library.medclaims_insight.dim_procedure ALTER COLUMN `procedure_description` SET TAGS ('pii' = 'none', 'sensitivity' = 'internal', 'semantic_role' = 'attribute');
ALTER TABLE se_library.medclaims_insight.dim_procedure ALTER COLUMN `procedure_category` SET TAGS ('pii' = 'none', 'sensitivity' = 'internal', 'semantic_role' = 'attribute');

ALTER TABLE se_library.medclaims_insight.fact_member_month SET TAGS ('data_role' = 'fact', 'synthetic' = 'true', 'domain' = 'health_insurance', 'grain' = 'one_row_per_member_per_enrolled_month');
ALTER TABLE se_library.medclaims_insight.fact_member_month ALTER COLUMN `member_month_id` SET TAGS ('pii' = 'none', 'sensitivity' = 'internal', 'semantic_role' = 'key');
ALTER TABLE se_library.medclaims_insight.fact_member_month ALTER COLUMN `month_key` SET TAGS ('pii' = 'none', 'sensitivity' = 'internal', 'semantic_role' = 'foreign_key');
ALTER TABLE se_library.medclaims_insight.fact_member_month ALTER COLUMN `member_id` SET TAGS ('pii' = 'indirect', 'sensitivity' = 'restricted', 'semantic_role' = 'foreign_key');
ALTER TABLE se_library.medclaims_insight.fact_member_month ALTER COLUMN `geo_id` SET TAGS ('pii' = 'none', 'sensitivity' = 'internal', 'semantic_role' = 'foreign_key');
ALTER TABLE se_library.medclaims_insight.fact_member_month ALTER COLUMN `lob_id` SET TAGS ('pii' = 'none', 'sensitivity' = 'internal', 'semantic_role' = 'foreign_key');
ALTER TABLE se_library.medclaims_insight.fact_member_month ALTER COLUMN `plan_id` SET TAGS ('pii' = 'none', 'sensitivity' = 'internal', 'semantic_role' = 'foreign_key');
ALTER TABLE se_library.medclaims_insight.fact_member_month ALTER COLUMN `member_month_count` SET TAGS ('pii' = 'none', 'sensitivity' = 'internal', 'semantic_role' = 'measure');
ALTER TABLE se_library.medclaims_insight.fact_member_month ALTER COLUMN `risk_score` SET TAGS ('pii' = 'indirect', 'sensitivity' = 'restricted', 'semantic_role' = 'measure');
ALTER TABLE se_library.medclaims_insight.fact_member_month ALTER COLUMN `premium_amount` SET TAGS ('pii' = 'none', 'sensitivity' = 'confidential', 'semantic_role' = 'measure');
ALTER TABLE se_library.medclaims_insight.fact_member_month ALTER COLUMN `admin_fee_amount` SET TAGS ('pii' = 'none', 'sensitivity' = 'confidential', 'semantic_role' = 'measure');

ALTER TABLE se_library.medclaims_insight.fact_claim_header SET TAGS ('data_role' = 'fact', 'synthetic' = 'true', 'domain' = 'health_insurance', 'grain' = 'one_row_per_adjudicated_claim');
ALTER TABLE se_library.medclaims_insight.fact_claim_header ALTER COLUMN `claim_id` SET TAGS ('pii' = 'indirect', 'sensitivity' = 'restricted', 'semantic_role' = 'key');
ALTER TABLE se_library.medclaims_insight.fact_claim_header ALTER COLUMN `claim_number` SET TAGS ('pii' = 'direct', 'sensitivity' = 'restricted', 'semantic_role' = 'attribute');
ALTER TABLE se_library.medclaims_insight.fact_claim_header ALTER COLUMN `member_id` SET TAGS ('pii' = 'indirect', 'sensitivity' = 'restricted', 'semantic_role' = 'foreign_key');
ALTER TABLE se_library.medclaims_insight.fact_claim_header ALTER COLUMN `billing_provider_id` SET TAGS ('pii' = 'none', 'sensitivity' = 'internal', 'semantic_role' = 'foreign_key');
ALTER TABLE se_library.medclaims_insight.fact_claim_header ALTER COLUMN `geo_id` SET TAGS ('pii' = 'none', 'sensitivity' = 'internal', 'semantic_role' = 'foreign_key');
ALTER TABLE se_library.medclaims_insight.fact_claim_header ALTER COLUMN `lob_id` SET TAGS ('pii' = 'none', 'sensitivity' = 'internal', 'semantic_role' = 'foreign_key');
ALTER TABLE se_library.medclaims_insight.fact_claim_header ALTER COLUMN `plan_id` SET TAGS ('pii' = 'none', 'sensitivity' = 'internal', 'semantic_role' = 'foreign_key');
ALTER TABLE se_library.medclaims_insight.fact_claim_header ALTER COLUMN `service_category_id` SET TAGS ('pii' = 'none', 'sensitivity' = 'internal', 'semantic_role' = 'foreign_key');
ALTER TABLE se_library.medclaims_insight.fact_claim_header ALTER COLUMN `claim_type` SET TAGS ('pii' = 'none', 'sensitivity' = 'internal', 'semantic_role' = 'attribute');
ALTER TABLE se_library.medclaims_insight.fact_claim_header ALTER COLUMN `claim_form` SET TAGS ('pii' = 'none', 'sensitivity' = 'internal', 'semantic_role' = 'attribute');
ALTER TABLE se_library.medclaims_insight.fact_claim_header ALTER COLUMN `place_of_service` SET TAGS ('pii' = 'none', 'sensitivity' = 'internal', 'semantic_role' = 'attribute');
ALTER TABLE se_library.medclaims_insight.fact_claim_header ALTER COLUMN `service_from_date_key` SET TAGS ('pii' = 'indirect', 'sensitivity' = 'restricted', 'semantic_role' = 'foreign_key');
ALTER TABLE se_library.medclaims_insight.fact_claim_header ALTER COLUMN `service_thru_date_key` SET TAGS ('pii' = 'indirect', 'sensitivity' = 'restricted', 'semantic_role' = 'foreign_key');
ALTER TABLE se_library.medclaims_insight.fact_claim_header ALTER COLUMN `incurred_month_key` SET TAGS ('pii' = 'indirect', 'sensitivity' = 'restricted', 'semantic_role' = 'foreign_key');
ALTER TABLE se_library.medclaims_insight.fact_claim_header ALTER COLUMN `received_date_key` SET TAGS ('pii' = 'none', 'sensitivity' = 'internal', 'semantic_role' = 'foreign_key');
ALTER TABLE se_library.medclaims_insight.fact_claim_header ALTER COLUMN `adjudicated_date_key` SET TAGS ('pii' = 'none', 'sensitivity' = 'internal', 'semantic_role' = 'foreign_key');
ALTER TABLE se_library.medclaims_insight.fact_claim_header ALTER COLUMN `primary_diagnosis_id` SET TAGS ('pii' = 'none', 'sensitivity' = 'restricted', 'semantic_role' = 'foreign_key');
ALTER TABLE se_library.medclaims_insight.fact_claim_header ALTER COLUMN `drg_procedure_id` SET TAGS ('pii' = 'none', 'sensitivity' = 'restricted', 'semantic_role' = 'foreign_key');
ALTER TABLE se_library.medclaims_insight.fact_claim_header ALTER COLUMN `length_of_stay` SET TAGS ('pii' = 'none', 'sensitivity' = 'restricted', 'semantic_role' = 'measure');
ALTER TABLE se_library.medclaims_insight.fact_claim_header ALTER COLUMN `admission_count` SET TAGS ('pii' = 'none', 'sensitivity' = 'restricted', 'semantic_role' = 'measure');
ALTER TABLE se_library.medclaims_insight.fact_claim_header ALTER COLUMN `er_visit_count` SET TAGS ('pii' = 'none', 'sensitivity' = 'restricted', 'semantic_role' = 'measure');
ALTER TABLE se_library.medclaims_insight.fact_claim_header ALTER COLUMN `claim_status` SET TAGS ('pii' = 'none', 'sensitivity' = 'internal', 'semantic_role' = 'attribute');
ALTER TABLE se_library.medclaims_insight.fact_claim_header ALTER COLUMN `denial_reason` SET TAGS ('pii' = 'none', 'sensitivity' = 'internal', 'semantic_role' = 'attribute');
ALTER TABLE se_library.medclaims_insight.fact_claim_header ALTER COLUMN `network_status` SET TAGS ('pii' = 'none', 'sensitivity' = 'internal', 'semantic_role' = 'attribute');
ALTER TABLE se_library.medclaims_insight.fact_claim_header ALTER COLUMN `line_count` SET TAGS ('pii' = 'none', 'sensitivity' = 'restricted', 'semantic_role' = 'measure');
ALTER TABLE se_library.medclaims_insight.fact_claim_header ALTER COLUMN `billed_amount` SET TAGS ('pii' = 'none', 'sensitivity' = 'restricted', 'semantic_role' = 'measure');
ALTER TABLE se_library.medclaims_insight.fact_claim_header ALTER COLUMN `allowed_amount` SET TAGS ('pii' = 'none', 'sensitivity' = 'restricted', 'semantic_role' = 'measure');
ALTER TABLE se_library.medclaims_insight.fact_claim_header ALTER COLUMN `paid_amount` SET TAGS ('pii' = 'none', 'sensitivity' = 'restricted', 'semantic_role' = 'measure');
ALTER TABLE se_library.medclaims_insight.fact_claim_header ALTER COLUMN `member_cost_share` SET TAGS ('pii' = 'none', 'sensitivity' = 'restricted', 'semantic_role' = 'measure');

ALTER TABLE se_library.medclaims_insight.fact_claim_line SET TAGS ('data_role' = 'fact', 'synthetic' = 'true', 'domain' = 'health_insurance', 'grain' = 'one_row_per_claim_service_line');
ALTER TABLE se_library.medclaims_insight.fact_claim_line ALTER COLUMN `claim_line_id` SET TAGS ('pii' = 'indirect', 'sensitivity' = 'restricted', 'semantic_role' = 'key');
ALTER TABLE se_library.medclaims_insight.fact_claim_line ALTER COLUMN `claim_id` SET TAGS ('pii' = 'indirect', 'sensitivity' = 'restricted', 'semantic_role' = 'foreign_key');
ALTER TABLE se_library.medclaims_insight.fact_claim_line ALTER COLUMN `line_number` SET TAGS ('pii' = 'none', 'sensitivity' = 'internal', 'semantic_role' = 'attribute');
ALTER TABLE se_library.medclaims_insight.fact_claim_line ALTER COLUMN `member_id` SET TAGS ('pii' = 'indirect', 'sensitivity' = 'restricted', 'semantic_role' = 'foreign_key');
ALTER TABLE se_library.medclaims_insight.fact_claim_line ALTER COLUMN `rendering_provider_id` SET TAGS ('pii' = 'none', 'sensitivity' = 'internal', 'semantic_role' = 'foreign_key');
ALTER TABLE se_library.medclaims_insight.fact_claim_line ALTER COLUMN `service_date_key` SET TAGS ('pii' = 'indirect', 'sensitivity' = 'restricted', 'semantic_role' = 'foreign_key');
ALTER TABLE se_library.medclaims_insight.fact_claim_line ALTER COLUMN `service_category_id` SET TAGS ('pii' = 'none', 'sensitivity' = 'internal', 'semantic_role' = 'foreign_key');
ALTER TABLE se_library.medclaims_insight.fact_claim_line ALTER COLUMN `diagnosis_id` SET TAGS ('pii' = 'none', 'sensitivity' = 'restricted', 'semantic_role' = 'foreign_key');
ALTER TABLE se_library.medclaims_insight.fact_claim_line ALTER COLUMN `procedure_id` SET TAGS ('pii' = 'none', 'sensitivity' = 'restricted', 'semantic_role' = 'foreign_key');
ALTER TABLE se_library.medclaims_insight.fact_claim_line ALTER COLUMN `units` SET TAGS ('pii' = 'none', 'sensitivity' = 'restricted', 'semantic_role' = 'measure');
ALTER TABLE se_library.medclaims_insight.fact_claim_line ALTER COLUMN `billed_amount` SET TAGS ('pii' = 'none', 'sensitivity' = 'restricted', 'semantic_role' = 'measure');
ALTER TABLE se_library.medclaims_insight.fact_claim_line ALTER COLUMN `allowed_amount` SET TAGS ('pii' = 'none', 'sensitivity' = 'restricted', 'semantic_role' = 'measure');
ALTER TABLE se_library.medclaims_insight.fact_claim_line ALTER COLUMN `deductible_amount` SET TAGS ('pii' = 'none', 'sensitivity' = 'restricted', 'semantic_role' = 'measure');
ALTER TABLE se_library.medclaims_insight.fact_claim_line ALTER COLUMN `copay_amount` SET TAGS ('pii' = 'none', 'sensitivity' = 'restricted', 'semantic_role' = 'measure');
ALTER TABLE se_library.medclaims_insight.fact_claim_line ALTER COLUMN `coinsurance_amount` SET TAGS ('pii' = 'none', 'sensitivity' = 'restricted', 'semantic_role' = 'measure');
ALTER TABLE se_library.medclaims_insight.fact_claim_line ALTER COLUMN `paid_amount` SET TAGS ('pii' = 'none', 'sensitivity' = 'restricted', 'semantic_role' = 'measure');
ALTER TABLE se_library.medclaims_insight.fact_claim_line ALTER COLUMN `line_status` SET TAGS ('pii' = 'none', 'sensitivity' = 'internal', 'semantic_role' = 'attribute');

