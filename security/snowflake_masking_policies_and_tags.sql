-- Snowflake Masking Policy Example
CREATE OR REPLACE MASKING POLICY security.email_masking_policy AS (val STRING) RETURNS STRING ->
    CASE
        WHEN CURRENT_ROLE() IN ('SYSADMIN', 'DATA_ENGINEER', 'DATA_SCIENTIST') THEN val
        ELSE '***MASKED***'
    END;

-- Apply masking policy to a column
ALTER TABLE silver.stg_customers MODIFY COLUMN email SET MASKING POLICY security.email_masking_policy;

-- Object Tag Example
CREATE OR REPLACE TAG security.sensitive_data_tag ALLOWED_VALUES 'PII', 'NONE';

-- Tag columns as PII
ALTER TABLE silver.stg_customers MODIFY COLUMN email SET TAG security.sensitive_data_tag = 'PII';
ALTER TABLE silver.stg_customers MODIFY COLUMN phone_number SET TAG security.sensitive_data_tag = 'PII';

-- Tag columns as not sensitive
ALTER TABLE silver.stg_customers MODIFY COLUMN customer_id SET TAG security.sensitive_data_tag = 'NONE';
