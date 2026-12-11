CREATE TABLE retail_sales (Transaction_ID INT,
Date TIMESTAMP,
Customer_ID VARCHAR(200) PRIMARY KEY,
Gender VARCHAR(100),
Age INT,
Product_Category VARCHAR(200),
Quantity INT,
Price_per_Unit INT,
Total_Amount INT)

COPY retail_sales 
FROM 'C:/retail_sales_dataset.csv'
WITH (FORMAT CSV,
HEADER TRUE,
DELIMITER ',',
ENCODING 'win1252')

SELECT * FROM public.retail_sales

--1.	Identify and remove duplicate records.
SELECT COUNT(*) AS total_rows,
COUNT(DISTINCT customer_id) AS unique_customer_ID,
COUNT(DISTINCT transaction_id) AS unique_transactions_ID
FROM public.retail_sales;
--OUPUT: NO DUPLICATE

--2.	Handle NULL values using COALESCE.
SELECT * FROM public.retail_sales
WHERE
transaction_id IS NULL
OR customer_id IS NULL
OR gender IS NULL
OR age IS NULL
OR product_category IS NULL
OR quantity IS NULL
OR price_per_unit IS NULL
OR total_amount IS NULL

SELECT COALESCE(transaction_id,0) AS transaction_id,
COALESCE(customer_id,'Unknown') AS customer_id,
COALESCE(gender,'Not specified') AS Gender,
COALESCE(product_category,'Uncategorised') AS product_category,
COALESCE(age,0) AS Age,
COALESCE(price_per_unit,0) AS price_per_unit,
COALESCE(total_amount,0) AS total_amount 
FROM public.retail_sales

--3.	Create indexes to improve query performance
CREATE INDEX idx_transaction_id
ON retail_sales(transaction_id)

CREATE INDEX idx_customer_id
ON retail_sales(customer_id)

CREATE INDEX idx_date
ON retail_sales(date)

CREATE INDEX ind_product_category
ON retail_sales(product_category)

SELECT *
FROM pg_indexes
WHERE tablename = 'retail_sales'

--4.	Compare query execution before and after indexing
DROP INDEX idx_customer_id

EXPLAIN ANALYZE
SELECT *
FROM public.retail_sales
WHERE customer_id = 'C001'

CREATE INDEX idx_customer_id
ON retail_sales(customer_id)

EXPLAIN ANALYZE
SELECT *
FROM public.retail_sales
WHERE customer_id = 'C001'

--5.	Calculate total sales revenue.
SELECT * FROM public.retail_sales
SELECT sum(COALESCE(total_amount,0)) AS sales_revenue 
FROM public.retail_sales

SELECT sum(total_amount) FROM retail_sales

--6.	Find average order value.
SELECT sum( total_amount)/count(DISTINCT transaction_id) AS average_order_value
FROM public.retail_sales

--7.	Generate monthly sales trends
SELECT TO_CHAR(date, 'YYYY-MM') AS sales_month,
SUM(total_amount) AS monthly_sales,
COUNT(transaction_id) AS total_transactions
FROM public.retail_sales
GROUP BY TO_CHAR(date, 'YYYY-MM')
ORDER BY sales_month

--8.	Identify months with highest and lowest sales.
SELECT to_char( date,'MM-YYYY') AS MONTH,
sum(total_amount) AS Sales
FROM public.retail_sales
GROUP BY to_char( date,'MM-YYYY')
ORDER BY Sales DESC
LIMIT 1

SELECT to_char( date,'MM-YYYY') AS MONTH,
sum(total_amount) AS Sales
FROM public.retail_sales
GROUP BY to_char( date,'MM-YYYY')
ORDER BY Sales ASC
LIMIT 1

--9.	Display sales summary suitable for a dashboard
SELECT sum((COALESCE(total_amount,0))) AS Total_sales,
count(transaction_id) AS Total_transaction,
count(customer_id) AS total_customers,
max(total_amount) AS highest_transaction,
min(total_amount) AS lowest_transaction,
sum(( COALESCE(quantity,0))) AS total_quantity
FROM public.retail_sales

SELECT product_category,
sum(total_amount) AS total_sales,
sum(quantity) AS total_quantity,
count( * ) AS total_transaction
FROM public.retail_sales
GROUP BY product_category
ORDER BY total_sales DESC

SELECT gender,
sum( total_amount) AS total_amount,
sum(quantity) AS total_quantity,
count(*) AS total_transaction
FROM public.retail_sales
GROUP BY gender
ORDER BY total_amount DESC
