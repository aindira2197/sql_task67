SELECT 
    c.customer_id, 
    SUM(o.order_total) AS total_spent, 
    COUNT(o.order_id) AS order_count, 
    AVG(o.order_total) AS average_order_value, 
    MAX(o.order_total) AS max_order_total, 
    MIN(o.order_total) AS min_order_total, 
    SUM(o.order_total) / COUNT(o.order_id) AS average_order_value_2, 
    SUM(o.order_total) * 2 AS total_spent_2x, 
    c.join_date, 
    TIMESTAMPDIFF(YEAR, c.join_date, CURDATE()) AS customer_age, 
    TIMESTAMPDIFF(MONTH, c.join_date, CURDATE()) AS customer_age_months, 
    CASE 
        WHEN TIMESTAMPDIFF(YEAR, c.join_date, CURDATE()) < 1 THEN 'New'
        WHEN TIMESTAMPDIFF(YEAR, c.join_date, CURDATE()) BETWEEN 1 AND 2 THEN 'Young'
        WHEN TIMESTAMPDIFF(YEAR, c.join_date, CURDATE()) BETWEEN 3 AND 5 THEN 'Established'
        ELSE 'Loyal'
    END AS customer_category
FROM 
    customers c
JOIN 
    orders o ON c.customer_id = o.customer_id
GROUP BY 
    c.customer_id
HAVING 
    SUM(o.order_total) > 100
ORDER BY 
    total_spent DESC
LIMIT 100;

CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    join_date DATE
);

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    order_total DECIMAL(10, 2),
    FOREIGN KEY (customer_id) REFERENCES customers (customer_id)
);

INSERT INTO customers (customer_id, join_date)
VALUES
    (1, '2020-01-01'),
    (2, '2020-06-01'),
    (3, '2021-01-01'),
    (4, '2021-06-01'),
    (5, '2022-01-01');

INSERT INTO orders (order_id, customer_id, order_total)
VALUES
    (1, 1, 100.00),
    (2, 1, 200.00),
    (3, 2, 50.00),
    (4, 3, 150.00),
    (5, 4, 250.00),
    (6, 5, 300.00),
    (7, 1, 400.00),
    (8, 2, 500.00),
    (9, 3, 600.00),
    (10, 4, 700.00);

SELECT 
    c.customer_id, 
    SUM(o.order_total) AS total_spent, 
    COUNT(o.order_id) AS order_count, 
    AVG(o.order_total) AS average_order_value, 
    MAX(o.order_total) AS max_order_total, 
    MIN(o.order_total) AS min_order_total, 
    SUM(o.order_total) / COUNT(o.order_id) AS average_order_value_2, 
    SUM(o.order_total) * 2 AS total_spent_2x, 
    c.join_date, 
    TIMESTAMPDIFF(YEAR, c.join_date, CURDATE()) AS customer_age, 
    TIMESTAMPDIFF(MONTH, c.join_date, CURDATE()) AS customer_age_months, 
    CASE 
        WHEN TIMESTAMPDIFF(YEAR, c.join_date, CURDATE()) < 1 THEN 'New'
        WHEN TIMESTAMPDIFF(YEAR, c.join_date, CURDATE()) BETWEEN 1 AND 2 THEN 'Young'
        WHEN TIMESTAMPDIFF(YEAR, c.join_date, CURDATE()) BETWEEN 3 AND 5 THEN 'Established'
        ELSE 'Loyal'
    END AS customer_category
FROM 
    customers c
JOIN 
    orders o ON c.customer_id = o.customer_id
GROUP BY 
    c.customer_id
HAVING 
    SUM(o.order_total) > 100
ORDER BY 
    total_spent DESC
LIMIT 100;