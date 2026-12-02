-- Online Food Ordering System | Sheetal | MCA (AI & ML) 1st Year | Roll No. 2601940062
-- K.R. Mangalam University | Database: PostgreSQL

-- ================= 1. TABLE CREATION =================

CREATE TABLE category (
    category_id     SERIAL PRIMARY KEY,
    category_name   VARCHAR(50) NOT NULL UNIQUE,
    description     VARCHAR(150)
);

CREATE TABLE customer (
    customer_id        SERIAL PRIMARY KEY,
    customer_name      VARCHAR(100) NOT NULL,
    email              VARCHAR(100) NOT NULL UNIQUE,
    phone              VARCHAR(15)  NOT NULL UNIQUE,
    address            VARCHAR(200),
    city               VARCHAR(50),
    registration_date  DATE DEFAULT CURRENT_DATE
);

CREATE TABLE restaurant (
    restaurant_id    SERIAL PRIMARY KEY,
    restaurant_name  VARCHAR(100) NOT NULL,
    cuisine_type     VARCHAR(50),
    address          VARCHAR(200),
    city             VARCHAR(50) NOT NULL,
    phone            VARCHAR(15),
    rating           DECIMAL(2,1) CHECK (rating BETWEEN 0 AND 5),
    opening_time     TIME,
    closing_time     TIME
);

CREATE TABLE food_item (
    food_id        SERIAL PRIMARY KEY,
    restaurant_id  INT NOT NULL REFERENCES restaurant(restaurant_id),
    category_id    INT NOT NULL REFERENCES category(category_id),
    food_name      VARCHAR(100) NOT NULL,
    description    VARCHAR(200),
    price          DECIMAL(8,2) NOT NULL CHECK (price > 0),
    is_veg         BOOLEAN DEFAULT TRUE,
    is_available   BOOLEAN DEFAULT TRUE
);

CREATE TABLE orders (
    order_id       INT PRIMARY KEY,
    customer_id    INT NOT NULL REFERENCES customer(customer_id),
    restaurant_id  INT NOT NULL REFERENCES restaurant(restaurant_id),
    order_date     TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    order_status   VARCHAR(20) NOT NULL
        CHECK (order_status IN ('Placed','Preparing','Out for Delivery','Delivered','Cancelled')),
    total_amount   DECIMAL(10,2) NOT NULL DEFAULT 0
);

CREATE TABLE order_item (
    order_item_id  SERIAL PRIMARY KEY,
    order_id       INT NOT NULL REFERENCES orders(order_id),
    food_id        INT NOT NULL REFERENCES food_item(food_id),
    quantity       INT NOT NULL CHECK (quantity > 0),
    unit_price     DECIMAL(8,2) NOT NULL,
    UNIQUE (order_id, food_id)
);

CREATE TABLE payment (
    payment_id      SERIAL PRIMARY KEY,
    order_id        INT NOT NULL UNIQUE REFERENCES orders(order_id),
    payment_method  VARCHAR(20) NOT NULL
        CHECK (payment_method IN ('UPI','Card','Net Banking','COD')),
    payment_status  VARCHAR(20) NOT NULL
        CHECK (payment_status IN ('Pending','Success','Failed','Refunded')),
    amount          DECIMAL(10,2) NOT NULL,
    payment_date    TIMESTAMP
);

CREATE TABLE delivery (
    delivery_id      SERIAL PRIMARY KEY,
    order_id         INT NOT NULL UNIQUE REFERENCES orders(order_id),
    delivery_person  VARCHAR(100),
    person_phone     VARCHAR(15),
    delivery_status  VARCHAR(20) NOT NULL
        CHECK (delivery_status IN ('Pending','Out for Delivery','Delivered','Cancelled')),
    dispatch_time    TIMESTAMP,
    delivered_time   TIMESTAMP
);

-- ================= 2. SAMPLE RECORDS =================
-- CATEGORY
INSERT INTO category (category_id, category_name, description) VALUES (1, 'Starters', 'Appetizers and snacks');
INSERT INTO category (category_id, category_name, description) VALUES (2, 'Main Course', 'Curries, noodles and gravies');
INSERT INTO category (category_id, category_name, description) VALUES (3, 'Breads', 'Naan, roti and parathas');
INSERT INTO category (category_id, category_name, description) VALUES (4, 'Rice & Biryani', 'Rice based dishes');
INSERT INTO category (category_id, category_name, description) VALUES (5, 'Fast Food', 'Pizza, burgers and wraps');
INSERT INTO category (category_id, category_name, description) VALUES (6, 'Desserts', 'Sweet dishes');
INSERT INTO category (category_id, category_name, description) VALUES (7, 'Beverages', 'Shakes, coffee and cold drinks');

-- CUSTOMER
INSERT INTO customer (customer_id, customer_name, email, phone, address, city, registration_date) VALUES (1, 'Aarav Sharma', 'aarav.sharma@example.com', '9811000001', 'B-12, Sector 14', 'Gurugram', '2026-09-05');
INSERT INTO customer (customer_id, customer_name, email, phone, address, city, registration_date) VALUES (2, 'Priya Verma', 'priya.verma@example.com', '9811000002', '45, Lajpat Nagar', 'Delhi', '2026-09-12');
INSERT INTO customer (customer_id, customer_name, email, phone, address, city, registration_date) VALUES (3, 'Rohit Kumar', 'rohit.kumar@example.com', '9811000003', 'C-7, Sector 62', 'Noida', '2026-09-20');
INSERT INTO customer (customer_id, customer_name, email, phone, address, city, registration_date) VALUES (4, 'Neha Gupta', 'neha.gupta@example.com', '9811000004', '22, DLF Phase 3', 'Gurugram', '2026-10-01');
INSERT INTO customer (customer_id, customer_name, email, phone, address, city, registration_date) VALUES (5, 'Karan Singh', 'karan.singh@example.com', '9811000005', 'H-31, Karol Bagh', 'Delhi', '2026-10-08');
INSERT INTO customer (customer_id, customer_name, email, phone, address, city, registration_date) VALUES (6, 'Anjali Mehta', 'anjali.mehta@example.com', '9811000006', 'A-5, Sector 18', 'Noida', '2026-10-15');
INSERT INTO customer (customer_id, customer_name, email, phone, address, city, registration_date) VALUES (7, 'Vikram Yadav', 'vikram.yadav@example.com', '9811000007', '88, Sohna Road', 'Gurugram', '2026-10-22');
INSERT INTO customer (customer_id, customer_name, email, phone, address, city, registration_date) VALUES (8, 'Simran Kaur', 'simran.kaur@example.com', '9811000008', '12, Sector 21', 'Faridabad', '2026-11-02');

-- RESTAURANT
INSERT INTO restaurant (restaurant_id, restaurant_name, cuisine_type, address, city, phone, rating, opening_time, closing_time) VALUES (1, 'Spice Junction', 'North Indian', 'Sector 29 Market', 'Gurugram', '0124-4001001', 4.4, '11:00', '23:00');
INSERT INTO restaurant (restaurant_id, restaurant_name, cuisine_type, address, city, phone, rating, opening_time, closing_time) VALUES (2, 'Biryani Darbar', 'Mughlai', 'Jama Masjid Road', 'Delhi', '011-40002002', 4.2, '12:00', '23:30');
INSERT INTO restaurant (restaurant_id, restaurant_name, cuisine_type, address, city, phone, rating, opening_time, closing_time) VALUES (3, 'Pizza Pavilion', 'Italian', 'Sector 18 Atta Market', 'Noida', '0120-4003003', 4.1, '11:00', '23:00');
INSERT INTO restaurant (restaurant_id, restaurant_name, cuisine_type, address, city, phone, rating, opening_time, closing_time) VALUES (4, 'Dragon Wok', 'Chinese', 'Sector 56 Food Court', 'Gurugram', '0124-4004004', 4.3, '12:00', '22:30');
INSERT INTO restaurant (restaurant_id, restaurant_name, cuisine_type, address, city, phone, rating, opening_time, closing_time) VALUES (5, 'Sweet Tooth Cafe', 'Desserts & Beverages', 'Hauz Khas Village', 'Delhi', '011-40005005', 4.5, '10:00', '23:00');

-- FOOD_ITEM
INSERT INTO food_item (food_id, restaurant_id, category_id, food_name, description, price, is_veg) VALUES (1, 1, 1, 'Paneer Tikka', 'Cottage cheese grilled in tandoor', 260, TRUE);
INSERT INTO food_item (food_id, restaurant_id, category_id, food_name, description, price, is_veg) VALUES (2, 1, 2, 'Paneer Butter Masala', 'Paneer in creamy tomato gravy', 280, TRUE);
INSERT INTO food_item (food_id, restaurant_id, category_id, food_name, description, price, is_veg) VALUES (3, 1, 2, 'Dal Makhani', 'Slow cooked black lentils', 220, TRUE);
INSERT INTO food_item (food_id, restaurant_id, category_id, food_name, description, price, is_veg) VALUES (4, 1, 2, 'Butter Chicken', 'Chicken in buttery tomato gravy', 340, FALSE);
INSERT INTO food_item (food_id, restaurant_id, category_id, food_name, description, price, is_veg) VALUES (5, 1, 3, 'Butter Naan', 'Tandoor baked bread with butter', 50, TRUE);
INSERT INTO food_item (food_id, restaurant_id, category_id, food_name, description, price, is_veg) VALUES (6, 1, 4, 'Jeera Rice', 'Basmati rice tempered with cumin', 140, TRUE);
INSERT INTO food_item (food_id, restaurant_id, category_id, food_name, description, price, is_veg) VALUES (7, 2, 4, 'Chicken Biryani', 'Dum cooked chicken and basmati rice', 320, FALSE);
INSERT INTO food_item (food_id, restaurant_id, category_id, food_name, description, price, is_veg) VALUES (8, 2, 4, 'Mutton Biryani', 'Dum cooked mutton and basmati rice', 420, FALSE);
INSERT INTO food_item (food_id, restaurant_id, category_id, food_name, description, price, is_veg) VALUES (9, 2, 4, 'Veg Biryani', 'Mixed vegetable biryani', 240, TRUE);
INSERT INTO food_item (food_id, restaurant_id, category_id, food_name, description, price, is_veg) VALUES (10, 2, 1, 'Seekh Kebab', 'Minced meat kebab on skewers', 300, FALSE);
INSERT INTO food_item (food_id, restaurant_id, category_id, food_name, description, price, is_veg) VALUES (11, 2, 3, 'Rumali Roti', 'Thin handkerchief bread', 30, TRUE);
INSERT INTO food_item (food_id, restaurant_id, category_id, food_name, description, price, is_veg) VALUES (12, 3, 5, 'Margherita Pizza', 'Classic cheese pizza', 249, TRUE);
INSERT INTO food_item (food_id, restaurant_id, category_id, food_name, description, price, is_veg) VALUES (13, 3, 5, 'Farmhouse Pizza', 'Loaded vegetable pizza', 399, TRUE);
INSERT INTO food_item (food_id, restaurant_id, category_id, food_name, description, price, is_veg) VALUES (14, 3, 5, 'Pepperoni Pizza', 'Pepperoni and mozzarella', 449, FALSE);
INSERT INTO food_item (food_id, restaurant_id, category_id, food_name, description, price, is_veg) VALUES (15, 3, 1, 'Garlic Bread', 'Toasted bread with garlic butter', 129, TRUE);
INSERT INTO food_item (food_id, restaurant_id, category_id, food_name, description, price, is_veg) VALUES (16, 3, 7, 'Cold Coffee', 'Chilled coffee with ice cream', 119, TRUE);
INSERT INTO food_item (food_id, restaurant_id, category_id, food_name, description, price, is_veg) VALUES (17, 4, 1, 'Veg Manchurian', 'Fried vegetable balls in sauce', 180, TRUE);
INSERT INTO food_item (food_id, restaurant_id, category_id, food_name, description, price, is_veg) VALUES (18, 4, 2, 'Chicken Hakka Noodles', 'Stir fried noodles with chicken', 230, FALSE);
INSERT INTO food_item (food_id, restaurant_id, category_id, food_name, description, price, is_veg) VALUES (19, 4, 4, 'Veg Fried Rice', 'Wok tossed rice with vegetables', 190, TRUE);
INSERT INTO food_item (food_id, restaurant_id, category_id, food_name, description, price, is_veg) VALUES (20, 4, 1, 'Chilli Chicken', 'Spicy chicken with capsicum', 290, FALSE);
INSERT INTO food_item (food_id, restaurant_id, category_id, food_name, description, price, is_veg) VALUES (21, 5, 6, 'Chocolate Brownie', 'Warm brownie with chocolate sauce', 150, TRUE);
INSERT INTO food_item (food_id, restaurant_id, category_id, food_name, description, price, is_veg) VALUES (22, 5, 6, 'Gulab Jamun', 'Milk dumplings in sugar syrup', 90, TRUE);
INSERT INTO food_item (food_id, restaurant_id, category_id, food_name, description, price, is_veg) VALUES (23, 5, 7, 'Mango Shake', 'Fresh mango milkshake', 130, TRUE);
INSERT INTO food_item (food_id, restaurant_id, category_id, food_name, description, price, is_veg) VALUES (24, 5, 7, 'Cold Coffee', 'Cold brewed coffee with cream', 140, TRUE);

-- ORDERS
INSERT INTO orders (order_id, customer_id, restaurant_id, order_date, order_status, total_amount) VALUES (1001, 1, 1, '2026-11-02 13:05:00', 'Delivered', 740);
INSERT INTO orders (order_id, customer_id, restaurant_id, order_date, order_status, total_amount) VALUES (1002, 2, 2, '2026-11-02 20:10:00', 'Delivered', 760);
INSERT INTO orders (order_id, customer_id, restaurant_id, order_date, order_status, total_amount) VALUES (1003, 3, 3, '2026-11-03 19:30:00', 'Delivered', 616);
INSERT INTO orders (order_id, customer_id, restaurant_id, order_date, order_status, total_amount) VALUES (1004, 4, 4, '2026-11-04 14:15:00', 'Delivered', 600);
INSERT INTO orders (order_id, customer_id, restaurant_id, order_date, order_status, total_amount) VALUES (1005, 5, 5, '2026-11-05 16:40:00', 'Delivered', 430);
INSERT INTO orders (order_id, customer_id, restaurant_id, order_date, order_status, total_amount) VALUES (1006, 1, 2, '2026-11-06 21:00:00', 'Delivered', 720);
INSERT INTO orders (order_id, customer_id, restaurant_id, order_date, order_status, total_amount) VALUES (1007, 6, 1, '2026-11-08 12:50:00', 'Delivered', 930);
INSERT INTO orders (order_id, customer_id, restaurant_id, order_date, order_status, total_amount) VALUES (1008, 2, 3, '2026-11-09 20:25:00', 'Delivered', 848);
INSERT INTO orders (order_id, customer_id, restaurant_id, order_date, order_status, total_amount) VALUES (1009, 7, 4, '2026-11-10 13:30:00', 'Cancelled', 580);
INSERT INTO orders (order_id, customer_id, restaurant_id, order_date, order_status, total_amount) VALUES (1010, 3, 1, '2026-11-12 19:45:00', 'Delivered', 800);
INSERT INTO orders (order_id, customer_id, restaurant_id, order_date, order_status, total_amount) VALUES (1011, 4, 5, '2026-11-14 17:10:00', 'Delivered', 550);
INSERT INTO orders (order_id, customer_id, restaurant_id, order_date, order_status, total_amount) VALUES (1012, 5, 2, '2026-11-18 20:35:00', 'Out for Delivery', 680);
INSERT INTO orders (order_id, customer_id, restaurant_id, order_date, order_status, total_amount) VALUES (1013, 6, 4, '2026-11-20 14:00:00', 'Preparing', 650);
INSERT INTO orders (order_id, customer_id, restaurant_id, order_date, order_status, total_amount) VALUES (1014, 7, 1, '2026-11-21 21:15:00', 'Placed', 380);

-- ORDER_ITEM
INSERT INTO order_item (order_item_id, order_id, food_id, quantity, unit_price) VALUES (1, 1001, 1, 1, 260);
INSERT INTO order_item (order_item_id, order_id, food_id, quantity, unit_price) VALUES (2, 1001, 2, 1, 280);
INSERT INTO order_item (order_item_id, order_id, food_id, quantity, unit_price) VALUES (3, 1001, 5, 4, 50);
INSERT INTO order_item (order_item_id, order_id, food_id, quantity, unit_price) VALUES (4, 1002, 7, 2, 320);
INSERT INTO order_item (order_item_id, order_id, food_id, quantity, unit_price) VALUES (5, 1002, 11, 4, 30);
INSERT INTO order_item (order_item_id, order_id, food_id, quantity, unit_price) VALUES (6, 1003, 12, 1, 249);
INSERT INTO order_item (order_item_id, order_id, food_id, quantity, unit_price) VALUES (7, 1003, 15, 1, 129);
INSERT INTO order_item (order_item_id, order_id, food_id, quantity, unit_price) VALUES (8, 1003, 16, 2, 119);
INSERT INTO order_item (order_item_id, order_id, food_id, quantity, unit_price) VALUES (9, 1004, 17, 1, 180);
INSERT INTO order_item (order_item_id, order_id, food_id, quantity, unit_price) VALUES (10, 1004, 18, 1, 230);
INSERT INTO order_item (order_item_id, order_id, food_id, quantity, unit_price) VALUES (11, 1004, 19, 1, 190);
INSERT INTO order_item (order_item_id, order_id, food_id, quantity, unit_price) VALUES (12, 1005, 21, 2, 150);
INSERT INTO order_item (order_item_id, order_id, food_id, quantity, unit_price) VALUES (13, 1005, 23, 1, 130);
INSERT INTO order_item (order_item_id, order_id, food_id, quantity, unit_price) VALUES (14, 1006, 8, 1, 420);
INSERT INTO order_item (order_item_id, order_id, food_id, quantity, unit_price) VALUES (15, 1006, 9, 1, 240);
INSERT INTO order_item (order_item_id, order_id, food_id, quantity, unit_price) VALUES (16, 1006, 11, 2, 30);
INSERT INTO order_item (order_item_id, order_id, food_id, quantity, unit_price) VALUES (17, 1007, 3, 2, 220);
INSERT INTO order_item (order_item_id, order_id, food_id, quantity, unit_price) VALUES (18, 1007, 4, 1, 340);
INSERT INTO order_item (order_item_id, order_id, food_id, quantity, unit_price) VALUES (19, 1007, 5, 3, 50);
INSERT INTO order_item (order_item_id, order_id, food_id, quantity, unit_price) VALUES (20, 1008, 13, 1, 399);
INSERT INTO order_item (order_item_id, order_id, food_id, quantity, unit_price) VALUES (21, 1008, 14, 1, 449);
INSERT INTO order_item (order_item_id, order_id, food_id, quantity, unit_price) VALUES (22, 1009, 20, 2, 290);
INSERT INTO order_item (order_item_id, order_id, food_id, quantity, unit_price) VALUES (23, 1010, 1, 2, 260);
INSERT INTO order_item (order_item_id, order_id, food_id, quantity, unit_price) VALUES (24, 1010, 6, 2, 140);
INSERT INTO order_item (order_item_id, order_id, food_id, quantity, unit_price) VALUES (25, 1011, 22, 3, 90);
INSERT INTO order_item (order_item_id, order_id, food_id, quantity, unit_price) VALUES (26, 1011, 24, 2, 140);
INSERT INTO order_item (order_item_id, order_id, food_id, quantity, unit_price) VALUES (27, 1012, 7, 1, 320);
INSERT INTO order_item (order_item_id, order_id, food_id, quantity, unit_price) VALUES (28, 1012, 10, 1, 300);
INSERT INTO order_item (order_item_id, order_id, food_id, quantity, unit_price) VALUES (29, 1012, 11, 2, 30);
INSERT INTO order_item (order_item_id, order_id, food_id, quantity, unit_price) VALUES (30, 1013, 18, 2, 230);
INSERT INTO order_item (order_item_id, order_id, food_id, quantity, unit_price) VALUES (31, 1013, 19, 1, 190);
INSERT INTO order_item (order_item_id, order_id, food_id, quantity, unit_price) VALUES (32, 1014, 2, 1, 280);
INSERT INTO order_item (order_item_id, order_id, food_id, quantity, unit_price) VALUES (33, 1014, 5, 2, 50);

-- PAYMENT
INSERT INTO payment (payment_id, order_id, payment_method, payment_status, amount, payment_date) VALUES (1, 1001, 'UPI', 'Success', 740, '2026-11-02 13:07:00');
INSERT INTO payment (payment_id, order_id, payment_method, payment_status, amount, payment_date) VALUES (2, 1002, 'Card', 'Success', 760, '2026-11-02 20:12:00');
INSERT INTO payment (payment_id, order_id, payment_method, payment_status, amount, payment_date) VALUES (3, 1003, 'UPI', 'Success', 616, '2026-11-03 19:32:00');
INSERT INTO payment (payment_id, order_id, payment_method, payment_status, amount, payment_date) VALUES (4, 1004, 'COD', 'Success', 600, '2026-11-04 14:17:00');
INSERT INTO payment (payment_id, order_id, payment_method, payment_status, amount, payment_date) VALUES (5, 1005, 'UPI', 'Success', 430, '2026-11-05 16:42:00');
INSERT INTO payment (payment_id, order_id, payment_method, payment_status, amount, payment_date) VALUES (6, 1006, 'Card', 'Success', 720, '2026-11-06 21:02:00');
INSERT INTO payment (payment_id, order_id, payment_method, payment_status, amount, payment_date) VALUES (7, 1007, 'Net Banking', 'Success', 930, '2026-11-08 12:52:00');
INSERT INTO payment (payment_id, order_id, payment_method, payment_status, amount, payment_date) VALUES (8, 1008, 'Card', 'Success', 848, '2026-11-09 20:27:00');
INSERT INTO payment (payment_id, order_id, payment_method, payment_status, amount, payment_date) VALUES (9, 1009, 'UPI', 'Refunded', 580, '2026-11-10 13:32:00');
INSERT INTO payment (payment_id, order_id, payment_method, payment_status, amount, payment_date) VALUES (10, 1010, 'UPI', 'Success', 800, '2026-11-12 19:47:00');
INSERT INTO payment (payment_id, order_id, payment_method, payment_status, amount, payment_date) VALUES (11, 1011, 'COD', 'Success', 550, '2026-11-14 17:12:00');
INSERT INTO payment (payment_id, order_id, payment_method, payment_status, amount, payment_date) VALUES (12, 1012, 'UPI', 'Success', 680, '2026-11-18 20:37:00');
INSERT INTO payment (payment_id, order_id, payment_method, payment_status, amount, payment_date) VALUES (13, 1013, 'UPI', 'Success', 650, '2026-11-20 14:02:00');
INSERT INTO payment (payment_id, order_id, payment_method, payment_status, amount, payment_date) VALUES (14, 1014, 'COD', 'Pending', 380, NULL);

-- DELIVERY
INSERT INTO delivery (delivery_id, order_id, delivery_person, person_phone, delivery_status, dispatch_time, delivered_time) VALUES (1, 1001, 'Ramesh Kumar', '9900100001', 'Delivered', '2026-11-02 13:20:00', '2026-11-02 13:42:00');
INSERT INTO delivery (delivery_id, order_id, delivery_person, person_phone, delivery_status, dispatch_time, delivered_time) VALUES (2, 1002, 'Suresh Yadav', '9900100002', 'Delivered', '2026-11-02 20:25:00', '2026-11-02 21:00:00');
INSERT INTO delivery (delivery_id, order_id, delivery_person, person_phone, delivery_status, dispatch_time, delivered_time) VALUES (3, 1003, 'Imran Khan', '9900100003', 'Delivered', '2026-11-03 19:45:00', '2026-11-03 20:15:00');
INSERT INTO delivery (delivery_id, order_id, delivery_person, person_phone, delivery_status, dispatch_time, delivered_time) VALUES (4, 1004, 'Deepak Singh', '9900100004', 'Delivered', '2026-11-04 14:30:00', '2026-11-04 14:58:00');
INSERT INTO delivery (delivery_id, order_id, delivery_person, person_phone, delivery_status, dispatch_time, delivered_time) VALUES (5, 1005, 'Suresh Yadav', '9900100002', 'Delivered', '2026-11-05 16:55:00', '2026-11-05 17:20:00');
INSERT INTO delivery (delivery_id, order_id, delivery_person, person_phone, delivery_status, dispatch_time, delivered_time) VALUES (6, 1006, 'Ramesh Kumar', '9900100001', 'Delivered', '2026-11-06 21:15:00', '2026-11-06 21:55:00');
INSERT INTO delivery (delivery_id, order_id, delivery_person, person_phone, delivery_status, dispatch_time, delivered_time) VALUES (7, 1007, 'Imran Khan', '9900100003', 'Delivered', '2026-11-08 13:05:00', '2026-11-08 13:38:00');
INSERT INTO delivery (delivery_id, order_id, delivery_person, person_phone, delivery_status, dispatch_time, delivered_time) VALUES (8, 1008, 'Deepak Singh', '9900100004', 'Delivered', '2026-11-09 20:40:00', '2026-11-09 21:18:00');
INSERT INTO delivery (delivery_id, order_id, delivery_person, person_phone, delivery_status, dispatch_time, delivered_time) VALUES (9, 1009, NULL, NULL, 'Cancelled', NULL, NULL);
INSERT INTO delivery (delivery_id, order_id, delivery_person, person_phone, delivery_status, dispatch_time, delivered_time) VALUES (10, 1010, 'Ramesh Kumar', '9900100001', 'Delivered', '2026-11-12 20:00:00', '2026-11-12 20:29:00');
INSERT INTO delivery (delivery_id, order_id, delivery_person, person_phone, delivery_status, dispatch_time, delivered_time) VALUES (11, 1011, 'Suresh Yadav', '9900100002', 'Delivered', '2026-11-14 17:25:00', '2026-11-14 17:52:00');
INSERT INTO delivery (delivery_id, order_id, delivery_person, person_phone, delivery_status, dispatch_time, delivered_time) VALUES (12, 1012, 'Imran Khan', '9900100003', 'Out for Delivery', '2026-11-18 20:50:00', NULL);
INSERT INTO delivery (delivery_id, order_id, delivery_person, person_phone, delivery_status, dispatch_time, delivered_time) VALUES (13, 1013, 'Not Assigned', NULL, 'Pending', NULL, NULL);
INSERT INTO delivery (delivery_id, order_id, delivery_person, person_phone, delivery_status, dispatch_time, delivered_time) VALUES (14, 1014, 'Not Assigned', NULL, 'Pending', NULL, NULL);

-- Re-sync SERIAL sequences after inserting explicit IDs
SELECT setval(pg_get_serial_sequence('category','category_id'),      (SELECT MAX(category_id) FROM category));
SELECT setval(pg_get_serial_sequence('customer','customer_id'),      (SELECT MAX(customer_id) FROM customer));
SELECT setval(pg_get_serial_sequence('restaurant','restaurant_id'),  (SELECT MAX(restaurant_id) FROM restaurant));
SELECT setval(pg_get_serial_sequence('food_item','food_id'),         (SELECT MAX(food_id) FROM food_item));
SELECT setval(pg_get_serial_sequence('order_item','order_item_id'),  (SELECT MAX(order_item_id) FROM order_item));
SELECT setval(pg_get_serial_sequence('payment','payment_id'),        (SELECT MAX(payment_id) FROM payment));
SELECT setval(pg_get_serial_sequence('delivery','delivery_id'),      (SELECT MAX(delivery_id) FROM delivery));

-- NOTE: the trigger below is created AFTER loading sample data (totals already supplied).

-- ---------------------------------------------------------------
-- INDEXES (food and restaurant search, order reports)
-- ---------------------------------------------------------------
CREATE INDEX idx_food_name           ON food_item(food_name);
CREATE INDEX idx_food_rest_price     ON food_item(restaurant_id, price);
CREATE INDEX idx_rest_city_cuisine   ON restaurant(city, cuisine_type);
CREATE INDEX idx_orders_rest_status  ON orders(restaurant_id, order_status);
CREATE INDEX idx_order_item_order    ON order_item(order_id);
-- Optional (PostgreSQL): fast partial-text search
-- CREATE EXTENSION IF NOT EXISTS pg_trgm;
-- CREATE INDEX idx_food_name_trgm ON food_item USING gin (food_name gin_trgm_ops);

-- ---------------------------------------------------------------
-- FUNCTION: total sales of one restaurant (delivered orders)
-- ---------------------------------------------------------------
CREATE OR REPLACE FUNCTION get_restaurant_sales(p_restaurant_id INT)
RETURNS NUMERIC AS $$
    SELECT COALESCE(SUM(total_amount), 0)
    FROM orders
    WHERE restaurant_id = p_restaurant_id AND order_status = 'Delivered';
$$ LANGUAGE SQL;

-- SELECT get_restaurant_sales(1);   -- returns 2470.00

-- ---------------------------------------------------------------
-- TRIGGER: keep ORDERS.total_amount in sync with ORDER_ITEM
-- ---------------------------------------------------------------
CREATE OR REPLACE FUNCTION fn_update_order_total() RETURNS TRIGGER AS $$
BEGIN
    UPDATE orders
    SET total_amount = (SELECT COALESCE(SUM(quantity * unit_price), 0)
                        FROM order_item WHERE order_id = NEW.order_id)
    WHERE order_id = NEW.order_id;
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trg_order_total
AFTER INSERT OR UPDATE ON order_item
FOR EACH ROW EXECUTE FUNCTION fn_update_order_total();

-- ================= 3. VIEW =================
CREATE VIEW restaurant_sales_view AS
SELECT r.restaurant_id, r.restaurant_name, r.city,
       COUNT(o.order_id)   AS delivered_orders,
       SUM(o.total_amount) AS total_sales
FROM restaurant r
JOIN orders o ON o.restaurant_id = r.restaurant_id
WHERE o.order_status = 'Delivered'
GROUP BY r.restaurant_id, r.restaurant_name, r.city;

SELECT * FROM restaurant_sales_view ORDER BY total_sales DESC;

-- ================= 4. QUERIES =================
-- Q1: List all customers living in Gurugram
SELECT customer_id, customer_name, phone, city
FROM customer
WHERE city = 'Gurugram'
ORDER BY customer_id;

-- Q2: Menu of Spice Junction with category (INNER JOIN)
SELECT f.food_id, f.food_name, c.category_name, f.price
FROM food_item f
JOIN category c ON c.category_id = f.category_id
JOIN restaurant r ON r.restaurant_id = f.restaurant_id
WHERE r.restaurant_name = 'Spice Junction'
ORDER BY f.food_id;

-- Q3: Vegetarian items priced below Rs. 200
SELECT food_name, price
FROM food_item
WHERE is_veg = TRUE AND price < 200
ORDER BY price;

-- Q4: Order summary with customer and restaurant
SELECT o.order_id, c.customer_name, r.restaurant_name,
       o.total_amount, o.order_status
FROM orders o
JOIN customer c   ON c.customer_id   = o.customer_id
JOIN restaurant r ON r.restaurant_id = o.restaurant_id
ORDER BY o.order_id;

-- Q5: Bill of order 1001 (items and line totals)
SELECT f.food_name, oi.quantity, oi.unit_price,
       oi.quantity * oi.unit_price AS line_total
FROM order_item oi
JOIN food_item f ON f.food_id = oi.food_id
WHERE oi.order_id = 1001;

-- Q6: Restaurant-wise sales report (delivered orders)
SELECT r.restaurant_name,
       COUNT(DISTINCT o.order_id)   AS total_orders,
       SUM(oi.quantity)             AS items_sold,
       SUM(oi.quantity * oi.unit_price) AS total_sales,
       ROUND(SUM(oi.quantity * oi.unit_price) * 1.0
             / COUNT(DISTINCT o.order_id), 2) AS avg_order_value
FROM restaurant r
JOIN orders o       ON o.restaurant_id = r.restaurant_id
JOIN order_item oi  ON oi.order_id     = o.order_id
WHERE o.order_status = 'Delivered'
GROUP BY r.restaurant_name
ORDER BY total_sales DESC;

-- Q7: Category-wise sales
SELECT c.category_name, SUM(oi.quantity) AS qty_sold,
       SUM(oi.quantity * oi.unit_price) AS sales
FROM order_item oi
JOIN orders o      ON o.order_id = oi.order_id
JOIN food_item f   ON f.food_id  = oi.food_id
JOIN category c    ON c.category_id = f.category_id
WHERE o.order_status = 'Delivered'
GROUP BY c.category_name
ORDER BY sales DESC;

-- Q8: Top 3 best-selling food items
SELECT f.food_name, r.restaurant_name, SUM(oi.quantity) AS qty_sold
FROM order_item oi
JOIN orders o      ON o.order_id = oi.order_id
JOIN food_item f   ON f.food_id  = oi.food_id
JOIN restaurant r  ON r.restaurant_id = f.restaurant_id
WHERE o.order_status = 'Delivered'
GROUP BY f.food_name, r.restaurant_name
ORDER BY qty_sold DESC, f.food_name
LIMIT 3;

-- Q9: Payment method-wise summary (successful payments)
SELECT payment_method, COUNT(*) AS payments, SUM(amount) AS total_amount
FROM payment
WHERE payment_status = 'Success'
GROUP BY payment_method
ORDER BY total_amount DESC;

-- Q10: Delivery tracking - orders not yet delivered
SELECT o.order_id, c.customer_name, d.delivery_status,
       COALESCE(d.delivery_person, 'Not Assigned') AS delivery_person
FROM delivery d
JOIN orders o   ON o.order_id = d.order_id
JOIN customer c ON c.customer_id = o.customer_id
WHERE d.delivery_status IN ('Pending', 'Out for Delivery')
ORDER BY o.order_id;

-- Q11: Registered customers who have never ordered (LEFT JOIN)
SELECT c.customer_id, c.customer_name, c.city
FROM customer c
LEFT JOIN orders o ON o.customer_id = c.customer_id
WHERE o.order_id IS NULL;

-- Q12: Rank restaurants by sales using RANK()
SELECT restaurant_name, total_sales,
       RANK() OVER (ORDER BY total_sales DESC) AS sales_rank
FROM (
    SELECT r.restaurant_name, SUM(o.total_amount) AS total_sales
    FROM restaurant r
    JOIN orders o ON o.restaurant_id = r.restaurant_id
    WHERE o.order_status = 'Delivered'
    GROUP BY r.restaurant_name
) s
ORDER BY sales_rank;
