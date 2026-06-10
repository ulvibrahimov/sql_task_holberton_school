-- ============================================================
--  QUERIES  |  sql_task_holberton_school
-- ============================================================
 
 
-- ========================
--  SIMPLE QUERIES
-- ========================
 
-- 1. Select all products
SELECT * FROM products;
 
-- 2. Show only product names and prices
SELECT name, price FROM products;
 
-- 3. List all customers
SELECT * FROM customers;
 
-- 4. Show distinct categories from products
SELECT DISTINCT category FROM products;
 
-- 5. Get the first 10 products
SELECT * FROM products LIMIT 10;
 
 
-- ========================
--  CONDITIONAL QUERIES
-- ========================
 
-- 6. Find all products with price > 50
SELECT * FROM products WHERE price > 50;
 
-- 7. Get all customers from the city 'Baku'
SELECT * FROM customers WHERE city = 'Baku';
 
-- 8. Find products in the category 'Electronics'
SELECT * FROM products WHERE category = 'electronics';
 
-- 9. Show orders created after '2024-01-01'
SELECT * FROM orders WHERE created_at > '2024-01-01';
 
-- 10. List customers whose email ends with '@gmail.com'
SELECT * FROM customers WHERE email LIKE '%@gmail.com';
 
-- 11. Products priced between 20 and 80
SELECT * FROM products WHERE price BETWEEN 20 AND 80;
 
-- 12. Products not in category 'Clothing'
SELECT * FROM products WHERE category != 'Clothing';
 
 
-- ========================
--  AGGREGATE FUNCTIONS
-- ========================
 
-- 13. Count total number of products
SELECT COUNT(*) AS total_products FROM products;
 
-- 14. Calculate average product price
SELECT AVG(price) AS avg_price FROM products;
 
-- 15. Count total number of customers
SELECT COUNT(*) AS total_customers FROM customers;
 
-- 16. Sum the quantities of all sold items
SELECT SUM(quantity) AS total_items_sold FROM order_items;
 
-- 17. Count how many orders each customer made
SELECT
    c.full_name,
    COUNT(o.id) AS order_count
FROM customers c
LEFT JOIN orders o ON c.id = o.customer_id
GROUP BY c.id, c.full_name
ORDER BY order_count DESC;
 
-- 18. Find the highest priced product
SELECT * FROM products
WHERE price = (SELECT MAX(price) FROM products);
 
-- 19. Count how many products belong to each category
SELECT
    category,
    COUNT(*) AS product_count
FROM products
GROUP BY category
ORDER BY product_count DESC;
 
 
-- ========================
--  JOIN QUERIES
-- ========================
 
-- 20. Show all orders with the customer's full name
SELECT
    o.id         AS order_id,
    c.full_name,
    o.created_at
FROM orders o
JOIN customers c ON o.customer_id = c.id
ORDER BY o.created_at;
 
-- 21. List each ordered product with: product name, quantity, order date
SELECT
    p.name       AS product_name,
    oi.quantity,
    o.created_at AS order_date
FROM order_items oi
JOIN orders   o ON oi.order_id   = o.id
JOIN products p ON oi.product_id = p.id
ORDER BY o.created_at;
 
-- 22. Show how many total items each customer purchased
SELECT
    c.full_name,
    SUM(oi.quantity) AS total_items_purchased
FROM customers c
JOIN orders      o  ON c.id         = o.customer_id
JOIN order_items oi ON o.id         = oi.order_id
GROUP BY c.id, c.full_name
ORDER BY total_items_purchased DESC;
 
-- 23. Calculate total amount spent by each customer (price x quantity)
SELECT
    c.full_name,
    SUM(p.price * oi.quantity) AS total_spent
FROM customers c
JOIN orders      o  ON c.id          = o.customer_id
JOIN order_items oi ON o.id          = oi.order_id
JOIN products    p  ON oi.product_id = p.id
GROUP BY c.id, c.full_name
ORDER BY total_spent DESC;
 
-- 24. Show all orders (with product details) placed in 2024
SELECT
    o.id         AS order_id,
    c.full_name,
    p.name       AS product_name,
    oi.quantity,
    o.created_at
FROM orders o
JOIN customers   c  ON o.customer_id  = c.id
JOIN order_items oi ON o.id           = oi.order_id
JOIN products    p  ON oi.product_id  = p.id
WHERE YEAR(o.created_at) = 2024
ORDER BY o.created_at;
 
-- 25. Show customers who have never placed an order
SELECT c.*
FROM customers c
LEFT JOIN orders o ON c.id = o.customer_id
WHERE o.id IS NULL;
 
-- 26. Find the top 5 customers by total items purchased
SELECT
    c.full_name,
    SUM(oi.quantity) AS total_items
FROM customers c
JOIN orders      o  ON c.id         = o.customer_id
JOIN order_items oi ON o.id         = oi.order_id
GROUP BY c.id, c.full_name
ORDER BY total_items DESC
LIMIT 5;
