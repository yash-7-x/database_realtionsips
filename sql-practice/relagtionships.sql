
-- ============================================
-- DAY 9: DATABASE RELATIONSHIPS AND NORMALIZATION
-- Database: ecommerce_db
-- ============================================


-- 1. CREATE USERS TABLE

CREATE TABLE users (
    id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(150) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);


-- 2. INSERT SAMPLE USERS

INSERT INTO users (name, email)
VALUES
('Rahul', 'rahul@gmail.com'),
('Aman', 'aman@gmail.com'),
('Priya', 'priya@gmail.com');


-- 3. CREATE USER_PROFILES TABLE (1:1 RELATIONSHIP)

CREATE TABLE user_profiles (
    id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    user_id INTEGER UNIQUE NOT NULL,
    address TEXT,
    phone VARCHAR(15),

    CONSTRAINT fk_user
    FOREIGN KEY (user_id)
    REFERENCES users(id)
);


-- 4. INSERT USER PROFILES

INSERT INTO user_profiles (user_id, address, phone)
VALUES
(1, 'Jaipur, Rajasthan', '9876543210'),
(2, 'Delhi, India', '9876543211'),
(3, 'Mumbai, India', '9876543212');


-- 5. CREATE ORDERS TABLE (1:N RELATIONSHIP)

CREATE TABLE orders (
    id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    user_id INTEGER NOT NULL,
    total_amount NUMERIC(10, 2) NOT NULL,
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_order_user
    FOREIGN KEY (user_id)
    REFERENCES users(id)
);


-- 6. INSERT SAMPLE ORDERS

INSERT INTO orders (user_id, total_amount)
VALUES
(1, 66000),
(1, 3000),
(2, 25000),
(3, 4500);


-- 7. CREATE ORDER_ITEMS TABLE (M:N RELATIONSHIP)

CREATE TABLE order_items (
    order_id INTEGER NOT NULL,
    product_id INTEGER NOT NULL,
    quantity INTEGER NOT NULL CHECK (quantity > 0),
    unit_price NUMERIC(10, 2) NOT NULL,

    PRIMARY KEY (order_id, product_id),

    FOREIGN KEY (order_id)
    REFERENCES orders(id),

    FOREIGN KEY (product_id)
    REFERENCES products(id)
);


-- 8. INSERT ORDER ITEMS
-- Assumes product IDs:
-- 1 = Laptop, 2 = Phone, 3 = Headphones, 4 = Keyboard

INSERT INTO order_items
(order_id, product_id, quantity, unit_price)
VALUES
(1, 1, 1, 65000),
(1, 3, 1, 1000),
(2, 3, 1, 3000),
(3, 2, 1, 25000),
(4, 4, 1, 4500);


-- ============================================
-- 9. BASIC VERIFICATION QUERIES
-- ============================================

SELECT * FROM users;
SELECT * FROM user_profiles;
SELECT * FROM orders;
SELECT * FROM order_items;
SELECT * FROM products;


-- ============================================
-- 10. JOIN: USERS AND THEIR ORDERS
-- ============================================

SELECT
    users.name,
    orders.id AS order_id,
    orders.total_amount
FROM users
JOIN orders
ON users.id = orders.user_id;


-- ============================================
-- 11. JOIN: CUSTOMERS AND ORDERED PRODUCTS
-- ============================================

SELECT
    orders.id AS order_id,
    users.name AS customer,
    products.name AS product,
    order_items.quantity,
    order_items.unit_price
FROM order_items
JOIN orders
ON order_items.order_id = orders.id
JOIN users
ON orders.user_id = users.id
JOIN products
ON order_items.product_id = products.id;


-- ============================================
-- 12. FIND ALL ORDERS PLACED BY RAHUL
-- ============================================

SELECT
    users.name,
    orders.id AS order_id,
    orders.total_amount
FROM users
JOIN orders
ON users.id = orders.user_id
WHERE users.name = 'Rahul';


-- ============================================
-- 13. CALCULATE TOTAL SPENDING PER USER
-- ============================================

SELECT
    users.name,
    SUM(orders.total_amount) AS total_spending
FROM users
JOIN orders
ON users.id = orders.user_id
GROUP BY users.name;


-- ============================================
-- 14. DISPLAY USERS WITH THEIR PROFILES
-- ============================================

SELECT
    users.name,
    users.email,
    user_profiles.address,
    user_profiles.phone
FROM users
JOIN user_profiles
ON users.id = user_profiles.user_id;


-- ============================================
-- END OF DAY 9
-- ============================================
