CREATE TABLE Orders (
    id SERIAL PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    total_amount NUMERIC(10,2)
);

INSERT INTO Orders (customer_id, order_date, total_amount) VALUES
(1, '2023-05-10', 1200000.00),
(2, '2023-07-22', 850000.00),
(3, '2024-01-15', 2100000.00),
(1, '2024-03-08', 950000.00),
(4, '2024-06-12', 3000000.00),
(5, '2024-09-30', 1500000.00),
(2, '2025-02-14', 700000.00); 

SELECT
    SUM(total_amount) AS total_revenue,
    COUNT(*) AS total_orders,
    AVG(total_amount) AS average_order_value
FROM Orders;

SELECT
    EXTRACT(YEAR FROM order_date) AS order_year,
    SUM(total_amount) AS yearly_revenue
FROM Orders
GROUP BY EXTRACT(YEAR FROM order_date)
ORDER BY order_year;

SELECT
    EXTRACT(YEAR FROM order_date) AS order_year,
    SUM(total_amount) AS yearly_revenue
FROM Orders
GROUP BY EXTRACT(YEAR FROM order_date)
HAVING SUM(total_amount) > 50000000.00; -- 50 triệu

SELECT * FROM Orders
ORDER BY total_amount DESC
LIMIT 5;
