CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    customer_name VARCHAR(100),
    city VARCHAR(50)
);
CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INT REFERENCES customers(customer_id),
    order_date DATE,
    total_amount NUMERIC(10,2)
);
CREATE TABLE order_items (
    item_id SERIAL PRIMARY KEY,
    order_id INT REFERENCES orders(order_id),
    product_name VARCHAR(100),
    quantity INT,
    price NUMERIC(10,2)
);

-- Thêm một vài dữ liệu giả lập
INSERT INTO customers (customer_name, city) VALUES
('Nguyễn Văn A', 'Hà Nội'), ('Trần Thị B', 'Đà Nẵng'), ('Lê Văn C', 'Hồ Chí Minh');

INSERT INTO orders (customer_id, order_date, total_amount) VALUES
(1, '2024-01-10', 12000.00), (2, '2024-01-15', 8000.00), (3, '2024-02-20', 15000.00);

INSERT INTO order_items (order_id, product_name, quantity, price) VALUES
(1, 'Laptop', 1, 12000.00), (2, 'Điện thoại', 1, 8000.00), (3, 'Tivi', 1, 15000.00);

--Yêu cầu 1:
SELECT
    c.customer_name,
    o.order_date,
    o.total_amount
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id;
--Yêu cầu 2:
SELECT
    SUM(total_amount) AS total_revenue,
    AVG(total_amount) AS avg_order_value,
    MAX(total_amount) AS max_order_value,
    MIN(total_amount) AS min_order_value,
    COUNT(order_id) AS total_orders
FROM orders;
--Yêu cầu 3:
SELECT
    c.city,
    SUM(o.total_amount) AS total_revenue
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.city
HAVING SUM(o.total_amount) > 10000;
--Yêu cầu 4:
SELECT
    c.customer_name,
    o.order_date,
    oi.product_name,
    oi.quantity,
    oi.price
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
JOIN order_items oi ON o.order_id = oi.order_id;
--Yêu cầu 5:
SELECT
    c.customer_name,
    SUM(o.total_amount) AS total_revenue
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name
HAVING SUM(o.total_amount) >= ALL (
SELECT SUM(total_amount)
FROM orders
GROUP BY customer_id
);