USE ecommerce_sales_analysis;

INSERT INTO categories (category_name, description)
VALUES
('Electronics', 'Electronic gadgets and devices'),
('Fashion', 'Clothing and accessories'),
('Home Appliances', 'Home and kitchen appliances'),
('Books', 'Educational and entertainment books'),
('Sports', 'Sports and fitness products');

INSERT INTO customers
(first_name, last_name, email, phone, city, state, country, created_at)
VALUES
('Rahul', 'Sharma', 'rahul.sharma@gmail.com', '9876543210', 'Delhi', 'Delhi', 'India', '2025-01-10'),

('Priya', 'Verma', 'priya.verma@gmail.com', '9876543211', 'Mumbai', 'Maharashtra', 'India', '2025-01-15'),

('Amit', 'Singh', 'amit.singh@gmail.com', '9876543212', 'Bangalore', 'Karnataka', 'India', '2025-02-05'),

('Sneha', 'Patel', 'sneha.patel@gmail.com', '9876543213', 'Ahmedabad', 'Gujarat', 'India', '2025-02-20'),

('Arjun', 'Mehta', 'arjun.mehta@gmail.com', '9876543214', 'Pune', 'Maharashtra', 'India', '2025-03-02'),

('Neha', 'Gupta', 'neha.gupta@gmail.com', '9876543215', 'Jaipur', 'Rajasthan', 'India', '2025-03-10'),

('Karan', 'Yadav', 'karan.yadav@gmail.com', '9876543216', 'Lucknow', 'Uttar Pradesh', 'India', '2025-03-25'),

('Anjali', 'Reddy', 'anjali.reddy@gmail.com', '9876543217', 'Hyderabad', 'Telangana', 'India', '2025-04-05'),

('Vikram', 'Joshi', 'vikram.joshi@gmail.com', '9876543218', 'Chandigarh', 'Punjab', 'India', '2025-04-18'),

('Pooja', 'Nair', 'pooja.nair@gmail.com', '9876543219', 'Kochi', 'Kerala', 'India', '2025-05-01');

INSERT INTO products
(product_name, category_id, price, stock_quantity, brand, launch_date)
VALUES

('iPhone 15', 1, 79999.00, 50, 'Apple', '2025-01-01'),

('Samsung Galaxy S24', 1, 69999.00, 40, 'Samsung', '2025-01-05'),

('Nike Running Shoes', 2, 4999.00, 100, 'Nike', '2025-02-01'),

('Levis Jeans', 2, 2999.00, 80, 'Levis', '2025-02-10'),

('LG Refrigerator', 3, 45000.00, 20, 'LG', '2025-03-01'),

('Philips Mixer Grinder', 3, 3500.00, 60, 'Philips', '2025-03-12'),

('Atomic Habits', 4, 599.00, 150, 'Penguin', '2025-04-01'),

('Python for Data Analysis', 4, 899.00, 120, 'OReilly', '2025-04-08'),

('Yonex Badminton Racket', 5, 2500.00, 70, 'Yonex', '2025-05-01'),

('Adidas Football', 5, 1800.00, 90, 'Adidas', '2025-05-05');

INSERT INTO orders
(customer_id, order_date, order_status, shipping_address, total_amount)
VALUES

(1, '2025-05-10', 'Delivered', 'Delhi, India', 239997.00),

(2, '2025-05-11', 'Shipped', 'Mumbai, India', 84798.00),

(3, '2025-05-12', 'Delivered', 'Bangalore, India', 243397.00),

(4, '2025-05-13', 'Pending', 'Ahmedabad, India', 183998.00),

(5, '2025-05-14', 'Delivered', 'Pune, India', 22895.00),

(6, '2025-05-15', 'Cancelled', 'Jaipur, India', 899.00),

(7, '2025-05-16', 'Delivered', 'Lucknow, India', 2500.00),

(8, '2025-05-17', 'Shipped', 'Hyderabad, India', 1800.00),

(9, '2025-05-18', 'Delivered', 'Chandigarh, India', 69999.00),

(10, '2025-05-19', 'Pending', 'Kochi, India', 599.00);


INSERT INTO order_items
(order_id, product_id, quantity, unit_price, discount)
VALUES
(1, 1, 1, 79999.00, 0),
(2, 3, 1, 4999.00, 200),
(3, 6, 1, 3500.00, 100),
(4, 5, 1, 45000.00, 500),
(5, 4, 1, 2999.00, 0),
(6, 8, 1, 899.00, 50),
(7, 9, 1, 2500.00, 0),
(8, 10, 1, 1800.00, 100),
(9, 2, 1, 69999.00, 1000),
(10, 7, 1, 599.00, 0),
(1, 1, 2, 79999.00, 0),
(2, 1, 1, 79999.00, 0),
(3, 1, 3, 79999.00, 0),
(4, 2, 2, 69999.00, 500),
(5, 3, 4, 4999.00, 100);

INSERT INTO payments
(order_id, payment_method, payment_status, payment_date, amount_paid)
VALUES

(1, 'Credit Card', 'Paid', '2025-01-08', 239997.00),

(2, 'UPI', 'Paid', '2025-01-25', 84798.00),

(3, 'Debit Card', 'Paid', '2025-02-14', 243397.00),

(4, 'Net Banking', 'Pending', '2025-03-03', 183998.00),

(5, 'UPI', 'Paid', '2025-03-21', 22895.00),

(6, 'Credit Card', 'Refunded', '2025-04-02', 849.00),

(7, 'Cash on Delivery', 'Paid', '2025-04-18', 2500.00),

(8, 'UPI', 'Paid', '2025-05-06', 1700.00),

(9, 'Debit Card', 'Paid', '2025-05-23', 68999.00),

(10, 'Cash on Delivery', 'Pending', '2025-06-11', 599.00);


INSERT INTO shipments
(order_id, courier_name, shipment_date, delivery_date, shipment_status)
VALUES

(1, 'BlueDart', '2025-01-09', '2025-01-11', 'Delivered'),

(2, 'Delhivery', '2025-01-26', '2025-01-29', 'In Transit'),

(3, 'DTDC', '2025-02-15', '2025-02-18', 'Delivered'),

(4, 'Ecom Express', '2025-04-03', NULL, 'Pending'),

(5, 'BlueDart', '2025-03-22', '2025-03-24', 'Delivered'),

(6, 'India Post', '2025-04-03', NULL, 'Cancelled'),

(7, 'Delhivery', '2025-04-19', '2025-04-21', 'Delivered'),

(8, 'DTDC', '2025-05-07', NULL, 'In Transit'),

(9, 'BlueDart', '2025-05-24', '2025-05-27', 'Delivered'),

(10, 'India Post', '2025-06-12', NULL, 'Pending');