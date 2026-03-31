-- ============================================================
-- BRIGHT COFFEE SHOP SALES ANALYSIS
-- ============================================================


-- ============================================================
-- SECTION 1: DATA EXPLORATION
-- ============================================================

-- Preview the table
SELECT *
FROM bright_coffee_shop_analysis_case_study
LIMIT 100;

-- Check date range (Jan 2023 - Jun 2023)
SELECT MIN(transaction_date) AS min_date,
       MAX(transaction_date) AS max_date
FROM bright_coffee_shop_analysis_case_study;

-- Count rows, sales, products and stores
SELECT 
      COUNT(*)                        AS number_of_rows,
      COUNT(DISTINCT transaction_id)  AS number_of_sales,
      COUNT(DISTINCT product_id)      AS number_of_products,
      COUNT(DISTINCT store_id)        AS number_of_stores
FROM bright_coffee_shop_analysis_case_study;


-- ============================================================
-- SECTION 2: STORE ANALYSIS
-- ============================================================

-- Store names: Lower Manhattan, Hell's Kitchen, Astoria
SELECT DISTINCT store_location
FROM bright_coffee_shop_analysis_case_study;

-- Revenue per store
SELECT 
      store_location,
      COUNT(DISTINCT transaction_id)              AS number_of_transactions,
      SUM(transaction_qty)                        AS total_units_sold,
      ROUND(SUM(transaction_qty * unit_price), 2) AS total_revenue
FROM bright_coffee_shop_analysis_case_study
GROUP BY store_location
ORDER BY total_revenue DESC;


-- ============================================================
-- SECTION 3: PRODUCT ANALYSIS
-- ============================================================

-- Product categories
SELECT DISTINCT product_category
FROM bright_coffee_shop_analysis_case_study;

-- Product types
SELECT DISTINCT product_type
FROM bright_coffee_shop_analysis_case_study;

-- Product details
SELECT DISTINCT product_detail
FROM bright_coffee_shop_analysis_case_study;

-- Price range
SELECT MIN(unit_price) AS cheapest_price,
       MAX(unit_price) AS most_expensive_price
FROM bright_coffee_shop_analysis_case_study;

-- Revenue by product category
SELECT 
      product_category,
      SUM(transaction_qty)                        AS total_units_sold,
      ROUND(SUM(transaction_qty * unit_price), 2) AS total_revenue
FROM bright_coffee_shop_analysis_case_study
GROUP BY product_category
ORDER BY total_revenue DESC;

-- Top 10 best selling products
SELECT 
      product_detail,
      product_category,
      SUM(transaction_qty)                        AS total_units_sold,
      ROUND(SUM(transaction_qty * unit_price), 2) AS total_revenue
FROM bright_coffee_shop_analysis_case_study
GROUP BY product_detail,
         product_category
ORDER BY total_revenue DESC
LIMIT 10;

-- Bottom 10 underperforming products
SELECT 
      product_detail,
      product_category,
      SUM(transaction_qty)                        AS total_units_sold,
      ROUND(SUM(transaction_qty * unit_price), 2) AS total_revenue
FROM bright_coffee_shop_analysis_case_study
GROUP BY product_detail,
         product_category
ORDER BY total_revenue ASC
LIMIT 10;


-- ============================================================
-- SECTION 4: TIME ANALYSIS
-- ============================================================

-- Daily revenue
SELECT 
      transaction_date,
      DAYNAME(transaction_date)                   AS day_name,
      MONTHNAME(transaction_date)                 AS month_name,
      COUNT(DISTINCT transaction_id)              AS number_of_sales,
      SUM(transaction_qty)                        AS total_units_sold,
      ROUND(SUM(transaction_qty * unit_price), 2) AS revenue_per_day
FROM bright_coffee_shop_analysis_case_study
GROUP BY transaction_date,
         day_name,
         month_name
ORDER BY transaction_date;

-- Monthly revenue
SELECT 
      MONTH(transaction_date)                     AS month_number,
      MONTHNAME(transaction_date)                 AS month_name,
      COUNT(DISTINCT transaction_id)              AS number_of_transactions,
      SUM(transaction_qty)                        AS total_units_sold,
      ROUND(SUM(transaction_qty * unit_price), 2) AS total_revenue
FROM bright_coffee_shop_analysis_case_study
GROUP BY month_number,
         month_name
ORDER BY month_number;

-- Revenue by day of the week
SELECT 
      DAYNAME(transaction_date)                   AS day_name,
      COUNT(DISTINCT transaction_id)              AS number_of_transactions,
      SUM(transaction_qty)                        AS total_units_sold,
      ROUND(SUM(transaction_qty * unit_price), 2) AS total_revenue
FROM bright_coffee_shop_analysis_case_study
GROUP BY day_name
ORDER BY total_revenue DESC;

-- Peak hours (1-hour time buckets)
SELECT 
      HOUR(transaction_time)                      AS hour_of_day,
      COUNT(DISTINCT transaction_id)              AS number_of_transactions,
      SUM(transaction_qty)                        AS total_units_sold,
      ROUND(SUM(transaction_qty * unit_price), 2) AS total_revenue
FROM bright_coffee_shop_analysis_case_study
GROUP BY hour_of_day
ORDER BY hour_of_day;


-- ============================================================
-- SECTION 5: FULL TRANSFORMED TABLE (export to Excel)
-- ============================================================

SELECT 
      transaction_id,
      transaction_date,
      transaction_time,
      transaction_qty,
      store_id,
      store_location,
      product_id,
      unit_price,
      product_category,
      product_type,
      product_detail,
      ROUND(transaction_qty * unit_price, 2)      AS total_amount,
      DAYNAME(transaction_date)                   AS day_name,
      MONTHNAME(transaction_date)                 AS month_name,
      HOUR(transaction_time)                      AS hour_of_day
FROM bright_coffee_shop_analysis_case_study
ORDER BY transaction_date, transaction_time;


-- ============================================================
-- SECTION 6: CEO SUMMARY
-- ============================================================

-- Overall KPIs
SELECT 
      ROUND(SUM(transaction_qty * unit_price), 2) AS total_revenue,
      COUNT(DISTINCT transaction_id)              AS total_transactions,
      SUM(transaction_qty)                        AS total_units_sold,
      COUNT(DISTINCT product_id)                  AS total_products,
      COUNT(DISTINCT store_id)                    AS total_stores
FROM bright_coffee_shop_analysis_case_study;

-- Revenue by store and product category
SELECT 
      store_location,
      product_category,
      ROUND(SUM(transaction_qty * unit_price), 2) AS total_revenue
FROM bright_coffee_shop_analysis_case_study
GROUP BY store_location,
         product_category
ORDER BY store_location,
         total_revenue DESC;