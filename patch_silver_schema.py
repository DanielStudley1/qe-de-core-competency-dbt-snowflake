from pathlib import Path
path = Path('models/silver/_silver_schema.yml')
text = path.read_text()
old1 = """  - name: Test_Show_Data_2026
    columns:
      - name: Email
        tests:
          - dbt_utils.expression_is_true:
              expression: "regexp_like(lower(trim(email)), '^[a-z0-9._%+-]+@[a-z0-9.-]+\\.[a-z]{2,}$')"
      - name: ContactEmail
        tests:
          - dbt_utils.expression_is_true:
              expression: "regexp_like(lower(trim(contactemail)), '^[a-z0-9._%+-]+@[a-z0-9.-]+\\.[a-z]{2,}$')"
      - name: ContactPhone
        tests:
          - dbt_utils.expression_is_true:
              expression: "regexp_like(trim(contactphone), '^[0-9\\(\\)\\- \\+]{7,20}$')"
      - name: Club
        tests:
          - dbt_utils.expression_is_true:
              expression: "lower(trim(club)) in ('yes','y','true','1','no','n','false','0')"
      - name: Novice
        tests:
          - dbt_utils.expression_is_true:
              expression: "lower(trim(novice)) in ('yes','y','true','1','no','n','false','0')"
      - name: CostumeContest"""
new1 = old1.replace("      - name: Novice\n", "      - name: Cloverbud\n        tests:\n          - dbt_utils.expression_is_true:\n              expression: \"lower(trim(cloverbud)) in ('yes','y','true','1','no','n','false','0')\"\n      - name: Novice\n")
old2 = old1.replace('Test_Show_Data_2026', 'Test_Winter_Show_2026')
new2 = old2.replace("      - name: Novice\n", "      - name: Cloverbud\n        tests:\n          - dbt_utils.expression_is_true:\n              expression: \"lower(trim(cloverbud)) in ('yes','y','true','1','no','n','false','0')\"\n      - name: Novice\n")
if old1 not in text:
    raise SystemExit('old1 pattern not found')
if old2 not in text:
    raise SystemExit('old2 pattern not found')
text = text.replace(old1, new1, 1)
text = text.replace(old2, new2, 1)
path.write_text(text)
print('patched')
