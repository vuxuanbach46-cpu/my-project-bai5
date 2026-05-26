use	 demoss2 ;

CREATE TABLE Users (
    user_id INT PRIMARY KEY AUTO_INCREMENT,
    user_name VARCHAR(100),
    total_orders INT
);

INSERT INTO Users (user_name, total_orders)
VALUES
('An', 600),        -- Kim Cương
('Bình', 450),      -- Vàng
('Cường', 120),     -- Vàng
('Dũng', 80),       -- Bạc
('Hà', 20),         -- Bạc
('Lan', NULL),      -- bẫy NULL
('Minh', 0),        -- Bạc
('Nam', 100),       -- Vàng (biên)
('Oanh', 500),      -- Vàng (biên)
('Phúc', 501);      -- Kim Cương

select user_name ,
	case
		when ifnull(total_orders ,0) > 500 then 'Kim Cương' 
        when ifnull(total_orders ,0) between 100 and 500 then 'Vàng'
        else 'Bạc' 
	end as Xep_Hang
from Users ;


-- dùng từ khóa case when để có thể chủ động rẽ nhánh kiểm tra các điều kiện 