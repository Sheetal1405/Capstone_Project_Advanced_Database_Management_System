-- Online Food Ordering System | Sheetal | MCA (AI & ML) 1st Year | Roll No. 2601940062
-- Indexing and query performance comparison (PostgreSQL)
-- Run each query BEFORE and AFTER creating the indexes and compare 'Execution Time'.

-- ============ A. QUERIES (run with EXPLAIN ANALYZE) ============
-- Test 1
EXPLAIN ANALYZE SELECT * FROM food_item WHERE food_name = 'Paneer Tikka';

-- Test 2
EXPLAIN ANALYZE SELECT food_name, price FROM food_item WHERE restaurant_id = 1 AND price < 300;

-- Test 3
EXPLAIN ANALYZE SELECT * FROM restaurant WHERE city = 'Gurugram' AND cuisine_type = 'Chinese';

-- Test 4
EXPLAIN ANALYZE SELECT SUM(oi.quantity * oi.unit_price)
FROM orders o JOIN order_item oi ON oi.order_id = o.order_id
WHERE o.restaurant_id = 1 AND o.order_status = 'Delivered';

-- ============ B. CREATE INDEXES ============
CREATE INDEX idx_food_name ON food_item(food_name);
CREATE INDEX idx_food_rest_price ON food_item(restaurant_id, price);
CREATE INDEX idx_rest_city_cuisine ON restaurant(city, cuisine_type);
CREATE INDEX idx_orders_rest_status ON orders(restaurant_id, order_status);
CREATE INDEX idx_order_item_order ON order_item(order_id);
ANALYZE;

-- ============ C. RE-RUN THE QUERIES IN SECTION A AND COMPARE ============

-- ============ D. DROP INDEXES (to repeat the test) ============
DROP INDEX idx_food_name, idx_food_rest_price, idx_rest_city_cuisine, idx_orders_rest_status, idx_order_item_order;

-- ============ E. RESULTS MEASURED IN REPORT (SQLite, 300,000 food items) ============
-- Search food by name: 11.67 ms -> 0.0017 ms (6824.8x faster)
-- Menu of one restaurant (price filter): 10.002 ms -> 0.0333 ms (300.7x faster)
-- Restaurant search by city + cuisine: 0.114 ms -> 0.0311 ms (3.7x faster)
-- Sales report of one restaurant: 289.318 ms -> 0.0811 ms (3568.2x faster)
