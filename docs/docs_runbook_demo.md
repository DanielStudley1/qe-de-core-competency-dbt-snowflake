# Glossary, Model Docs, and ADRs

## Glossary
- **Fact Table**: Table containing measurable, quantitative data for analysis.
- **Dimension Table**: Table containing descriptive attributes related to fact data.
- **RBAC**: Role-Based Access Control, a method for restricting system access.
- **Masking Policy**: Snowflake feature to obfuscate sensitive data.
- **Clustering Key**: Column(s) used to physically organize data for performance.

## Model Documentation
- dbt model docs generated via `dbt docs generate`
- See `target/index.html` for interactive documentation
- Key models: stg_customers, stg_orders, dim_customers, fct_orders, rpt_sales_by_category

## Architecture Decision Records (ADRs)
- See `dbt_packages/dbt_utils/docs/decisions/` for example ADRs
- ADRs document major technical decisions, rationale, and alternatives
- Example: Use of Medallion Architecture (Bronze/Silver/Gold)

---

# E2E Runbook & Demo Script

## End-to-End Runbook
1. Ingest raw data using dbt seed and COPY INTO
2. Run dbt models: bronze → silver → gold
3. Validate data with dbt test and Elementary
4. Review documentation with `dbt docs serve`
5. Apply security scripts (RBAC, masking, tags)
6. Monitor cost and performance

## Demo Script
- Walk through pipeline steps in dbt Cloud or CLI
- Show data lineage and test results in dbt docs
- Demonstrate security and cost monitoring features

---

# Assumptions & Decisions Log
- All data sources are trusted and pre-cleaned
- Snowflake account has required features enabled
- dbt version >= 1.5, Elementary installed
- Medallion architecture chosen for modularity and scalability
- Security and cost controls are reviewed quarterly
