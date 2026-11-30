# Flipkart E-Commerce Sales & Operations Analytics

**An End-to-End Data Analytics Project | Excel • Python • MySQL • Power BI**
## 📊 Power BI Dashboard Preview

![Flipkart E-Commerce Dashboard]([https://github.com/nikhil-khamgal/Flipkart-E-Commerce-Sales-Operations-Analytics/blob/main/Flipkart%20E-Commerce%20Sales%20%26%20Operations%20Analytics/Dashboard_Screenshot/Screenshot%202026-11-30%20213001.png?raw=true](https://github.com/nikhil-khamgal/Flipkart-E-Commerce-Sales-Operations-Analytics/blob/main/Flipkart%20E-Commerce%20Sales%20%26%20Operations%20Analytics/Dashboard_Screenshot/Screenshot%202026-11-30%20222221.png))

## Project Overview

This project focuses on analyzing e-commerce sales and operational performance using a structured, Flipkart-style dataset containing 3,000 order records for the year 2025.

The objective was to transform raw order data into meaningful business insights by performing data cleaning, exploratory data analysis, SQL-based business analysis, and interactive dashboard development.

The project covers the complete data analytics workflow, from raw data preparation to business recommendations.

---

## Business Objectives

The key objectives of this project were to:

- Analyze overall sales and order performance.
- Identify high-performing product categories and products.
- Understand monthly sales trends and regional performance.
- Evaluate order status, delivery success, cancellations, and returns.
- Analyze customer payment preferences.
- Identify operational improvement opportunities.
- Build an interactive Power BI dashboard for business monitoring.

---

## Tools & Technologies

| Tool | Purpose |
|---|---|
| Microsoft Excel | Initial data inspection, cleaning, and analysis |
| Python | Data cleaning, exploratory data analysis, and visualization |
| Pandas & NumPy | Data manipulation and numerical analysis |
| Matplotlib & Seaborn | Data visualization |
| MySQL | Data storage, SQL queries, and business analysis |
| Power BI | Interactive dashboard and KPI reporting |

---

## Dataset Description

- **Dataset:** Flipkart-style E-Commerce Orders Dataset
- **Period:** January–December 2025
- **Total Records:** 3,000
- **Original Columns:** 35
- **Data Type:** Synthetic structured order-level data

### Key Dataset Fields

| Category | Important Columns |
|---|---|
| Order Details | Order_ID, Order_Date, Order_Time |
| Customer Details | Customer_ID, Customer_City, Customer_State |
| Product Details | Product_ID, Product_Name, Category, Brand |
| Sales Details | Quantity, Unit_Price_INR, Gross_Amount_INR |
| Discount Details | Discount_Percent, Discount_Amount_INR |
| Order Value | Shipping_Fee_INR, Order_Total_INR |
| Delivery Details | Fulfilment_Type, Delivery_Partner, Order_Status |
| Payment Details | Payment_Method, Payment_Status |
| Customer Feedback | Customer_Rating, Return_Reason |
| Operations | Promised_Delivery_Date, Actual_Delivery_Date, Delivery_Delay_Days |

Additional analytical columns were created, including `Order_Category` and `Delivery_Status`.

---

## Project Workflow

### 1. Microsoft Excel – Data Preparation & Initial Analysis

The raw dataset was inspected and prepared for further analysis.

**Tasks performed:**
- Reviewed the dataset structure and columns.
- Checked total records and column count.
- Identified and checked duplicate records.
- Inspected missing and blank values.
- Reviewed data consistency and formatting.
- Prepared the dataset for Python and SQL analysis.

### 2. Python – Data Cleaning & Exploratory Data Analysis

Python was used to explore the dataset and identify important business patterns.

**Libraries used:**
- Pandas
- NumPy
- Matplotlib
- Seaborn

**Tasks performed:**
- Imported the Excel dataset using Pandas.
- Inspected data types and dataset structure.
- Analyzed missing values and data quality.
- Checked duplicate records.
- Handled date, numerical, and categorical columns.
- Performed descriptive statistical analysis.
- Analyzed sales, products, categories, customers, and order statuses.
- Created visualizations to understand business trends.

### 3. MySQL – Database Management & Business Analysis

The prepared dataset was imported into MySQL for structured querying and business analysis.

**Database:** `flipkart_analytics`  
**Table:** `flipkart_orders`

**Data preparation performed:**
- Corrected column data types.
- Converted blank date values into NULL.
- Handled missing numerical values.
- Converted date and time columns into appropriate SQL data types.
- Created additional analytical columns:
  - `Order_Category`
  - `Delivery_Status`

**SQL concepts used:**
- SELECT and DISTINCT
- WHERE and ORDER BY
- GROUP BY and HAVING
- Aggregate functions: SUM, AVG, COUNT, MIN, MAX
- CASE statements
- Date-based analysis
- Subqueries
- Business-oriented filtering and aggregations

**Business analysis performed:**
- Overall sales and order performance.
- Monthly sales analysis.
- Category and product performance.
- State-wise and city-wise sales.
- Order status distribution.
- Payment method and payment status analysis.
- Cancellation and return reason analysis.
- Customer spending analysis.
- Delivery partner performance by order volume and order value.

### 4. Power BI – Interactive Dashboard Development

An interactive Power BI dashboard was developed to present the major business KPIs and analytical findings.

**Dashboard KPIs:**
- Total Orders
- Total Order Value
- Average Order Value (AOV)
- Delivered Orders
- Delivery Success Rate

**Visualizations included:**
- Monthly Sales Trend
- Category-wise Sales Distribution
- Top 5 Products by Sales
- State-wise Sales Map
- Order Status Analysis
- Payment Method Analysis
- Delivery Partner Analysis

**Interactive Filters / Slicers:**
- Year
- State
- Category
- Order Status

The dashboard also includes key business insights and recommendations to support decision-making.

---

## Key Business Metrics

| KPI | Result |
|---|---:|
| Total Orders | 3,000 |
| Total Order Value | ₹3,30,70,123.65 |
| Average Order Value | ₹11,023.37 |
| Total Quantity | 3,879 |
| Delivered Orders | 2,353 |
| Delivery Success Rate | 78.43% |
| Cancelled Orders | 153 |
| Returned Orders | 103 |

*Note: Total Order Value represents the sum of order values across all order statuses, not only delivered orders.*

---

## Key Business Insights

### 1. Category Performance
- Electronics contributed approximately 77% of the total order value.
- Home & Kitchen and Furniture were the next significant categories.
- Electronics was the dominant category in the dataset.

### 2. Monthly Sales Performance
- December recorded the highest monthly order value at approximately ₹44.80 lakh.
- June recorded the lowest monthly order value at approximately ₹16.23 lakh.
- November recorded the highest number of orders, with 349 orders.

### 3. Regional Performance
- Maharashtra was the highest-performing state, generating approximately ₹62.44 lakh in order value.
- Delhi recorded the highest city-wise order value at approximately ₹35.03 lakh.
- Mumbai recorded the highest city-wise order count, with 315 orders.

### 4. Order & Delivery Performance
- 2,353 orders were delivered successfully.
- The overall delivery success rate was 78.43%.
- 153 orders were cancelled, while 103 orders were returned.

### 5. Payment Analysis
- UPI was the most frequently used payment method, accounting for 1,025 orders (34.17%).
- 2,670 orders had a Paid payment status.

### 6. Cancellation Analysis
- Payment failure was the leading cancellation reason, with 42 cases.
- Seller unavailability and address issues were other important cancellation reasons.

### 7. Return Analysis
- Changed mind was the most common return reason.
- Product not as described and size/fit issues were also significant return reasons.

### 8. Product Performance
- Laptops generated the highest order value among the analyzed products.
- Mixer Grinders recorded the highest order count among the top 10 products by order value.

---

## Business Recommendations

Based on the analysis, the following recommendations were identified:

1. **Improve Delivery Operations:** Investigate delivery failures and delays to improve the 78.43% delivery success rate.
2. **Focus on High-Performing Categories:** Maintain sufficient inventory and strengthen sales strategies for Electronics.
3. **Plan Seasonal Campaigns:** Prepare inventory and promotional activities ahead of high-performing months such as November and December.
4. **Improve Payment Reliability:** Investigate payment failures and strengthen payment gateway processes.
5. **Reduce Product Returns:** Improve product descriptions, images, sizing information, and quality checks.
6. **Optimize Regional Performance:** Study high-performing states and identify opportunities in lower-performing regions.
7. **Improve Seller & Inventory Management:** Monitor stock availability and seller performance to reduce cancellations.

---

## Project Limitations

- The dataset is synthetic and created for portfolio demonstration.
- The analysis reflects only the available 2025 dataset.
- Customer repeat-purchase behavior is limited in the generated dataset.
- Delivery partner comparison primarily focuses on order volume and order value; a complete service-quality comparison was not performed.
- Findings should be treated as analytical observations from this dataset, not actual Flipkart business performance.

---

## Project Structure

```text
Flipkart-E-Commerce-Sales-Operations-Analytics/
│
├── dataset/
│   └── Flipkart_Style_Ecommerce_Orders_2025_3000_Rows.xlsx
│
├── Excel/
│   └── Excel_Analysis.xlsx
│
├── Python/
│   └── Flipkart_Data_Analysis.ipynb
│
├── SQL/
│   └── Flipkart_SQL_Analysis.sql
│
├── PowerBI/
│   └── Flipkart_Analytics_Dashboard.pbix
│
├── Reports/
│   └── SQL_Business_Analysis_Report
│
├── Dashboard_Screenshots/
│   └── Dashboard.png
│
└── README.md
```


---

## Skills Demonstrated

- Data Cleaning & Data Preparation
- Exploratory Data Analysis (EDA)
- Data Manipulation using Pandas and NumPy
- SQL Query Writing and Business Analysis
- Data Visualization
- KPI Development
- Dashboard Development using Power BI
- Business Insight Generation
- Analytical Thinking and Problem Solving

---

## Project Outcome

Successfully completed an end-to-end data analytics project using Excel, Python, MySQL, and Power BI.

The project demonstrates the ability to work with structured datasets, perform data preparation, analyze business performance, write SQL queries, develop interactive dashboards, and translate analytical findings into actionable business recommendations.

**Developed as a Data Analytics Portfolio Project.**
