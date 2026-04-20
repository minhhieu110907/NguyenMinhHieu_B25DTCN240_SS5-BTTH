CREATE DATABASE order_manager;
USE order_manager;

CREATE TABLE orders(
order_id INT PRIMARY KEY,
total_amount INT,
note TEXT,
user_id INT,
status VARCHAR(10)
);

INSERT INTO orders (order_id, total_amount, note, user_id, status) VALUES
(1, 2500000, 'đơn gấp giao ngay', 101, 'COMPLETED'),
(2, 4500000, 'giao gấp buổi tối', 102, 'PENDING'),
(3, 3000000, 'đơn hệ thống', NULL, 'COMPLETED'),
(4, 3500000, 'đơn gấp', 103, 'CANCELLED'),
(5, 6000000, 'đơn gấp', 104, 'COMPLETED'),
(6, 3000000, 'bình thường', 105, 'COMPLETED'),
(7, 4800000, 'auto gen', NULL, 'PENDING'),
(8, 4000000, 'auto', NULL, 'CANCELLED'),
(9, 2000000, 'gấp nhẹ', 106, 'COMPLETED'),
(10, 5000000, 'gấp VIP', 107, 'PENDING'),
(11, 1500000, 'auto', NULL, 'COMPLETED'),
(12, 3500000, 'không ưu tiên', 108, 'PENDING'),
(13, 2200000, 'gấp xử lý nhanh', 109, 'COMPLETED'),
(14, 4100000, 'gấp trong ngày', 110, 'PENDING'),
(15, 3900000, 'auto system', NULL, 'COMPLETED'),
(16, 2700000, 'đơn gấp nội bộ', 111, 'COMPLETED'),
(17, 5200000, 'gấp cao cấp', 112, 'PENDING'),
(18, 3300000, 'auto created', NULL, 'PENDING'),
(19, 2900000, 'bình thường', 113, 'COMPLETED'),
(20, 4700000, 'gấp ngay lập tức', 114, 'COMPLETED');


SELECT order_id, total_amount, note, user_id, status, total_amount,
	CASE 
		WHEN total_amount > 4000000 THEN 'Nguy hiểm'
        ELSE 'Bình thường'
	END as 'Alert_Level'
FROM orders
WHERE total_amount BETWEEN 2000000 AND 5000000
AND status <> 'CANCELLED'
AND ( note LIKE '% gấp %' OR user_id IS NULL )
ORDER BY total_amount DESC
LIMIT 20 OFFSET 40;