**Sales Trend Analysis – Online Sales Dataset**

** Overview**

This project is part of **Task 6 – Sales Trend Analysis Using Aggregations** from my Data Analyst Internship.
The goal is to analyze **monthly revenue** and **order volume** from the given `online_sales` dataset using SQL aggregation functions.

📂 Dataset

Name: `online_sales`
Description: Contains order-level sales data including:

  * `order_id` → Unique order identifier
  * `order_date` → Date when the order was placed
  * `amount` → Order revenue amount (can have NULL values)
  * `product_id` → Identifier for the purchased product



 💻 Tools Used

* Database: MySQL
* Editor: MySQL Workbench
* **Files in this Repo:**

  * `queries1.sql` → SQL file with all executed queries
  * `online_sales.csv` → Dataset file imported into MySQL
  * `README.md` → This explanation file

---

📊 SQL Queries & Purpose

1️⃣ Monthly Revenue & Order Volume

```sql
SELECT
    DATE_FORMAT(order_date, '%Y-%m-01') AS month,
    SUM(amount)                          AS revenue,
    COUNT(DISTINCT order_id)             AS order_volume
FROM online_sales
GROUP BY DATE_FORMAT(order_date, '%Y-%m-01')
ORDER BY month;
```

Purpose:

* Groups sales data by month
* Calculates total revenue using `SUM()`
* Counts unique orders using `COUNT(DISTINCT order_id)`

---

2️⃣ Monthly Data for a Specific Year (2024)

```sql
SELECT
    DATE_FORMAT(order_date, '%Y-%m-01') AS month,
    SUM(amount)                          AS revenue,
    COUNT(DISTINCT order_id)             AS order_volume
FROM online_sales
WHERE order_date >= '2024-01-01' 
  AND order_date < '2025-01-01'
GROUP BY DATE_FORMAT(order_date, '%Y-%m-01')
ORDER BY month;
```

Purpose:

* Filters records between Jan 2024 and Dec 2024
* Shows monthly revenue & order count for that period

---

3️⃣ Top 3 Months by Revenue

```sql
SELECT
    DATE_FORMAT(order_date, '%Y-%m') AS month_year,
    SUM(amount) AS monthly_revenue
FROM online_sales
GROUP BY DATE_FORMAT(order_date, '%Y-%m')
ORDER BY monthly_revenue DESC
LIMIT 3;
```

Purpose:

* Ranks months by total revenue
* Displays only the top 3 months with highest sales

4️⃣ Handling NULL Values in Revenue

```sql
SELECT
    DATE_FORMAT(order_date, '%Y-%m-01') AS month,
    SUM(COALESCE(amount,0))              AS revenue,
    COUNT(DISTINCT order_id)             AS order_volume
FROM online_sales
GROUP BY DATE_FORMAT(order_date, '%Y-%m-01')
ORDER BY month;
```

Purpose:

* Replaces `NULL` values in `amount` with **0** using `COALESCE()`
* Ensures revenue calculations are accurate


📝 Key Learnings

* GROUP BY is used to summarize data by month.
* SUM() calculates total revenue.
* COUNT(DISTINCT) avoids duplicate order counts.
* COALESCE() helps handle `NULL` values in numeric fields.
* ORDER BY sorts results by month or revenue.
* LIMIT is useful for top-N analysis.


📌 Output Examples

(Example output will vary depending on dataset)

| Month      | Revenue  | Order Volume |
| ---------- | -------- | ------------ |
| 2024-01-01 | 15000.00 | 45           |
| 2024-02-01 | 18000.50 | 53           |
| ...        | ...      | ...          |

-
