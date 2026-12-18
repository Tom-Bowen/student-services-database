-- Thomas Bowen
-- Student Number: 32026757
-- COMP1004 Database Systems
-- SSOMS - Sample Data Insertion Script

PRAGMA foreign_keys = ON;

-- USERS
INSERT INTO users (user_id, first_name, last_name, email, phone, user_type) VALUES
(1, 'Thomas', 'Bowen', 'thomas.bowen@student.nd.edu.au', '0400000001', 'Student'),
(2, 'Sarah', 'Nguyen', 'sarah.nguyen@student.nd.edu.au', '0400000002', 'Student'),
(3, 'James', 'Wilson', 'james.wilson@student.nd.edu.au', '0400000003', 'Student'),
(4, 'Emily', 'Chen', 'emily.chen@student.nd.edu.au', '0400000004', 'Student'),
(5, 'Daniel', 'Smith', 'daniel.smith@student.nd.edu.au', '0400000005', 'Student'),
(6, 'Olivia', 'Brown', 'olivia.brown@student.nd.edu.au', '0400000006', 'Student'),
(7, 'Michael', 'Lee', 'michael.lee@nd.edu.au', '0400000007', 'Staff'),
(8, 'Jessica', 'Taylor', 'jessica.taylor@nd.edu.au', '0400000008', 'Staff'),
(9, 'David', 'Martin', 'david.martin@nd.edu.au', '0400000009', 'Staff'),
(10, 'Rachel', 'White', 'rachel.white@nd.edu.au', '0400000010', 'Staff');

-- CATEGORIES
INSERT INTO categories (category_id, category_name, description) VALUES
(1, 'Textbooks', 'University textbooks and reference books'),
(2, 'Stationery', 'Pens, notebooks and other study supplies'),
(3, 'Merchandise', 'University branded merchandise and clothing'),
(4, 'Sports and Gym', 'Sports clothing and gym-related products');

-- PRODUCTS
INSERT INTO products (product_id, product_name, description, price, stock_quantity, category_id) VALUES
(1, 'Database Systems Textbook', 'Introduction to database systems', 120.00, 15, 1),
(2, 'Programming Fundamentals', 'Introductory programming textbook', 105.00, 12, 1),
(3, 'Algorithms Reference Book', 'Reference book for algorithms', 135.00, 8, 1),
(4, 'A4 Notebook', '200 page university notebook', 8.50, 50, 2),
(5, 'Pen Pack', 'Pack of five black pens', 6.00, 75, 2),
(6, 'USB Drive 32GB', 'USB drive for study files', 15.00, 30, 2),
(7, 'UNDA Hoodie', 'University branded hoodie', 65.00, 20, 3),
(8, 'UNDA T-Shirt', 'University branded T-shirt', 35.00, 25, 3),
(9, 'Gym Towel', 'University gym towel', 20.00, 18, 4),
(10, 'Sports Bottle', 'Reusable sports water bottle', 18.00, 40, 4);

-- ORDERS
INSERT INTO orders (order_id, user_id, order_date, order_status) VALUES
(101, 1, '2026-07-03', 'Completed'),
(102, 2, '2026-07-08', 'Completed'),
(103, 3, '2026-07-12', 'Processing'),
(104, 4, '2026-07-17', 'Completed'),
(105, 5, '2026-07-22', 'Cancelled'),
(106, 6, '2026-07-28', 'Confirmed'),
(107, 7, '2026-08-04', 'Completed'),
(108, 8, '2026-08-15', 'Completed'),
(109, 9, '2026-09-02', 'Pending'),
(110, 7, '2026-09-12', 'Completed');

-- ORDER ITEMS
INSERT INTO order_items (order_item_id, order_id, product_id, quantity, unit_price) VALUES
(1, 101, 1, 1, 120.00),
(2, 101, 4, 2, 8.50),
(3, 101, 5, 1, 6.00),
(4, 102, 2, 1, 105.00),
(5, 102, 7, 1, 65.00),
(6, 103, 3, 1, 135.00),
(7, 103, 6, 2, 15.00),
(8, 104, 4, 3, 8.50),
(9, 104, 8, 1, 35.00),
(10, 105, 7, 1, 65.00),
(11, 105, 9, 2, 20.00),
(12, 106, 1, 1, 120.00),
(13, 106, 10, 2, 18.00),
(14, 107, 3, 1, 135.00),
(15, 107, 5, 2, 6.00),
(16, 108, 7, 2, 65.00),
(17, 108, 10, 1, 18.00),
(18, 109, 6, 1, 15.00),
(19, 110, 2, 1, 105.00),
(20, 110, 4, 2, 8.50);

-- MEMBERSHIP PLANS
INSERT INTO membership_plans (membership_plan_id, plan_name, price, duration_months) VALUES
(1, '1 Month Gym Membership', 45.00, 1),
(2, '3 Month Gym Membership', 120.00, 3),
(3, '6 Month Gym Membership', 220.00, 6),
(4, '12 Month Gym Membership', 400.00, 12);

-- MEMBERSHIPS
INSERT INTO memberships
(membership_id, user_id, membership_plan_id, start_date, end_date, membership_status) VALUES
(1, 1, 4, '2026-07-01', '2027-06-30', 'Active'),
(2, 2, 2, '2026-01-01', '2026-03-31', 'Expired'),
(3, 3, 3, '2026-06-01', '2026-11-30', 'Active'),
(4, 4, 1, '2026-09-01', '2026-09-30', 'Active'),
(5, 5, 4, '2025-01-01', '2025-12-31', 'Expired'),
(6, 6, 2, '2026-08-01', '2026-10-31', 'Active'),
(7, 7, 3, '2026-07-15', '2027-01-14', 'Active'),
(8, 8, 1, '2026-04-01', '2026-04-30', 'Expired');

-- ORDER PAYMENTS
INSERT INTO payments
(payment_id, order_id, membership_id, payment_date, payment_amount, payment_method, payment_status) VALUES
(1, 101, NULL, '2026-07-03', 143.00, 'Credit Card', 'Successful'),
(2, 102, NULL, '2026-07-08', 170.00, 'Debit Card', 'Successful'),
(3, 103, NULL, '2026-07-12', 165.00, 'Credit Card', 'Pending'),
(4, 104, NULL, '2026-07-17', 60.50, 'Credit Card', 'Successful'),
(5, 105, NULL, '2026-07-22', 105.00, 'Debit Card', 'Refunded'),
(6, 106, NULL, '2026-07-28', 156.00, 'Credit Card', 'Successful'),
(7, 107, NULL, '2026-08-04', 147.00, 'Bank Transfer', 'Successful'),
(8, 108, NULL, '2026-08-15', 148.00, 'Credit Card', 'Successful'),
(9, 109, NULL, '2026-09-02', 15.00, 'Cash', 'Pending'),
(10, 110, NULL, '2026-09-12', 122.00, 'Credit Card', 'Successful');

-- MEMBERSHIP PAYMENTS
INSERT INTO payments
(payment_id, order_id, membership_id, payment_date, payment_amount, payment_method, payment_status) VALUES
(11, NULL, 1, '2026-07-01', 400.00, 'Credit Card', 'Successful'),
(12, NULL, 2, '2026-01-01', 120.00, 'Debit Card', 'Successful'),
(13, NULL, 3, '2026-06-01', 220.00, 'Credit Card', 'Successful'),
(14, NULL, 4, '2026-09-01', 45.00, 'Debit Card', 'Successful'),
(15, NULL, 5, '2025-01-01', 400.00, 'Bank Transfer', 'Successful'),
(16, NULL, 6, '2026-08-01', 120.00, 'Credit Card', 'Successful'),
(17, NULL, 7, '2026-07-15', 220.00, 'Credit Card', 'Successful'),
(18, NULL, 8, '2026-04-01', 45.00, 'Cash', 'Successful');
