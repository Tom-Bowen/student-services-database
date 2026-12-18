-- Thomas Bowen
-- Student Number: 32026757
-- COMP1004 Database Systems
-- SSOMS - Views and Indexing Script

PRAGMA foreign_keys = ON;

-- =========================================================
-- D. SQL VIEWS
-- =========================================================

-- View 1: Student Orders
-- Provides a simplified list of orders placed by students.
CREATE VIEW student_orders AS
SELECT
    o.order_id,
    u.first_name,
    u.last_name,
    o.order_date,
    o.order_status
FROM orders AS o
JOIN users AS u
    ON o.user_id = u.user_id
WHERE u.user_type = 'Student';

-- Display Student Orders view
SELECT *
FROM student_orders;


-- View 2: Product Sales
-- Summarises the total quantity ordered for each product.
CREATE VIEW product_sales AS
SELECT
    p.product_id,
    p.product_name,
    SUM(oi.quantity) AS total_quantity_sold
FROM products AS p
JOIN order_items AS oi
    ON p.product_id = oi.product_id
GROUP BY p.product_id, p.product_name;

-- Display Product Sales view
SELECT *
FROM product_sales;


-- =========================================================
-- E. INDEXING
-- =========================================================

-- Index on order_date because it is used when searching
-- and filtering orders by date or date range.
CREATE INDEX idx_orders_order_date
ON orders(order_date);

-- Verify that the index exists
PRAGMA index_list('orders');
