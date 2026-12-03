CREATE TABLE orders (

    "Order ID" VARCHAR(30) PRIMARY KEY,
    "Order Date" DATE,
    "Order Time" TIME,
    "Customer ID" VARCHAR(30),
    "State" VARCHAR(100),
    "City" VARCHAR(100),
    "Dark Store ID" VARCHAR(30),
    "Order Status" VARCHAR(50),
    "Payment Mode" VARCHAR(50),
    "Product Category" VARCHAR(100),
    "Number of Items in Order" INTEGER,
    "Order Value (INR)" NUMERIC(12,2),
    "Discount Applied (INR)" NUMERIC(12,2),
    "Delivery Charge (INR)" NUMERIC(12,2),
    "Final Amount Paid (INR)" NUMERIC(12,2),
    "Cancellation/Return Reason" VARCHAR(255)

);

CREATE TABLE customers (

    "Customer ID" VARCHAR(30) PRIMARY KEY,
    "Customer Name" VARCHAR(100),
    "Gender" VARCHAR(20),
    "Age Group" VARCHAR(20),
    "State" VARCHAR(100),
    "City" VARCHAR(100),
    "City Tier" VARCHAR(30),
    "Signup Date" DATE,
    "Preferred Payment Mode" VARCHAR(50),
    "Total Orders in FY2026-27" INTEGER,
    "Customer Segment" VARCHAR(50),
    "Last Order Date in FY2026-27" DATE

);

	ALTER TABLE orders
	ADD CONSTRAINT fk_customer
	FOREIGN KEY ("Customer ID")
	REFERENCES customers("Customer ID");

-- 1. Overall Dataset Overview

SELECT

    COUNT(DISTINCT "Order ID") AS unique_orders,
    COUNT(DISTINCT "Customer ID") AS unique_customers,
    COUNT(DISTINCT "Product Category") AS total_categories,
    COUNT(DISTINCT "State") AS total_states,
    COUNT(DISTINCT "City") AS total_cities

FROM orders;

-- 2. Order Status Distribution

SELECT
	"Order Status",
	ROUND(COUNT(*)*100/
	SUM(COUNT(*)) OVER(),2) AS orders_pct
	FROM orders
	GROUP BY "Order Status"
	;

-- 3. Duplicate order id check

SELECT
	"Order ID",
	count(*) AS duplicate_count
	FROM orders
	GROUP BY "Order ID"
	HAVING COUNT(*) <1 ;

-- 4. Total Sales & Average Order Value

SELECT
	COUNT(*) AS Total_Sales,
	ROUND(AVG("Final Amount Paid (INR)") ,2) AS avg_order_value
	FROM orders
	WHERE "Order Status" = 'Delivered'

-- 5. Monthly Revenue Analysis

SELECT
	    TO_CHAR("Order Date", 'Mon') AS month,
	    SUM("Final Amount Paid (INR)") AS revenue
	FROM orders
	WHERE "Order Status" = 'Delivered'
	GROUP BY DATE_TRUNC('month', "Order Date"),
	         TO_CHAR("Order Date", 'Mon')
	ORDER BY DATE_TRUNC('month', "Order Date");

-- 6. State wise Revenue

SELECT 
	"State", 
	 SUM("Final Amount Paid (INR)") AS revenue,
	 ROUND(AVG("Final Amount Paid (INR)"),2) AS Avg_order_value
	 FROM orders
	 WHERE "Order Status" = 'Delivered'
	 GROUP BY "State"
	 ORDER BY revenue DESC;

-- 7. Top 10 Cities by Revenue

SELECT 
	"City", 
	 SUM("Final Amount Paid (INR)") AS revenue,
	 ROUND(AVG("Final Amount Paid (INR)"),2) AS Avg_order_value
	 FROM orders
	 WHERE "Order Status" = 'Delivered'
	 GROUP BY "City"
	 ORDER BY revenue DESC
	 LIMIT 10;

-- 8. Monthly Order Trend
	
SELECT
	    TO_CHAR("Order Date", 'Mon') AS month,
	    COUNT(*) AS total_orders
	FROM orders
	GROUP BY DATE_TRUNC('month', "Order Date"),
	         TO_CHAR("Order Date", 'Mon')
	ORDER BY DATE_TRUNC('month', "Order Date");

-- 9. Category-wise Revenue

SELECT
	"Product Category",
	COUNT(*) AS total_orders,
	SUM("Final Amount Paid (INR)") AS revenue,
	ROUND(AVG("Final Amount Paid (INR)"),2) AS Avg_value
	FROM orders
	WHERE "Order Status" = 'Delivered'
	GROUP BY "Product Category"
	ORDER BY revenue DESC
	;

-- 10. Top 10 most buy customers

	WITH customer_orders AS (
	SELECT
	"Customer ID",
	"State",
	COUNT(*) AS total_orders,
	SUM("Final Amount Paid (INR)") AS Amount
	FROM orders
	WHERE "Order Status" = 'Delivered'
	GROUP BY "Customer ID", "State"
	)
	
	SELECT
	ROW_NUMBER() OVER(ORDER BY co.total_orders DESC, co.Amount DESC) AS customer_rank,
	co."Customer ID",
	c."Customer Name",
	co."State",
	co.total_orders,
	co.Amount
	FROM customer_orders AS co
	JOIN customers c
	ON co."Customer ID" = c."Customer ID"
	ORDER BY co.total_orders DESC, co.Amount DESC
	LIMIT 10;




	 