SELECT
(SELECT COUNT(*) FROM sales WHERE id NOT IN (SELECT MIN(id) FROM sales GROUP BY invoice_id)) AS copies,
(SELECT COUNT(*) FROM customers WHERE email IS NULL) AS customers_without_email,
(SELECT COUNT(*) FROM sales WHERE sale_date > '2025-12-1') AS wrong_dates;
