USE session06;

CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    full_name VARCHAR(255),
    city VARCHAR(255)
);

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    status ENUM('pending', 'completed', 'cancelled'),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

INSERT INTO customers (customer_id, full_name, city) VALUES
(1, 'Nguyễn Văn An', 'Hà Nội'),
(2, 'Trần Thị Bình', 'TP. Hồ Chí Minh'),
(3, 'Lê Minh Châu', 'Đà Nẵng'),
(4, 'Phạm Quốc Duy', 'Cần Thơ'),
(5, 'Võ Hoàng Em', 'Hải Phòng');

INSERT INTO orders (order_id, customer_id, order_date, status) VALUES
(101, 1, '2025-12-20', 'completed'),
(102, 1, '2025-12-25', 'pending'),
(103, 2, '2025-12-22', 'cancelled'),
(104, 3, '2025-12-28', 'completed'),
(105, 4, '2025-12-29', 'completed');

SELECT
    o.order_id,
    o.order_date,
    o.status,
    c.customer_id,
    c.full_name,
    c.city
FROM orders o
JOIN customers c ON c.customer_id = o.customer_id
ORDER BY o.order_date DESC;

SELECT
    c.customer_id,
    c.full_name,
    c.city,
    COUNT(o.order_id) AS total_orders
FROM customers c
LEFT JOIN orders o ON o.customer_id = c.customer_id
GROUP BY c.customer_id, c.full_name, c.city
ORDER BY total_orders DESC;

SELECT
    c.customer_id,
    c.full_name,
    c.city,
    COUNT(o.order_id) AS total_orders
FROM customers c
JOIN orders o ON o.customer_id = c.customer_id
GROUP BY c.customer_id, c.full_name, c.city
HAVING COUNT(o.order_id) >= 1
ORDER BY total_orders DESC;
