--INVENTORY SETUP PROJECT
--1.	Create tables for products, suppliers, and inventory stock.

CREATE TABLE suppliers (supplier_id INT PRIMARY KEY,
supplier_name VARCHAR(200),
city VARCHAR(200))

CREATE TABLE product (product_id INT PRIMARY KEY ,product_name VARCHAR(200),
category VARCHAR(200),
price INT)

CREATE TABLE inventory (inventory_id INT PRIMARY KEY,
product_id INT REFERENCES product(product_id),
supplier_id INT REFERENCES suppliers(supplier_id),
stock_quantity INT)

--2.	Define primary keys and foreign key relationships.
--suppliers primary key is supplier_id
--product primary key is product_id
--inventory primary key is inventory_id,foreign key is with reference to product_id from products and supplier_id frok suplliers

--3.	Insert inventory records for multiple suppliers.
INSERT INTO public.suppliers (supplier_id,supplier_name,city) VALUES (1,'ABC Traders','Mumbai'),
(2,'Global Supplies','Delhi'),
(3,'Tech Distributors','Bangalore'),
(4,'FreshMart','Chennai'),
(5,'QuickWholesale','Hyderabad')

SELECT * FROM public.suppliers

INSERT INTO public.product (product_id, product_name, category, price)
VALUES
(101, 'Laptop', 'Electronics', 55000),
(102, 'Mouse', 'Electronics', 500),
(103, 'Keyboard', 'Electronics', 1200),
(104, 'Monitor', 'Electronics', 15000),
(105, 'Printer', 'Electronics', 18000)
SELECT * FROM public.product

INSERT INTO public.inventory
(inventory_id, product_id, supplier_id, stock_quantity)
VALUES
(1, 101, 1, 10),
(2, 102, 1, 0),
(3, 103, 2, 25),
(4, 104, 2, 5),
(5, 105, 3, 0),
(6, 101, 3, 8),
(7, 102, 4, 50),
(8, 103, 4, 0),
(9, 104, 5, 12),
(10, 105, 5, 7)
SELECT * FROM public.inventory

--4.	Retrieve products that are out of stock.
SELECT p.product_id, p.product_name,p.category,i.stock_quantity 
FROM public.product p
JOIN public.inventory i
ON p.product_id= i.product_id
WHERE i.stock_quantity =0

--5.	Display supplier-wise product availability.
SELECT s.supplier_id,
s.supplier_name,
s.city,
p.product_name,
i.stock_quantity,
CASE
WHEN i.stock_quantity = 0 THEN 'Out of Stock'
ELSE 'Available'
END AS availability
FROM inventory i
JOIN suppliers s
ON i.supplier_id = s.supplier_id
JOIN product p
ON i.product_id = p.product_id
ORDER BY s.supplier_id