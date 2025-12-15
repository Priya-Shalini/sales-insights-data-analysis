-- Show all customers
SELECT * FROM customers;

-- Total customers
SELECT COUNT(*) FROM customers;

-- Chennai transactions
SELECT * FROM transactions WHERE market_code = 'Mark001';

-- Distinct products in Chennai
SELECT DISTINCT product_code
FROM transactions
WHERE market_code = 'Mark001';

-- USD transactions
SELECT * FROM transactions WHERE currency = 'USD';

-- Transactions in 2020
SELECT t.*, d.*
FROM transactions t
JOIN date d
ON t.order_date = d.date
WHERE d.year = 2020;

-- Total revenue in 2020
SELECT SUM(t.sales_amount)
FROM transactions t
JOIN date d
ON t.order_date = d.date
WHERE d.year = 2020;

-- Revenue in January 2020
SELECT SUM(t.sales_amount)
FROM transactions t
JOIN date d
ON t.order_date = d.date
WHERE d.year = 2020 AND d.month_name = 'January';

-- Chennai revenue in 2020
SELECT SUM(t.sales_amount)
FROM transactions t
JOIN date d
ON t.order_date = d.date
WHERE d.year = 2020 AND t.market_code = 'Mark001';
