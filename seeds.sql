-- ============================================================
--  SEEDS  |  sql_task_holberton_school
--  Fills all 4 tables with sample data
-- ============================================================
 
-- Products (from the spreadsheet)
INSERT INTO products (id, name, category, price) VALUES
(1,  'Wireless Mouse',      'electronics',  15.00),
(2,  'Mechanical Keyboard', 'electronics',  45.00),
(3,  'USB-C Cable',         'electronics',   8.00),
(4,  'Laptop Stand',        'electronics',  25.00),
(5,  'Monitor 24 inch',     'electronics', 120.00),
(6,  'Notebook A5',         'stationery',    3.00),
(7,  'Ballpoint Pen',       'stationery',    1.50),
(8,  'Backpack',            'accessories',  35.00),
(9,  'Water Bottle',        'accessories',  12.00),
(10, 'Desk Lamp',           'home',         20.00),
(11, 'Headphones',          'electronics',  60.00),
(12, 'Phone Charger',       'electronics',  18.00);
 
-- Customers
INSERT INTO customers (id, full_name, email, city) VALUES
(1,  'Anar Mammadov',     'anar.mammadov@gmail.com',  'Baku'),
(2,  'Leyla Hasanova',    'leyla.hasanova@gmail.com', 'Baku'),
(3,  'Tural Aliyev',      'tural.aliyev@mail.ru',     'Ganja'),
(4,  'Nigar Quliyeva',    'nigar@outlook.com',        'Baku'),
(5,  'Elvin Huseynov',    'elvin.h@gmail.com',        'Sumqayit'),
(6,  'Sabina Rzayeva',    'sabina.rz@gmail.com',      'Baku'),
(7,  'Kamran Jafarov',    'kamran.j@yahoo.com',       'Lankaran'),
(8,  'Aysel Ismayilova',  'aysel.i@gmail.com',        'Baku'),
(9,  'Murad Nasirov',     'murad.n@mail.ru',          'Mingachevir'),
(10, 'Zulfiyya Babayeva', 'zulfiyya@gmail.com',       'Baku');
 
-- Orders
INSERT INTO orders (id, customer_id, created_at) VALUES
(1,  1,  '2024-01-15'),
(2,  2,  '2024-02-03'),
(3,  1,  '2024-03-20'),
(4,  3,  '2024-04-11'),
(5,  4,  '2024-05-07'),
(6,  5,  '2023-11-22'),
(7,  6,  '2024-06-18'),
(8,  2,  '2024-07-01'),
(9,  8,  '2024-08-14'),
(10, 1,  '2024-09-30'),
(11, 9,  '2023-12-05'),
(12, 4,  '2024-10-10');
 
-- Order Items
INSERT INTO order_items (id, order_id, product_id, quantity) VALUES
(1,  1,  1,  2),
(2,  1,  3,  1),
(3,  2,  5,  1),
(4,  2,  11, 1),
(5,  3,  2,  1),
(6,  4,  8,  1),
(7,  4,  9,  2),
(8,  5,  10, 1),
(9,  5,  6,  3),
(10, 6,  7,  5),
(11, 7,  4,  1),
(12, 7,  12, 2),
(13, 8,  11, 1),
(14, 9,  1,  1),
(15, 9,  3,  3),
(16, 10, 5,  1),
(17, 11, 6,  2),
(18, 12, 2,  1),
(19, 12, 4,  1);
