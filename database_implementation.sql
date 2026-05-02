USE sales_management;


#Triggers: Automatic inventory update upon order placements
DROP TRIGGER IF EXISTS after_order_details_insert;
DELIMITER //
CREATE TRIGGER after_order_details_insert
AFTER INSERT ON OrderDetails
FOR EACH ROW
BEGIN
    UPDATE Products
    SET StockQuantity = StockQuantity - NEW.Quantity
    WHERE ProductID = NEW.ProductID;
END //
DELIMITER ;



#Triggers: Automatic inventory update upon order cancellations
DROP TRIGGER IF EXISTS after_order_details_delete;
DELIMITER //
CREATE TRIGGER after_order_details_delete
AFTER DELETE ON OrderDetails
FOR EACH ROW
BEGIN
    UPDATE Products
    SET StockQuantity = StockQuantity + OLD.Quantity
    WHERE ProductID = OLD.ProductID;
END //
DELIMITER ;



#Stored Procedure: 
#Create a quick order
DROP PROCEDURE IF EXISTS CreateOrderBasic;
DELIMITER //
CREATE PROCEDURE CreateOrderBasic(
    IN p_CustomerID INT,
    IN p_ProductID INT,
    IN p_Quantity INT,
    IN p_SalePrice DECIMAL(10,2)
)
BEGIN
    INSERT INTO Orders (CustomerID, OrderDate, Status) 
    VALUES (p_CustomerID, CURDATE(), 'Completed');
    SET @new_order_id = LAST_INSERT_ID();
	INSERT INTO OrderDetails (OrderID, ProductID, Quantity, SalePrice)
    VALUES (@new_order_id, p_ProductID, p_Quantity, p_SalePrice);
END //
DELIMITER ;

#Update stock quantity manually (e.g. restock)
DROP PROCEDURE IF EXISTS UpdateStock;
DELIMITER //
CREATE PROCEDURE UpdateStock(
    IN p_ProductID INT,
    IN p_Quantity  INT  
)
BEGIN
    UPDATE Products
    SET StockQuantity = StockQuantity + p_Quantity
    WHERE ProductID = p_ProductID;
END //
DELIMITER ;



#View sales report
DROP VIEW IF EXISTS v_Sales_Report;
CREATE OR REPLACE VIEW v_Sales_Report AS
SELECT 
    o.OrderID,
    o.OrderDate,
    c.CustomerName,
    p.ProductName,
    od.Quantity,
    od.SalePrice,
    (od.Quantity * od.SalePrice) AS TotalLineAmount,
    o.Status
FROM OrderDetails od
JOIN Orders o ON od.OrderID = o.OrderID
JOIN Customers c ON o.CustomerID = c.CustomerID
JOIN Products p ON od.ProductID = p.ProductID;

#View daily order
DROP VIEW IF EXISTS v_Daily_Orders;
CREATE OR REPLACE VIEW v_Daily_Orders AS
SELECT 
    DATE(o.OrderDate)              AS OrderDay,
    COUNT(DISTINCT o.OrderID)      AS TotalOrders,
    SUM(od.Quantity * od.SalePrice) AS DailyRevenue
FROM Orders o
JOIN OrderDetails od ON o.OrderID = od.OrderID
GROUP BY DATE(o.OrderDate)
ORDER BY OrderDay DESC;


#Indexes to enhance query efficiency
CREATE INDEX idx_customer_name ON Customers(CustomerName);
CREATE INDEX idx_product_name ON Products(ProductName);
CREATE INDEX idx_order_date ON Orders(OrderDate);



#Function: Calculate the total price after discount
DROP FUNCTION IF EXISTS CalculateDiscountPrice;
DELIMITER //
CREATE FUNCTION CalculateDiscountPrice(price DECIMAL(10,2), discount DECIMAL(5,2)) 
RETURNS DECIMAL(10,2)
DETERMINISTIC
BEGIN
    RETURN price * (1 - discount/100);
END //
DELIMITER ;