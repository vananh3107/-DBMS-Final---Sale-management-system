USE sales_management;

-- -----------------------------------------------------
-- Customers
-- -----------------------------------------------------
INSERT INTO Customers (CustomerName, Address, PhoneNumber) VALUES
('Nguyen Van A',  '123 Giai Phong, Hanoi',          '0912345678'),
('Tran Thi B',   '456 Tran Dai Nghia, Hanoi',       '0987654321'),
('Le Van C',     '789 Le Thanh Nghi, Hanoi',        '0901234567'),
('Pham Minh D',  '12 Da Nang, Hai Phong',           '0934567890'),
('Hoang Lan E',  '34 Nguyen Hue, HCM',              '0978901234'),
('Do Hoang F',   '56 Ly Tu Trong, Da Nang',         '0911223344'),
('Vu Thuy G',    '78 CMT8, HCM',                    '0922334455'),
('Bui Quang H',  '90 Phan Chu Trinh, Hue',          '0933445566'),
('Ngo Minh I',   '11 Bach Khoa, Hanoi',             '0944556677'),
('Dang Van J',   '22 Quan Trung, Ha Dong',          '0955667788');

-- -----------------------------------------------------
-- Employees
-- -----------------------------------------------------
INSERT INTO Employees (EmployeeName, JobTitle) VALUES
('Hung Tran',    'Manager'),
('Giang Nguyen', 'Sales Lead'),
('Minh Thu',     'Sales Staff'),
('Quoc Anh',     'Inventory Clerk'),
('Thanh Hang',   'Sales Staff'),
('Hoang Nam',    'Sales Staff'),
('Bich Phuong',  'Accountant'),
('Duc Thinh',    'Delivery Staff'),
('Mai Anh',      'Customer Support'),
('Tuan Kiet',    'Security');

-- -----------------------------------------------------
-- Products
-- -----------------------------------------------------
INSERT INTO Products (ProductName, Price, StockQuantity) VALUES
('Laptop Dell XPS',            25000000.00, 10),
('iPhone 15 Pro',              28000000.00, 15),
('MacBook M3',                 32000000.00,  8),
('Samsung S24 Ultra',          26000000.00, 12),
('Chuot Logitech G502',         1200000.00, 50),
('Ban phim co Akko',            1500000.00, 30),
('Man hinh Dell UltraSharp',    8500000.00,  5),
('Tai nghe Sony WH-1000XM5',   7000000.00, 10),
('iPad Pro M2',                22000000.00,  7),
('Loa Marshall Stanmore',       9000000.00,  4);

-- -----------------------------------------------------
-- Orders
-- -----------------------------------------------------
INSERT INTO Orders (CustomerID, OrderDate, Status) VALUES
(1,  '2026-04-10', 'Completed'),
(2,  '2026-04-11', 'Completed'),
(3,  '2026-04-12', 'Pending'),
(4,  '2026-04-13', 'Completed'),
(6,  '2026-04-14', 'Completed'),
(7,  '2026-04-15', 'Completed'),
(8,  '2026-04-16', 'Processing'),
(9,  '2026-04-17', 'Completed'),
(10, '2026-04-17', 'Pending'),
(5,  '2026-04-18', 'Completed');

-- -----------------------------------------------------
-- OrderDetails
-- -----------------------------------------------------
INSERT INTO OrderDetails (OrderID, ProductID, Quantity, SalePrice) VALUES
(1,  1,  1, 25000000.00),
(2,  2,  1, 28000000.00),
(3,  3,  1, 32000000.00),
(4,  4,  1, 26000000.00),
(5,  7,  1,  8500000.00),
(6,  8,  1,  7000000.00),
(7,  6,  2,  1500000.00),
(8,  9,  1, 22000000.00),
(9,  10, 1,  9000000.00),
(10, 5,  3,  1200000.00);