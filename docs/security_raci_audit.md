# Security RACI & Audit Documentation

## RACI Matrix (Sample)
| Task                        | Owner      | Steward    | Engineer    | Analyst    |
|-----------------------------|------------|------------|-------------|------------|
| Data Ingestion              | X          |            | X           |            |
| Schema Design               | X          | X          | X           |            |
| Data Quality & Testing      |            | X          | X           | X          |
| Security Policy Management  | X          | X          | X           |            |
| Access Review & Audit       | X          | X          |             |            |
| Data Analysis               |            |            |             | X          |

- **Owner**: Accountable for data and access decisions
- **Steward**: Ensures data quality, compliance, and policy enforcement
- **Engineer**: Implements models, policies, and technical controls
- **Analyst**: Consumes data for business insights

## Audit Artifacts
- **Access Logs**: Snowflake access history, login events, and privilege grants
- **Data Change History**: Table-level change tracking, dbt run logs
- **Policy Assignments**: Masking policy and tag assignments (see security scripts)
- **Review Cadence**: Quarterly access review, annual policy audit

## References
- See security/snowflake_rbac_roles_and_grants.sql and security/snowflake_masking_policies_and_tags.sql for implementation
- dbt run logs and Snowflake ACCOUNT_USAGE views for audit evidence
