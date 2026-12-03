-- Tallinn store sales
SELECT * FROM sales
WHERE store_location = 'Tallinn'
ORDER BY sale_date DESC
LIMIT 15;

-- Which columns and data are in the table?
SELECT * 
FROM sales 
LIMIT 10;

-- How many rows are missing customer info?
SELECT COUNT(*) - COUNT(customer_id) AS missing_customer_id
FROM sales;

-- 10 smallest transactions
SELECT * 
FROM sales 
ORDER BY total_price ASC 
LIMIT 10;

-- Summary
-- The sales table contains 15,234 rows and 12 columns.
-- 1.487 rows have a missing customer_id.
-- The largest transaction is 2170.40, while the smallest is -1405.32.
-- Negative values were surprising because they represent refunds.
-- Some records are also missing store_location, shown as NULL, meaning online sales.
