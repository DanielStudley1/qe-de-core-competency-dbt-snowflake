# Snowflake Analytics Pipeline Capstone: Step-by-Step Plan

## 1. Ingestion Plan from S3
- [x] Design S3 bucket/folder layout for raw data
- [x] Define file formats (CSV/Parquet) and partitioning
- [x] Create Snowflake FILE FORMAT and EXTERNAL STAGE
- [x] Write and test COPY INTO scripts for ingestion
- [x] Document error handling and retention policy

## 2. Dimensional Model & Data Contracts
- [x] Design star/snowflake schema (fact/dim tables)
- [x] Write data contract YAMLs (schema, tests, relationships)
- [x] Document trade-offs and contract notes

## 3. dbt Project Structure
- [x] Scaffold dbt folders: bronze, silver, gold
- [x] Create initial dbt models (SQL/Jinja)
- [x] Add seeds, tests, docs, and CI config

## 4. Quality Checks & Observability (Elementary)
- [x] Add Elementary to packages.yml
- [x] Add schema and custom tests
- [X] Run dbt build/test and review Elementary dashboard
- [X] Document test matrix and quality objectives

> Note: Added schema tests for raw email/phone validation, yes/no source values, showmanship levels, and breed accepted values in `stg_cavy` with warning severity for misspellings.

## 5. Security & Governance
- [x] Script RBAC roles and grants
- [x] Implement masking policies and object tags
- [x] Document RACI and audit artifacts

### Masking Policies & Object Tags
- Masking policy created for sensitive columns (e.g., email)
- Object tags applied to columns (PII, NONE)
- See security/snowflake_masking_policies_and_tags.sql for implementation details

### RACI & Audit Documentation
- RACI matrix created for key roles (Owner, Steward, Engineer, Analyst)
- Audit artifacts documented (access logs, data change history, policy assignments)
- See docs/security_raci_audit.md for details

## 6. Cost Monitoring & Optimization
- [x] Set up warehouse usage and query monitoring
- [x] Recommend warehouse sizing, auto-suspend, clustering
- [x] Document cost optimization plan

### Cost Monitoring & Optimization Notes
- ACCOUNT_USAGE views and dbt/Elementary used for monitoring
- Warehouse sizing, auto-suspend, and clustering best practices applied
- Cost optimization plan documented
- See docs/cost_monitoring_optimization.md for details

## 7. Docs, Runbooks & Demo Readiness
- [x] Build glossary, model docs, and ADRs
- [x] Write E2E runbook and demo script
- [x] Document assumptions/decisions log

### Documentation & Demo Notes
- Glossary, model docs, and ADRs compiled
- E2E runbook and demo script provided
- Assumptions and decisions log included
- See docs/docs_runbook_demo.md for details

---

Mark each item as done [x] as you progress. Add notes, links, or code snippets under each section as needed.
