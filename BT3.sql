create database BT3;
use BT3;

CREATE TABLE CUSTOMERS (
    CustomerID INT PRIMARY KEY AUTO_INCREMENT,
    FullName VARCHAR(100),
    Email VARCHAR(100),
    City VARCHAR(50),
    LastPurchaseDate DATE,
    Status VARCHAR(20),
    Gender VARCHAR(10),
    DateOfBirth DATE,
    Points INT,
    Address VARCHAR(255)
);

INSERT INTO CUSTOMERS (FullName, Email, City, LastPurchaseDate, Status) VALUES
('Nguyễn Văn A', 'a@gmail.com', 'Hà Nội', '2025-05-20', 'Active'),     -- >6 tháng ✔
('Trần Thị B', 'b@gmail.com', 'Hà Nội', '2026-02-10', 'Active'),       -- mới mua ❌
('Lê Văn C', NULL, 'Hà Nội', '2025-01-15', 'Active'),                  -- NULL email ❌
('Phạm Minh D', 'd@gmail.com', 'Hà Nội', '2024-12-01', 'Locked'),      -- bị khóa ❌
('Hoàng Anh E', 'e@gmail.com', 'TP HCM', '2025-03-01', 'Active'),      -- sai thành phố ❌
('Đỗ Thị F', '', 'Hà Nội', '2025-03-10', 'Active');                    -- email rỗng ❌

SELECT FullName, Email
FROM CUSTOMERS
WHERE City = 'Hà Nội'
  AND LastPurchaseDate < '2025-10-01'
  AND Email IS NOT NULL
  AND Email <> ''
  AND Status = 'Active'; 