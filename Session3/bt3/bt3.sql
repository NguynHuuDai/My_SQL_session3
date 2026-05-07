-- 1. Tạo bảng khách hàng (Giữ nguyên cấu trúc đề bài cung cấp)
CREATE TABLE CUSTOMERS (
    CustomerID INT PRIMARY KEY AUTO_INCREMENT,
    FullName VARCHAR(100),
    Email VARCHAR(100),
    City VARCHAR(50),
    LastPurchaseDate DATE, -- Ngày mua hàng cuối cùng
    Status VARCHAR(20),   -- Trạng thái tài khoản (Active, Locked...)
    Gender VARCHAR(10),
    DateOfBirth DATE,
    Points INT,
    Address VARCHAR(255)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- 2. Chèn dữ liệu mẫu (Để bạn có thể chạy thử và kiểm tra kết quả)
INSERT INTO CUSTOMERS (FullName, Email, City, LastPurchaseDate, Status) VALUES
('Nguyễn Văn A', 'anv@gmail.com', 'Hà Nội', '2025-05-20', 'Active'), -- Khách tiềm năng (ngủ đông)
('Trần Thị B', 'btt@gmail.com', 'Hà Nội', '2026-02-10', 'Active'),    -- Mới mua (Loại)
('Lê Văn C', NULL, 'Hà Nội', '2025-01-15', 'Active'),               -- Bẫy: Không có Email (Loại)
('Phạm Minh D', 'dpm@gmail.com', 'Hà Nội', '2024-12-01', 'Locked'),   -- Bẫy: Tài khoản bị khóa (Loại)
('Hoàng An E', 'eha@gmail.com', 'TP HCM', '2025-03-01', 'Active');    -- Sai thành phố (Loại)



SELECT 
    FullName, 
    Email
FROM 
    CUSTOMERS
WHERE 
    City = 'Hà Nội'                          --  Đúng khu vực Hà Nội
    AND LastPurchaseDate < '2026-04-01'      --  Đã "ngủ đông" trước ngày 01/04/2026
    AND Email IS NOT NULL                    --  Loại bỏ bẫy dữ liệu Email bị trống
    AND Status = 'Active';                   --  Loại bỏ bẫy tài khoản bị khóa (Locked)