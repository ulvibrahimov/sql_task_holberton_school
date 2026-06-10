-- ============================================================
--  SCHEMA  |  sql_task_holberton_school
--  Creates the 4 tables for the sales database
-- ============================================================
 
CREATE TABLE products (
    id       INTEGER PRIMARY KEY,
    name     VARCHAR(100)   NOT NULL,
    category VARCHAR(50)    NOT NULL,
    price    DECIMAL(10, 2) NOT NULL
);
 
CREATE TABLE customers (
    id        INTEGER PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email     VARCHAR(100) NOT NULL,
    city      VARCHAR(50)
);
 
CREATE TABLE orders (
    id          INTEGER PRIMARY KEY,
    customer_id INTEGER NOT NULL,
    created_at  DATE    NOT NULL,
    FOREIGN KEY (customer_id) REFERENCES customers(id)
);
 
CREATE TABLE order_items (
    id         INTEGER PRIMARY KEY,
    order_id   INTEGER NOT NULL,
    product_id INTEGER NOT NULL,
    quantity   INTEGER NOT NULL,
    FOREIGN KEY (order_id)   REFERENCES orders(id),
    FOREIGN KEY (product_id) REFERENCES products(id)
);
