use	 demoss2 ;

CREATE TABLE Orders (
    order_id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT NULL,
    total_amount DECIMAL(18,2),
    status VARCHAR(20),
    note VARCHAR(255),
    created_at DATETIME
);

INSERT INTO Orders (user_id, total_amount, status, note, created_at)
VALUES
-- ✔️ Hợp lệ (trong khoảng, AVAILABLE, có 'gấp')
(1, 2500000, 'COMPLETED', 'giao gấp cho khách', '2026-04-01 10:00:00'),
-- ✔️ Hợp lệ (trong khoảng, AVAILABLE, user_id NULL)
(NULL, 3000000, 'PENDING', 'đơn hệ thống', '2026-04-01 11:00:00'),
-- ✔️ Hợp lệ (trong khoảng, AVAILABLE, có 'gấp', >4tr → Nguy hiểm)
(2, 4500000, 'COMPLETED', 'khách cần gấp', '2026-04-01 12:00:00'),
-- ✔️ Hợp lệ (trong khoảng, AVAILABLE, không 'gấp' nhưng user_id NULL)
(NULL, 2200000, 'COMPLETED', 'đơn test', '2026-04-01 13:00:00'),
-- ❌ Sai: CANCELLED (phải bị loại)
(3, 3000000, 'CANCELLED', 'giao gấp', '2026-04-01 14:00:00'),
-- ❌ Sai: ngoài khoảng (< 2tr)
(4, 1500000, 'COMPLETED', 'gấp', '2026-04-01 15:00:00'),
-- ❌ Sai: ngoài khoảng (> 5tr)
(5, 7000000, 'COMPLETED', 'gấp', '2026-04-01 16:00:00'),
-- ❌ Sai: không 'gấp' và user_id có giá trị
(6, 3000000, 'COMPLETED', 'bình thường', '2026-04-01 17:00:00'),
-- ✔️ Hợp lệ (biên 2tr)
(7, 2000000, 'PENDING', 'gấp nhẹ', '2026-04-02 09:00:00'),
-- ✔️ Hợp lệ (biên 5tr → Nguy hiểm)
(8, 5000000, 'COMPLETED', 'gấp luôn', '2026-04-02 10:00:00'),
-- ✔️ Hợp lệ (user NULL + >4tr → Nguy hiểm)
(NULL, 4200000, 'PENDING', 'auto gen', '2026-04-02 11:00:00'),
-- ❌ Sai: CANCELLED + user NULL (bẫy OR)
(NULL, 3500000, 'CANCELLED', 'auto gấp', '2026-04-02 12:00:00'),
-- ✔️ Hợp lệ (note có 'gấp' nhưng viết thường/hoa)
(9, 2800000, 'COMPLETED', 'GẤP ngay', '2026-04-02 13:00:00'),
-- ❌ Sai: note không chứa 'gấp' (không thỏa OR)
(10, 2600000, 'COMPLETED', 'không cần', '2026-04-02 14:00:00'),
-- ✔️ Hợp lệ (user NULL)
(NULL, 2100000, 'COMPLETED', NULL, '2026-04-02 15:00:00');

select order_id , user_id ,total_amount , status ,note ,
	case
		when total_amount > 4000000 then 'Nguy hiểm'
        else 'Bình thường'
	end as Alert_Level 
from Orders
where total_amount between 2000000 and 5000000
and  status <> 'CANCELLED'
and (note like '%gấp%' or user_id is null)
order by total_amount desc
limit 3 offset 6;


-- Bản vẽ logic : sử dụng toán tử or ở yêu cầu số 3 dễ sai vì trong
-- sql có sự ưu tiền toán tử and chạy trc toán tử or
-- Quy trình chống bẫy đầu vào 
-- if (page <= 0){
--	page = 1 ;
-- }   