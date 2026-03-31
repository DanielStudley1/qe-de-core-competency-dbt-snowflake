# Dimensional Model Schema Summary

| Table                   | Type        | Description                                      |
|-------------------------|-------------|--------------------------------------------------|
| dim_exhibitor           | Dimension   | Exhibitor details (name, county, age, club, etc.)|
| dim_cavy                | Dimension   | Cavy (guinea pig) details (tag, breed, sex, etc.)|
| dim_show                | Dimension   | Show event details (name, date, location)        |
| dim_showmanship         | Dimension   | Showmanship level, division, awards              |
| fct_show_entries        | Fact        | Each cavy entry in a show (links all dimensions) |
| fct_showmanship_result  | Fact        | Showmanship results per exhibitor/show           |

**Notes:**
- Fact tables reference dimension tables by surrogate keys.
- This structure supports flexible reporting and analytics (e.g., by exhibitor, show, cavy, or showmanship division).

# Data Ingestion & S3 Layout Documentation

## S3 Layout & Naming Conventions
- **Bucket:** `s3://cavy-show-raw-data/2026/guinea_pig_show/registration/`
- **File Naming:**
  - `show_registration_YYYY-MM-DD.csv` (pre-registered)
  - `show_registration_YYYY-MM-DD-dayof.csv` (day-of-show)
- **Partitioning:** By year and show, e.g., `2026/guinea_pig_show/registration/`

## File Format Details
- **Format:** CSV
- **Delimiter:** Comma
- **Header Row:** Yes (SKIP_HEADER = 1)
- **Quoting:** Fields optionally enclosed by quotes
- **Encoding:** UTF-8

## Ingestion Process
- **Snowflake FILE FORMAT:**
  ```sql
  CREATE FILE FORMAT cavy_csv_format
    TYPE = 'CSV'
    FIELD_OPTIONALLY_ENCLOSED_BY = '"'
    SKIP_HEADER = 1;
  ```
- **Snowflake EXTERNAL STAGE:**
  ```sql
  CREATE STAGE cavy_s3_stage
    URL = 's3://cavy-show-raw-data/2026/guinea_pig_show/registration/'
    FILE_FORMAT = cavy_csv_format
    STORAGE_INTEGRATION = my_s3_integration;
  ```
- **COPY INTO Command:**
  ```sql
  COPY INTO raw.show_registration
  FROM @cavy_s3_stage
  PATTERN = '.*show_registration_YYYY-MM-DD.*\\.csv'
  FILE_FORMAT = (FORMAT_NAME = cavy_csv_format)
  ON_ERROR = 'CONTINUE';
  ```
- **Ingestion Trigger:**
  - Manual (run COPY INTO after upload) or automated (S3 event/Lambda/Snowflake task)

## Schema/Contract
- **Columns:** As defined in the registration CSV (document expected columns, types, required/optional)

## Retention & Partitioning
- **Retention:** [Define retention policy, e.g., 90 days, archive after show]
- **Partitioning:** By year/show for efficient access and management

## Notes
- Update this section as the ingestion process or file layout evolves.



178 x 11
erDiagram

# Building a Data Pipeline with Guinea Pig Show Data

## 1. Entity-Relationship Diagram

```mermaid
erDiagram
  EXHIBITOR {
    int ExhibitorID PK
    string Name
    string County
    int Age
    int Grade
    string 4HClub
    boolean Novice
    string ContactEmail
    string ContactPhone
  }
  SHOW {
    int ShowID PK
    string Name
    date Date
    string Location
  }
  EXHIBITOR_SHOW {
    int ExhibitorShowID PK
    int ExhibitorID FK
    int ShowID FK
    string ShowmanshipLevel
    boolean CostumeContest
    boolean ShowmanshipOnly
    boolean Novice
    string Division
  }
  CAVY {
    int CavyID PK
    string Tag
    string Breed
    string Sex
    string Variety
    string AgeClass
    int OwnerExhibitorID FK
  }
  EXHIBITOR_SHOW_CAVY {
    int ExhibitorShowCavyID PK
    int ExhibitorShowID FK
    int CavyID FK
  }
  SHOWMANSHIP_RESULT {
    int ShowmanshipResultID PK
    int ExhibitorShowID FK
    string Division
    string Award
  }
  EXHIBITOR ||--o{ CAVY : owns
  EXHIBITOR ||--o{ EXHIBITOR_SHOW : attends
  SHOW ||--o{ EXHIBITOR_SHOW : hosts
  EXHIBITOR_SHOW ||--o{ EXHIBITOR_SHOW_CAVY : brings
  CAVY ||--o{ EXHIBITOR_SHOW_CAVY : entered
  EXHIBITOR_SHOW ||--o{ SHOWMANSHIP_RESULT : results
```

## 2. Table Descriptions

- **EXHIBITOR**: Each participant, with demographic and contact info.
- **SHOW**: Each event, with name, date, and location.
- **EXHIBITOR_SHOW**: An exhibitor’s participation in a show, including showmanship level, division, and contest flags.
- **CAVY**: Each guinea pig, with breed, sex, variety, age class, and owner.
- **EXHIBITOR_SHOW_CAVY**: Which cavies an exhibitor brings to a show.
- **SHOWMANSHIP_RESULT**: Results for showmanship, including division and award.

## 3. Key Design Decisions

- **Normalization**: Avoids data duplication, supports flexible queries (e.g., all shows for an exhibitor, all cavies at a show).
- **Star/Snowflake Pattern**: Fact table is EXHIBITOR_SHOW_CAVY, with dimensions for EXHIBITOR, SHOW, and CAVY.
- **Extensibility**: Supports multiple shows, multiple cavies per exhibitor, and detailed showmanship tracking.

## 4. Assumptions & Decisions Log

- [Add your project assumptions and key decisions here for traceability.]
