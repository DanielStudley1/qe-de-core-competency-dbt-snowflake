# Exercise 1: Product Categories Analytics

## 🎯 Learning Objectives

By completing this exercise, you will learn how to:

- Create seed files (Bronze layer)
- Define sources in YAML configuration
- Build staging models using `{{ source() }}` (Silver layer)
- Write schema tests for data quality
- Create dimension tables and reports using `{{ ref() }}` (Gold layer)
- Run the complete dbt workflow

---

## 📋 Scenario

The e-commerce team wants to analyze sales by product category. Currently, products exist in the database but there's no category information. Your task is to:

1. Add category data to the Bronze layer
2. Clean and stage it in the Silver layer
3. Create a dimension table and sales report in the Gold layer

---

## Part 1: Bronze Layer (Raw Data)

### Step 1.1: Create the Seed File

Create a new file called `categories.csv` in the `seeds/` folder.

**Requirements:**

- Include these columns: `category_id`, `category_name`, `department`, `created_at`
- Create at least 5 categories that make sense for an e-commerce store
- Use realistic data (e.g., Electronics, Clothing, Home & Garden, etc.)

**Hints:**

- Look at existing seed files like `products.csv` for format reference
- Use consistent date formatting (YYYY-MM-DD)
- `category_id` should be unique integers

<details>
<summary>💡 Example Data Structure (click to expand if stuck)</summary>

```
category_id,category_name,department,created_at
1,Laptops,Electronics,2023-01-15
2,Smartphones,Electronics,2023-01-15
...
```

</details>

### Step 1.2: Load the Seed Data

Run the following command to load your CSV into Snowflake:

```bash
# ...
