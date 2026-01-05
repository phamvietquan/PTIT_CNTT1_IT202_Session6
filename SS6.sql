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
(5, 4, '2025-01-20', 'pending'),
(6, 1, '2025-01-25', 'completed');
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
-- thêm cột tổng tiền
ALTER TABLE Orders ADD total_amount DECIMAL(10,2);
UPDATE Orders SET total_amount = 1500000.00 WHERE order_id = 1;
UPDATE Orders SET total_amount = 299000.00  WHERE order_id = 2;
UPDATE Orders SET total_amount = 25000000.00 WHERE order_id = 3;
UPDATE Orders SET total_amount = 599000.00  WHERE order_id = 4;
UPDATE Orders SET total_amount = 399000.00 WHERE order_id = 5;
UPDATE Orders SET total_amount = 3000000.00 WHERE order_id = 1;

select c.full_name, SUM(o.total_amount) from Customers c 
Join Orders o On c.customer_id = o.customer_id 
GROUP BY c.customer_id, c.full_name;

select c.full_name, MAX(o.total_amount) AS max_order_value from Customers c 
Join Orders o On c.customer_id = o.customer_id 
GROUP BY c.customer_id, c.full_name;

select c.full_name, SUM(o.total_amount) AS total from Customers c 
Join Orders o ON c.customer_id = o.customer_id
group by c.customer_id, c.full_name order by total desc;

select order_date, SUM(total_amount) from Orders group by order_date;
select order_date, COUNT(order_id) from Orders group by order_date;
select order_date, SUM(total_amount) from Orders group by order_date having SUM(total_amount)>10000000;
-- bảng Products 
CREATE TABLE Products (
    product_id INT primary key,
    product_name VARCHAR(255),
    price DECIMAL(10 , 2 )
);

INSERT INTO Products ( product_id, product_name, price ) 
VALUES (1, 'Áo thun nam', 199000.00),
(2, 'Quần jean nữ', 399000.00),
(3, 'Giày thể thao', 599000.00),
(4, 'Balo laptop', 299000.00),
(5, 'Laptop Gaming', 25000000.00);
-- bảng order_items
CREATE TABLE order_items (
    order_id INT,
    product_id INT,
    quantity INT,
    constraint fk_order_items_product 
    foreign key (product_id) references Products(product_id)
);
INSERT INTO order_items (order_id, product_id, quantity) VALUES
(101, 1, 1),
(102, 1, 2),
(103, 2, 1),
(104, 2, 1),
(105, 3, 3),
(106, 3, 2),
(107, 4, 5),
(108, 5, 4);

select p.product_id, p.product_name, SUM(oi.quantity)
from Products p
join order_items oi ON oi.product_id = p.product_id
group by p.product_id, p.product_name;

select p.product_id, p.product_name, SUM(oi.quantity * p.price)
from Products p
join order_items oi ON oi.product_id = p.product_id
group by p.product_id, p.product_name;

select p.product_id, p.product_name, SUM(oi.quantity * p.price)
from Products p
join order_items oi ON oi.product_id = p.product_id
group by p.product_id, p.product_name
having SUM(oi.quantity * p.price)>5000000;

select c.customer_id, c.full_name, COUNT(o.order_id) AS total_orders, SUM(o.total_amount) AS total_spent, AVG(o.total_amount) AS avg_order_value
from Customers c
join Orders o on c.customer_id = o.customer_id
group by  c.customer_id, c.full_name
having COUNT(o.order_id) >= 3 and SUM(o.total_amount) > 10000000
order by total_spent DESC;

select p.product_name, SUM(oi.quantity) AS total_quantity_sold, SUM(oi.quantity * p.price) AS total_revenue, AVG(p.price) AS avg_price
from Products p
join order_items oi on p.product_id = oi.product_id
group by p.product_id, p.product_name
having SUM(oi.quantity) >= 10
order by total_revenue DESC
limit 5;
