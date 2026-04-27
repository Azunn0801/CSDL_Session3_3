- 1. Tạo bảng khách hàng với hàng chục cột (mô phỏng bảng lớn)
CREATE TABLE CUSTOMERS (
CustomerID INT PRIMARY KEY AUTO_INCREMENT,
FullName VARCHAR(100),
Email VARCHAR(100),
City VARCHAR(50),
LastPurchaseDate DATE, -- Ngày mua hàng cuối cùng
Status VARCHAR(20),
Gender VARCHAR(10),
DateOfBirth DATE,
Points INT,
Address VARCHAR(255)
-- Trạng thái tài khoản (Active, Locked. . . )
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;
-- 2. Dữ liệu mẫu với các "Bây dữ liệu"
-- Lưu ý: Trong MySQL không cần tiền tổ N' trước các chuối tiếng Việt
INSERT INTO CUSTOMERS (FullName, Email, City, LastPurchaseDate, Status) VALUES
( 'Nguyên Văn A', 'anv@gmail.com', 'Hà Nội', '2025-05-20', 'Active'), -- Khách tiềm năng (hơn 6
tháng )
('Trần Thị B', 'btt@gmail.com', 'Hà Nội', '2026-02-10', 'Active' ),
'Lê Văn C', NULL, 'Hà Nội', '2025-01-15' , 'Active' ),
( 'Phạm Minh D', 'dpm@gmail.com', 'Hà Nội', '2024-12-01', 'Locked' ),
('Hoang An E' , 'eha@gmail. com' , 'TP HCM',
'2025-03-01', 'Active');
-- Mới mua (loại)
-- Lối: Không có Email
-- Lối: Tài khoản bị khó
-- Lôi: Sai thành phố

SELECT FullName, Email
FROM CUSTOMERS
WHERE City = 'Hà Nội'
  AND LastPurchaseDate < '2026-04-01'
  AND Email IS NOT NULL
  AND Status = 'Active';