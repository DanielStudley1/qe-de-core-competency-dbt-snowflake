# Exercise 5: Inventory & Supply Chain Analytics (Advanced)

## 🎯 Learning Objectives

By completing this exercise, you will learn how to:

- Design complex multi-table seed data with temporal relationships
- Implement **Slowly Changing Dimensions (SCD Type 2)** for historical tracking
- Use **window functions** for running totals, rankings, and time-series analysis
- Create **incremental models** for efficient processing
- Build **custom macros** for reusable business logic
- Implement **advanced dbt tests** including custom generic tests
- Create a **multi-metric dashboard report** with complex aggregations
- Handle **data anomaly detection** patterns

---

## 📋 Scenario

The operations team needs a comprehensive inventory and supply chain analytics solution. They need to:

1. Track inventory levels over time with historical snapshots
2. Identify stockout risks and reorder points
3. Analyze supplier performance and lead times
4. Calculate inventory turnover and days of supply
5. Detect anomalies in inventory movements

**Business Context:**

- Products have multiple suppliers with different lead times and costs
- Inventory levels change daily through sales, restocks, and adjustments
- Historical inventory data is needed for trend analysis and forecasting
- Supplier performance impacts purchasing decisions

---

## Part 1: Bronze Layer (Complex Seed Data)

### Step 1.1: Create Suppliers Seed File

Create `seeds/suppliers.csv` with supplier information.

**Required Columns:**

- `supplier_id` - Unique identifier
- `supplier_name` - Company name
- `contact_email` - Primary contact
- `country` - Supplier location
- `lead_time_days` - Average delivery lead time
- `reliability_score` - Historical reliability (0.0-1.0)
- `payment_terms_days` - Net payment terms
- `is_preferred` - Preferred supplier flag (true/false)
- `contract_start_date` - When relationship began
- `contract_end_date` - Contract expiration (NULL if ongoing)

**Requirements:**

- Create at least 6 suppliers
- Mix of domestic and international suppliers
- Varying lead times (3-30 days)
