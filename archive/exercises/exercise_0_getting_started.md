# Exercise 0: Getting Started with dbt

## 🎯 Learning Objectives

By completing this exercise, you will learn how to:

- Run basic dbt commands
- Understand the Medallion Architecture (Bronze → Silver → Gold)
- Explore existing models and their relationships
- View dbt documentation and lineage graphs

**No coding required!** This exercise is all about exploring and understanding.

---

## 📋 Prerequisites

Before starting, make sure you have:

- [ ] Completed the setup in [QUICKSTART.md](../QUICKSTART.md)
- [ ] A working connection to Snowflake
- [ ] dbt installed and configured

---

## Part 1: Explore the Project Structure

### Step 1.1: Look Around

Take a few minutes to explore the folder structure:

```
dbt-project/
├── seeds/           ← Bronze: Raw CSV data files
├── models/
│   ├── bronze/      ← Source definitions (where raw data lives)
│   ├── silver/      ← Staging models (cleaned data)
│   └── gold/        ← Business-ready models (reports & dimensions)
└── dbt_project.yml  ← Project configuration
```

**🤔 Questions to answer:**

1. How many CSV files are in the `seeds/` folder?
2. How many staging models (files starting with `stg_`) are in `models/silver/`?
3. What types of models are in `models/gold/`? (hint: look at prefixes like `dim_`, `fct_`, `rpt_`)

<details>
<summary>💡 Answers (click to expand)</summary>

1. There are 5 seed files: `customers.csv`, `orders.csv`, `order_items.csv`, `products.csv`, `marketing_campaigns.csv`
2. There are 5 staging models: `stg_customers.sql`, `stg_orders.sql`, `stg_order_items.sql`, `stg_products.sql`, `stg_marketing_campaigns.sql`
3. Gold models include:
   - `dim_` (dimension): `dim_customers.sql`
   - `fct_` (fact): `fct_orders.sql`, `fct_order_items.sql`
   - `rpt_` (report): `rpt_customer_metrics.sql`, `rpt_product_performance.sql`

</details>

---
