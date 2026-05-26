use	 demoss2 ;

CREATE TABLE Orders (
    order_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_name VARCHAR(100),
    total_amount DECIMAL(10,2),
    status VARCHAR(20),
    reason VARCHAR(50),
    created_at DATETIME
);

INSERT INTO Orders (customer_name, total_amount, status, reason, created_at)
VALUES
('An', 120000, 'FAILED', 'KHACH_HUY', '2026-04-01 10:00:00'),
('Bình', 250000, 'FAILED', 'QUAN_DONG_CUA', '2026-04-01 11:00:00'),
('Cường', 180000, 'FAILED', 'KHONG_CO_TAI_XE', '2026-04-01 12:00:00'),
('Dũng', 300000, 'FAILED', 'BOM_HANG', '2026-04-01 13:00:00'),
('Hà', 220000, 'SUCCESS', NULL, '2026-04-01 14:00:00'),
('Lan', 150000, 'FAILED', 'KHACH_HUY', '2026-04-02 09:00:00'),
('Minh', 270000, 'FAILED', 'QUAN_DONG_CUA', '2026-04-02 10:30:00'),
('Nam', 320000, 'SUCCESS', NULL, '2026-04-02 11:00:00'),
('Oanh', 210000, 'FAILED', 'KHONG_CO_TAI_XE', '2026-04-02 12:00:00'),
('Phúc', 190000, 'FAILED', 'BOM_HANG', '2026-04-02 13:00:00');

select customer_name , reason
from Orders 
where reason = 'KHACH_HUY' or reason = 'QUAN_DONG_CUA' or reason = 'KHONG_CO_TAI_XE'or reason = 'BOM_HANG' ;

select order_id , customer_name , reason
from Orders
where reason in ('KHACH_HUY' , 'QUAN_DONG_CUA' , 'KHONG_CO_TAI_XE' , 'BOM_HANG');
