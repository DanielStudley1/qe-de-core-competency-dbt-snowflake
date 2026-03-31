# Test Matrix for dbt + Snowflake Project

This test matrix documents all data quality and transformation tests applied to the project, including seed, staging (silver), and business (gold) layers.

| Layer   | Model/Table                | Column           | Test Type                    | Test Expression / Values Checked                                  |
|---------|----------------------------|------------------|------------------------------|-------------------------------------------------------------------|
| Silver  | Test_Show_Data_2026        | ContactPhone     | expression_is_true           | regexp_like(trim({{ column_name }}), '^[0-9\(\)\- \+]{7,20}$') |
| Silver  | Test_Show_Data_2026        | CostumeContest   | expression_is_true           | lower(trim({{ column_name }})) in ('yes','y','true','1','no','n','false','0') |
| Silver  | Test_Show_Data_2026        | ShowmanshipOnly  | expression_is_true           | lower(trim({{ column_name }})) in ('yes','y','true','1','no','n','false','0') |
| Silver  | Test_Show_Data_2026        | ShowmanshipLevel | expression_is_true           | lower(trim({{ column_name }})) in ('cloverbud','junior','intermediate','senior') |
| Silver  | Test_Winter_Show_2026      | ContactPhone     | expression_is_true           | regexp_like(trim({{ column_name }}), '^[0-9\(\)\- \+]{7,20}$') |
| Silver  | Test_Winter_Show_2026      | CostumeContest   | expression_is_true           | lower(trim({{ column_name }})) in ('yes','y','true','1','no','n','false','0') |
| Silver  | Test_Winter_Show_2026      | ShowmanshipOnly  | expression_is_true           | lower(trim({{ column_name }})) in ('yes','y','true','1','no','n','false','0') |
| Silver  | Test_Winter_Show_2026      | ShowmanshipLevel | expression_is_true           | lower(trim({{ column_name }})) in ('cloverbud','junior','intermediate','senior') |

## Notes
- All tests use dbt_utils.expression_is_true for flexible validation.
- The matrix can be extended to include gold and bronze layer tests as needed.
- See models/silver/_silver_schema.yml for YAML source.
