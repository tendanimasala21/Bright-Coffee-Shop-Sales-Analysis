# ☕ Bright Coffee Shop Sales Analysis

![SQL](https://img.shields.io/badge/SQL-Data%20Analysis-blue)
![Status](https://img.shields.io/badge/Status-Completed-brightgreen)
![Level](https://img.shields.io/badge/Project-Portfolio--Ready-orange)

---

## 📊 Project Overview
This project analyzes transactional sales data from **Bright Coffee Shop** to uncover actionable insights that support business growth and strategic decision-making.

The analysis focuses on identifying revenue drivers, understanding customer purchasing patterns, and evaluating store and product performance using SQL.

---

## 🎯 Business Objectives
- Identify top-performing and underperforming products  
- Analyze revenue trends across time (daily, monthly, hourly)  
- Determine peak business hours  
- Compare performance across store locations  
- Provide data-driven recommendations to improve sales  

---

## 🧩 Methodology

1. **Data Collection**  
   - Dataset provided in Excel format  

2. **Data Preparation**  
   - Converted Excel file to CSV  
   - Loaded data into SQL environment (Databricks)  

3. **Data Cleaning**  
   - Standardized `unit_price` values  
   - Ensured correct data types  

4. **Data Transformation**  
   - Created calculated column:
     ```sql
     total_amount = transaction_qty * unit_price
     ```
   - Extracted additional features:
     - Day Name  
     - Month Name  
     - Hour of Day  

5. **Data Analysis**  
   - Performed aggregations using SQL queries  
   - Grouped data by product, store, and time  

6. **Data Visualization**  
   - Exported processed data to Excel  
   - Created charts and dashboards  

---

## 🏗️ Data Architecture
