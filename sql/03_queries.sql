-- Thomas Bowen
-- Student Number: 32026757
-- COMP1004 Database Systems
-- SSOMS - Required SQL Queries
-- Based on Assessment 2 Task 6 requirements

PRAGMA foreign_keys = ON;

-- =========================================================
-- A. BASIC QUERIES
-- =========================================================

-- A1. Display all students' details
SELECT *
FROM users
WHERE user_type = 'Student';

-- A2. Display products with price above $100
SELECT product_id, product_name, price
FROM products
WHERE price > 100;

-- A3. Display all orders placed in July 2026
SELECT *
FROM orders
WHERE order_date >= '2026-07-01'
  AND order_date < '2026-08-01';

-- A4. Display all payment details where payment method is Credit Card
SELECT *
FROM payments
WHERE payment_method = 'Credit Card';


-- =========================================================
-- B. JOIN QUERIES
-- =========================================================

-- B1. Display order details ordered by all staff
SELECT
    o.order_id,
    u.first_name,
    u.last_name,
    o.order_date,
    o.order_status
FROM orders AS o
JOIN users AS u
    ON o.user_id = u.user_id
WHERE u.user_type = 'Staff';

-- B2. Display payment information together with order and user information
SELECT
    p.payment_id,
    p.payment_date,
    p.payment_amount,
    p.payment_method,
    p.payment_status,
    o.order_id,
    o.order_date,
    u.user_id,
    u.first_name,
    u.last_name
FROM payments AS p
JOIN orders AS o
    ON p.order_id = o.order_id
JOIN users AS u
    ON o.user_id = u.user_id
ORDER BY p.payment_id;

-- B3. Display products and their categories
SELECT
    p.product_id,
    p.product_name,
    p.price,
    c.category_name
FROM products AS p
JOIN categories AS c
    ON p.category_id = c.category_id
ORDER BY c.category_name, p.product_name;

-- B4. Display student name, order ID and payment method for all completed orders
SELECT
    u.first_name,
    u.last_name,
    o.order_id,
    p.payment_method
FROM users AS u
JOIN orders AS o
    ON u.user_id = o.user_id
JOIN payments AS p
    ON o.order_id = p.order_id
WHERE o.order_status = 'Completed'
  AND u.user_type = 'Student';


-- =========================================================
-- C. AGGREGATE QUERIES
-- =========================================================

-- C1. Calculate total sales amount for each product
SELECT
    p.product_id,
    p.product_name,
    ROUND(SUM(oi.quantity * oi.unit_price), 2) AS total_sales
FROM products AS p
JOIN order_items AS oi
    ON p.product_id = oi.product_id
JOIN orders AS o
    ON oi.order_id = o.order_id
WHERE o.order_status <> 'Cancelled'
GROUP BY p.product_id, p.product_name
ORDER BY total_sales DESC;

-- C2. Calculate the total number of orders placed by each student
SELECT
    u.user_id,
    u.first_name,
    u.last_name,
    COUNT(o.order_id) AS total_orders
FROM users AS u
LEFT JOIN orders AS o
    ON u.user_id = o.user_id
WHERE u.user_type = 'Student'
GROUP BY u.user_id, u.first_name, u.last_name
ORDER BY total_orders DESC, u.last_name;

-- C3. Find users whose total spending is above the average user spending
WITH user_spending AS (
    SELECT
        u.user_id,
        u.first_name,
        u.last_name,
        COALESCE(SUM(
            CASE
                WHEN p.payment_status = 'Successful'
                THEN p.payment_amount
                ELSE 0
            END
        ), 0) AS total_spending
    FROM users AS u
    LEFT JOIN orders AS o
        ON u.user_id = o.user_id
    LEFT JOIN payments AS p
        ON o.order_id = p.order_id
    GROUP BY u.user_id, u.first_name, u.last_name
)
SELECT
    user_id,
    first_name,
    last_name,
    ROUND(total_spending, 2) AS total_spending
FROM user_spending
WHERE total_spending > (
    SELECT AVG(total_spending)
    FROM user_spending
)
ORDER BY total_spending DESC;

-- C4. Display the staff who have placed the highest number of orders
SELECT
    u.user_id,
    u.first_name,
    u.last_name,
    COUNT(o.order_id) AS total_orders
FROM users AS u
JOIN orders AS o
    ON u.user_id = o.user_id
WHERE u.user_type = 'Staff'
GROUP BY u.user_id, u.first_name, u.last_name
HAVING COUNT(o.order_id) = (
    SELECT MAX(order_count)
    FROM (
        SELECT COUNT(o2.order_id) AS order_count
        FROM users AS u2
        JOIN orders AS o2
            ON u2.user_id = o2.user_id
        WHERE u2.user_type = 'Staff'
        GROUP BY u2.user_id
    )
);
