USE blinkit_simple;

-- -------------------------------------------------
-- 1. CUSTOMER (3 customers)
-- -------------------------------------------------
INSERT INTO customer (customer_name, phone_no, email) VALUES
('Rahul Sharma', '9876543210', 'rahul@gmail.com'),
('Neha Verma', '8765432109', 'neha@gmail.com'),
('Amit Singh', '7654321098', 'amit@gmail.com');

-- -------------------------------------------------
-- 2. ADDRESS (4 addresses)
-- -------------------------------------------------
INSERT INTO address (customer_id, city, pincode) VALUES
(1, 'Delhi', '110085'),
(1, 'Delhi', '110034'),
(2, 'Mumbai', '400001'),
(3, 'Bengaluru', '560068');

-- -------------------------------------------------
-- 3. STORE (2 Blinkit dark stores)
-- -------------------------------------------------
INSERT INTO store (store_name, city) VALUES
('Blinkit Rohini Store', 'Delhi'),
('Blinkit Andheri Store', 'Mumbai');

-- -------------------------------------------------
-- 4. PRODUCT (4 daily-use products)
-- -------------------------------------------------
INSERT INTO product (product_name, price) VALUES
('Milk', 55.00),
('Bread', 40.00),
('Eggs', 70.00),
('Potato', 30.00);

-- -------------------------------------------------
-- 5. STORE INVENTORY (M:N resolved)
-- -------------------------------------------------
INSERT INTO store_inventory (store_id, product_id, quantity) VALUES
(1, 1, 50),   -- Rohini Store - Milk
(1, 2, 40),   -- Rohini Store - Bread
(1, 4, 100),  -- Rohini Store - Potato
(2, 1, 60),   -- Andheri Store - Milk
(2, 3, 80);   -- Andheri Store - Eggs

-- -------------------------------------------------
-- 6. ORDERS (4 orders)
-- -------------------------------------------------
INSERT INTO orders (customer_id, store_id, order_date, total_amount) VALUES
(1, 1, '2025-03-01', 125.00),
(2, 2, '2025-03-02', 110.00),
(1, 1, '2025-03-03', 95.00),
(3, 2, '2025-03-04', 70.00);

-- -------------------------------------------------
-- 7. ORDER ITEMS (M:N resolved)
-- -------------------------------------------------
INSERT INTO order_item (order_id, product_id, quantity) VALUES
(1, 1, 1),  -- Order 1 - Milk
(1, 2, 1),  -- Order 1 - Bread
(2, 3, 1),  -- Order 2 - Eggs
(3, 4, 2),  -- Order 3 - Potato
(4, 1, 1);  -- Order 4 - Milk

-- -------------------------------------------------
-- 8. DELIVERY PARTNER (2 partners)
-- -------------------------------------------------
INSERT INTO delivery_partner (partner_name, phone_no) VALUES
('Ramesh Kumar', '9991112223'),
('Suresh Yadav', '9992223334');

-- -------------------------------------------------
-- 9. DELIVERY ASSIGNMENT
-- -------------------------------------------------
INSERT INTO delivery_assignment (order_id, partner_id) VALUES
(1, 1),
(2, 2),
(3, 1),
(4, 2);
