-- ============================================================
-- PROJECT  : Flipkart E-Commerce Sales & Operations Analytics
-- YEAR     : 2025
-- DATABASE : flipkart_analytics
-- TABLE    : flipkart_orders
-- PURPOSE  : Data Cleaning, Business Analysis & Feature Engineering
-- ============================================================




-- ============================================================
-- SECTION 00: DATABASE SETUP
-- ============================================================
create database flipkart_analytics ;
use flipkart_analytics;
SHOW TABLES;
select count(*) from flipkart_orders;
select * from flipkart_orders;

DESCRIBE flipkart_orders;

-- ============================================================
-- SECTION 02: DATA CLEANING & DATA TYPE CORRECTION
-- ============================================================


ALTER TABLE flipkart_orders
MODIFY Customer_Pincode VARCHAR(10),
MODIFY Quantity INT,
MODIFY Unit_Price_INR DECIMAL(12,2),
MODIFY Gross_Amount_INR DECIMAL(12,2),
MODIFY Discount_Percent DECIMAL(5,2),
MODIFY Discount_Amount_INR DECIMAL(12,2),
MODIFY Shipping_Fee_INR DECIMAL(12,2),
MODIFY Order_Total_INR DECIMAL(12,2);

-- 2. Check blank and NULL date values


SELECT
    SUM(Shipment_Date = '') AS Blank_Shipment,
    SUM(Actual_Delivery_Date = '') AS Blank_Actual,
    SUM(Return_Date = '') AS Blank_Return,
    SUM(Return_Date IS NULL) AS Null_Return
FROM flipkart_orders;

-- 3. Convert blank date values into NULL

SET SQL_SAFE_UPDATES = 0;

UPDATE flipkart_orders
SET
    Shipment_Date = NULL
WHERE Shipment_Date = '';

UPDATE flipkart_orders
SET
    Actual_Delivery_Date = NULL
WHERE Actual_Delivery_Date = '';

UPDATE flipkart_orders
SET
    Return_Date = NULL
WHERE Return_Date = '';

-- 4. Convert date and time columns

ALTER TABLE flipkart_orders
MODIFY Order_Date DATE NULL,
MODIFY Order_Time TIME NULL,
MODIFY Promised_Delivery_Date DATE NULL,
MODIFY Shipment_Date DATE NULL,
MODIFY Actual_Delivery_Date DATE NULL,
MODIFY Return_Date DATE NULL;

-- 5. Check blank delay and rating values

SELECT
    SUM(Delivery_Delay_Days = '') AS Blank_Delay,
    SUM(Customer_Rating = '') AS Blank_Rating
FROM flipkart_orders;

-- 6. Convert blank values into NULL

update flipkart_orders set	Delivery_Delay_Days = null where Delivery_Delay_Days='';
update flipkart_orders set Customer_Rating = null where Customer_Rating='';

-- 7. Correct delay and rating data types

alter table flipkart_orders modify Delivery_Delay_Days int null, modify Customer_Rating decimal(2,1)null;



-- 1. Overall Business Performance Analysis

-- 1. Total Orders and Total Order Value
select count(Order_ID)as total_orders , sum(Order_Total_INR)as total_INR from flipkart_orders;

select avg(Order_Total_INR) as Average_Order_Value from flipkart_orders;

-- ============================================================
-- SECTION 04: SALES ANALYSIS
-- ============================================================

-- 1. Top 5 Categories by Sales

select Category , sum(Order_Total_INR)as sales from flipkart_orders group by Category order by sales desc limit 5 ;

-- 2. Monthly Sales Analysis

select monthname(Order_Date)as month,sum(Order_Total_INR) as sales from flipkart_orders group by month(Order_Date),MONTHNAME(Order_Date) order by month(Order_Date) asc ;

-- 3. State-wise Sales Analysis

select Customer_State as state , sum(Order_Total_INR)as total_sales from flipkart_orders group by state order by total_sales desc;


select Order_Status,count(*) as total_orders from flipkart_orders group by Order_Status order by total_orders desc;

-- 4. Average Discount by Category

select Category, avg(Discount_Percent)as avg_discount from flipkart_orders group by Category order by avg_discount desc ;


-- ============================================================
-- SECTION 05: ORDER & PAYMENT ANALYSIS
-- ============================================================

select Payment_Method ,count(Order_ID)as total_orders from flipkart_orders group by Payment_Method  order by total_orders desc;

select Payment_Status ,count(Order_ID)as total_orders from flipkart_orders group by Payment_Status order by total_orders desc;

select count(Order_ID)as total_orders , Cancellation_Reason from flipkart_orders  where Order_Status ='Cancelled' group by Cancellation_Reason order by total_orders desc ;

select Return_Reason, count(Return_Reason)as total_returns from flipkart_orders where Order_Status= 'Returned' group by Return_Reason order by total_returns desc;

select  Customer_ID, count(Order_ID)as total_orders, sum(Order_Total_INR)as total_spending from flipkart_orders group by  Customer_ID order by total_spending desc limit 10;

select Customer_ID , count(Order_ID)as total_orders from flipkart_orders group by Customer_ID having total_orders >1;

select count(*)as total_repeated_customers from(select Customer_ID ,count(Order_ID) from flipkart_orders group by Customer_ID having count(Order_ID) >1)as repeated_customers ;

select Product_Name, count(Customer_ID)as total_orders ,sum(Order_Total_INR)as total_sales from flipkart_orders group by Product_Name order by total_sales desc limit 10;

select Brand, count(Order_ID)as total_orders,sum(Order_Total_INR)as total_sales from flipkart_orders group by Brand order by total_sales desc limit 10;

select Customer_City  ,count(Order_ID)as total_orders,sum(Order_Total_INR)as total_sales from flipkart_orders group by Customer_City  order by total_sales desc ;

select Delivery_Partner  ,count(Order_ID)as total_orders,sum(Order_Total_INR)as total_sales from flipkart_orders group by Delivery_Partner  order by total_sales desc ;

-- ============================================================
-- SECTION 10: FEATURE ENGINEERING
-- ============================================================
-- 1. Create Order Category column


ALTER TABLE flipkart_orders
ADD COLUMN Order_Category VARCHAR(20);

UPDATE flipkart_orders
SET Order_Category =
    CASE
        WHEN Order_Total_INR >= 50000 THEN 'High Value'
        WHEN Order_Total_INR >= 10000 THEN 'Medium Value'
        ELSE 'Low Value'
    END;

alter table flipkart_orders add column Delivery_Status varchar(10);
ALTER TABLE flipkart_orders
MODIFY COLUMN Delivery_Status VARCHAR(30);

-- 4. Classify orders based on delivery delay

UPDATE flipkart_orders
SET Delivery_Status =
    CASE
        WHEN Delivery_Delay_Days IS NULL THEN 'Not Delivered / No Data'
        WHEN Delivery_Delay_Days = 0 THEN 'On Time'
        WHEN Delivery_Delay_Days BETWEEN 1 AND 3 THEN 'Slight Delay'
        WHEN Delivery_Delay_Days >= 4 THEN 'High Delay'
    END;
    
-- ============================================================
-- END OF SQL ANALYSIS
-- ============================================================