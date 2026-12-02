-- "Try it yourself" queries:
U1 step 5:
SELECT sale_id, total_price AS total
FROM sales
ORDER BY total_price ASC
LIMIT 5;

Result: The query shows 5 smallest sales.

U2 step 6:

SELECT COUNT(*) AS tartu_customers
FROM customers
WHERE city = 'Tartu';

Result: The query shows how many customers are from Tartu.

U3 step 6:

SELECT COUNT(*) AS products,
       COUNT(DISTINCT category) AS categories,
       COUNT(*) - COUNT(category) AS price_missing
FROM products;

Result: The query shows how many products, categories and missing prices there are in the table products.

-- Toomas's Report:
-- Question: How many duplicates are there?
Query: 
SELECT COUNT(*) AS all_rows,
COUNT(DISTINCT invoice_id) AS invoices,
COUNT(*) - COUNT(DISTINCT invoice_id) AS extra_copies
FROM sales;

Result (number or first row): 5116
What it tells Toomas: Out of all invoices, it has 5116 duplicates.

-- Question: Are there any empty values?
Query: 

SELECT COUNT(*) AS guest_rows
FROM sales
WHERE customer_id IS NULL;

Result (number or first row): 1487
What it tells Toomas: There are 1487 clients in the sales record for whom no information is available.

-- Question: What are the 10 largest sales?
Query: 
SELECT sale_id, customer_id, total_price
FROM sales
ORDER BY total_price DESC
LIMIT 10;

Result (number or first row): 2170,40
What it tells Toomas: The query gives a table with 10 largest sales.

-- Question: How many sales are 0 euros or less?
Query: 
SELECT
COUNT(*) AS non_positive_sales_rows,
COUNT(distinct invoice_id) AS distinct_invoices
FROM sales
WHERE total_price <= 0;

Result (number or first row): 305, 302
What it tells Toomas: There are 305 rows with 302 negative invoices (refunds)

-- Message to Toomas:
Our table has 15234 rows, and 5116 of them are duplicates.
1487 sales rows have no customer.
The largest sale was 2170.40 euros and it is in the table 2 times.
305 sales rows are 0 euros or less; these are refunds.
