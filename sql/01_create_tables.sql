-- Thomas Bowen
-- Student Number: 32026757
-- COMP1004 Database Systems
-- SSOMS - Table Creation Script

PRAGMA foreign_keys = ON;

CREATE TABLE users (
    user_id INTEGER PRIMARY KEY,
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    email TEXT NOT NULL UNIQUE,
    phone TEXT,
    user_type TEXT NOT NULL CHECK (user_type IN ('Student', 'Staff'))
);

CREATE TABLE categories (
    category_id INTEGER PRIMARY KEY,
    category_name TEXT NOT NULL UNIQUE,
    description TEXT
);

CREATE TABLE products (
    product_id INTEGER PRIMARY KEY,
    product_name TEXT NOT NULL,
    description TEXT,
    price REAL NOT NULL CHECK (price >= 0),
    stock_quantity INTEGER NOT NULL DEFAULT 0 CHECK (stock_quantity >= 0),
    category_id INTEGER NOT NULL,
    FOREIGN KEY (category_id) REFERENCES categories(category_id)
);

CREATE TABLE orders (
    order_id INTEGER PRIMARY KEY,
    user_id INTEGER NOT NULL,
    order_date TEXT NOT NULL,
    order_status TEXT NOT NULL DEFAULT 'Pending'
        CHECK (order_status IN ('Pending','Confirmed','Processing','Completed','Cancelled')),
    FOREIGN KEY (user_id) REFERENCES users(user_id)
);

CREATE TABLE order_items (
    order_item_id INTEGER PRIMARY KEY,
    order_id INTEGER NOT NULL,
    product_id INTEGER NOT NULL,
    quantity INTEGER NOT NULL CHECK (quantity > 0),
    unit_price REAL NOT NULL CHECK (unit_price >= 0),
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

CREATE TABLE membership_plans (
    membership_plan_id INTEGER PRIMARY KEY,
    plan_name TEXT NOT NULL UNIQUE,
    price REAL NOT NULL CHECK (price >= 0),
    duration_months INTEGER NOT NULL CHECK (duration_months > 0)
);

CREATE TABLE memberships (
    membership_id INTEGER PRIMARY KEY,
    user_id INTEGER NOT NULL,
    membership_plan_id INTEGER NOT NULL,
    start_date TEXT NOT NULL,
    end_date TEXT NOT NULL,
    membership_status TEXT NOT NULL
        CHECK (membership_status IN ('Active','Expired','Cancelled')),
    FOREIGN KEY (user_id) REFERENCES users(user_id),
    FOREIGN KEY (membership_plan_id) REFERENCES membership_plans(membership_plan_id)
);

CREATE TABLE payments (
    payment_id INTEGER PRIMARY KEY,
    order_id INTEGER,
    membership_id INTEGER,
    payment_date TEXT NOT NULL,
    payment_amount REAL NOT NULL CHECK (payment_amount >= 0),
    payment_method TEXT NOT NULL
        CHECK (payment_method IN ('Credit Card','Debit Card','Cash','Bank Transfer')),
    payment_status TEXT NOT NULL
        CHECK (payment_status IN ('Pending','Successful','Failed','Refunded')),
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (membership_id) REFERENCES memberships(membership_id),
    CHECK (
        (order_id IS NOT NULL AND membership_id IS NULL)
        OR
        (order_id IS NULL AND membership_id IS NOT NULL)
    )
);
