--create table

CREATE  TABLE sample_superstore (Row_ID INT,
Order_ID VARCHAR(100),
Order_Date TIMESTAMP,
Ship_Date TIMESTAMP,
Ship_Mode VARCHAR(100),
Customer_ID VARCHAR(100),
Customer_Name VARCHAR(500),
Segment VARCHAR(100),
Country VARCHAR(100),
City VARCHAR(100),
State VARCHAR(100),
Postal_Code INT,
Region VARCHAR(100),
Product_ID VARCHAR(100),
Category VARCHAR(100),
Sub_Category VARCHAR(500),
Product_Name VARCHAR(500),
Sales FLOAT,
Quantity INT,
Discount FLOAT,
Profit FLOAT)

COPY sample_superstore
FROM 'C:/Sample - Superstore.csv'
WITH (
FORMAT CSV,
HEADER TRUE,
DELIMITER ',',
ENCODING 'win1252')

SELECT * FROM public.sample_superstore

--Display all sales transactions
SELECT sales FROM public.sample_superstore

--Filter sales above a certain amount
SELECT sales FROM public.sample_superstore
WHERE sales>500
ORDER BY sales DESC

--Sort sales by date and total value
SELECT * FROM public.sample_superstore
ORDER BY order_date DESC, sales DESC

SELECT *,sales * quantity AS Total_value FROM public.sample_superstore
ORDER BY order_date DESC, total_value DESC

--Retrieve sales made by a Pete Kriz customer.
SELECT * FROM public.sample_superstore
WHERE customer_name = 'Pete Kriz'

--Identify the top 5 most expensive transactions
SELECT * FROM public.sample_superstore
ORDER BY profit DESC
LIMIT 5
