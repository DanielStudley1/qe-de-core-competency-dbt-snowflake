# Exercise 4: Customer Reviews Analytics

## 🎯 Learning Objectives

By completing this exercise, you will learn how to:

- Design and create seed data with multiple relationships
- Build staging models with data validation logic
- Use dbt_utils package for advanced testing
- Create fact tables for transactional/event data
- Build aggregate reports with multiple metrics
- Implement the complete Bronze → Silver → Gold pipeline

---

## 📋 Scenario

The product team wants to understand customer satisfaction. They need:

1. A way to store and analyze product reviews
2. Average ratings per product
3. Identification of highly-rated and poorly-rated products
4. Customer review activity metrics

Your task is to build the complete data pipeline from raw review data to actionable reports.

---

## Part 1: Bronze Layer (Raw Data)

### Step 1.1: Create the Seed File

Create a new file called `reviews.csv` in the `seeds/` folder.

**Requirements:**

- Include these columns: `review_id`, `product_id`, `customer_id`, `rating`, `review_title`, `review_text`, `review_date`
- `rating` should be an integer from 1 to 5
- Create at least 15-20 reviews to have meaningful aggregations
- Include a mix of ratings (some 5-star, some 1-star, etc.)
- Use `product_id` values that exist in your `products.csv`
- Use `customer_id` values that exist in your `customers.csv`

**Hints:**

- Check `products.csv` and `customers.csv` for valid IDs to reference
- Spread reviews across different products and customers
- Include some products with multiple reviews, some with few
- Use realistic review dates (within the last year or two)

<details>
<summary>💡 Example Data Structure (click to expand if stuck)</summary>

```
review_id,product_id,customer_id,rating,review_title,review_text,review_date
1,101,1,5,Great product!,Exceeded my expectations. Would buy again.,2024-03-15
2,101,2,4,Good value,Nice quality for the price.,2024-03-20
3,102,1,2,Disappointed,Did not work as advertised.,2024-04-01
...
```
</details>

---
