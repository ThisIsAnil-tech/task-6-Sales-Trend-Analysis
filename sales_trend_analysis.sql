# create table

CREATE TABLE IF NOT EXISTS online_sales (
    order_id INTEGER,
    order_date DATE,
    amount REAL,
    product_id INTEGER
);

# insert VALUES

INSERT INTO online_sales VALUES
(1, '2024-01-05', 2500, 101),
(2, '2024-01-10', 1800, 102),
(3, '2024-02-15', 3200, 103),
(4, '2024-02-18', 2100, 104),
(5, '2024-03-05', 4500, 105),
(6, '2024-03-12', 3900, 106),
(7, '2024-04-01', 5100, 107),
(8, '2024-04-10', 4800, 108),
(9, '2024-04-25', 5300, 109),
(10, '2024-05-05', 6200, 110);

# monthly sales trend analysis 

SELECT
    strftime('%Y', order_date) AS year,
    strftime('%m', order_date) AS month,
    COUNT(DISTINCT order_id) AS total_orders,
    SUM(amount) AS total_revenue
FROM online_sales
GROUP BY year, month
ORDER BY year, month;

# Filter by year (2024)

SELECT
    strftime('%m', order_date) AS month,
    COUNT(DISTINCT order_id) AS total_orders,
    SUM(amount) AS total_revenue
FROM online_sales
WHERE strftime('%Y', order_date) = '2024'
GROUP BY month
ORDER BY month;

#Top 3 months by revenue

SELECT
    strftime('%Y', order_date) AS year,
    strftime('%m', order_date) AS month,
    SUM(amount) AS total_revenue
FROM online_sales
GROUP BY year, month
ORDER BY total_revenue DESC
LIMIT 3;

