-- 1. Cấu trúc bảng ban đầu
CREATE TABLE SHIPPERS (
    ShipperID INT PRIMARY KEY AUTO_INCREMENT,
    ShipperName VARCHAR(255),
    Phone VARCHAR(20)
);

-- Sửa LỖI 1: Thêm dấu nháy đơn đóng cho 'Giao Hàng Nhanh'
INSERT INTO SHIPPERS (ShipperName, Phone)
VALUES ('Giao Hàng Nhanh', '0901234567');

-- Sửa LỖI 2: Chỉ định rõ cột và thêm thông tin Phone
INSERT INTO SHIPPERS (ShipperName, Phone)
VALUES ('Viettel Post', '19008095'); 

