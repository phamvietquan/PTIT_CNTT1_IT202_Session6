create database thuongmaidientu;
use thuongmaidientu;
-- bảng customer
CREATE TABLE Customers (
customer_id INT,
full_name VARCHAR(255),
city VARCHAR(255)
);
-- thêm dữ liệu 
INSERT INTO Customers (customer_id, full_name, city) 
VALUES (1, 'Nguyễn Văn An', 'Hà Nội'),
(2, 'Trần Thị Bình', 'TP. Hồ Chí Minh'),
(3, 'Lê Văn Cường', 'Đà Nẵng'),
(4, 'Phạm Thị Dung', 'Cần Thơ'),
(5, 'Hoàng Minh Đức', 'Hải Phòng');
-- bảng order
CREATE TABLE Orders (
order_id INT,
customer_id INT,
order_date DATE,
status ENUM('pending', 'completed', 'cancelled')
);
-- thêm dữ liệu 
INSERT INTO Orders (order_id, customer_id, order_date, status)
VALUES
(1, 1, '2025-01-05', 'completed'),
(2, 2, '2025-01-10', 'pending'),
(3, 1, '2025-01-15', 'completed'),
(4, 3, '2025-01-18', 'cancelled'),
(5, 4, '2025-01-20', 'pending');
-- ds đơn hàng kèm tên khách hàng
SELECT o.order_id, c.full_name, o.order_date, o.status
FROM Orders o
JOIN Customers c ON o.customer_id = c.customer_id;
-- ds khách hàng đã đặt bnh đơn 
SELECT c.full_name, COUNT(o.order_id) AS total_orders
FROM Customers c
LEFT JOIN Orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.full_name;
-- ds khách hàng có ít nhất 1 đơn hàng
SELECT c.full_name, COUNT(o.order_id) AS total_orders
FROM Customers c
JOIN Orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.full_name
HAVING COUNT(o.order_id) >= 1;
