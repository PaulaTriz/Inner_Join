
USE Lista5;

CREATE TABLE Suppliers (
    SupplierID INT PRIMARY KEY,
    SupplierName VARCHAR(100) NOT NULL
);

CREATE TABLE Products (
    ProductID INT PRIMARY KEY,
    ProductName VARCHAR(100) NOT NULL,
    SupplierID INT,
    FOREIGN KEY (SupplierID) REFERENCES Suppliers(SupplierID)
);

CREATE TABLE Shippers (
    ShipperID INT PRIMARY KEY,
    ShipperName VARCHAR(100) NOT NULL
);

CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    ProductID INT,
    ShipperID INT,
    OrderDate DATE,
    FOREIGN KEY (ProductID) REFERENCES Products(ProductID),
    FOREIGN KEY (ShipperID) REFERENCES Shippers(ShipperID)
);

INSERT INTO Suppliers VALUES
(1, 'Fornecedor A'),
(2, 'Fornecedor B'),
(3, 'Fornecedor C');

INSERT INTO Products VALUES
(101, 'Notebook', 1),
(102, 'Mouse', 1),
(103, 'Teclado', 2),
(104, 'Monitor', NULL);

INSERT INTO Shippers VALUES
(1, 'Correios'),
(2, 'Transportadora XP'),
(3, 'Log Express');

INSERT INTO Orders VALUES
(1001, 101, 1, '2025-06-01'),
(1002, 102, 2, '2025-06-02'),
(1003, 103, 2, '2025-06-03');

-- 1
SELECT p.ProductName, s.SupplierName, s.Country
FROM Products p
INNER JOIN Suppliers s ON p.SupplierID = s.SupplierID
WHERE p.CategoryID = 2;

-- 2
SELECT o.OrderID, o.OrderDate, s.ShipperName
FROM Orders o
INNER JOIN Shippers s ON o.ShipperID = s.ShipperID;

-- 3
SELECT p.ProductName, s.City
FROM Products p
INNER JOIN Suppliers s ON p.SupplierID = s.SupplierID
WHERE p.Price > 50; -- Dependendo do schema, a coluna pode ser Price ou UnitPrice

-- 4
SELECT o.OrderID, s.ShipperName
FROM Orders o
INNER JOIN Shippers s ON o.ShipperID = s.ShipperID
WHERE s.ShipperName = 'Speedy Express';

-- 5
SELECT p.ProductName, s.SupplierName
FROM Products p
INNER JOIN Suppliers s ON p.SupplierID = s.SupplierID
WHERE s.Country IN ('Brazil', 'USA');

-- 6
SELECT o.OrderID, o.OrderDate, s.Phone
FROM Orders o
INNER JOIN Shippers s ON o.ShipperID = s.ShipperID
WHERE o.OrderDate BETWEEN '2023-01-01' AND '2023-12-12'; 


-- 7
SELECT s.SupplierName, p.ProductName
FROM Products p
INNER JOIN Suppliers s ON p.SupplierID = s.SupplierID
WHERE p.Price BETWEEN 10 AND 20;

-- 8
SELECT o.OrderID, s.ShipperName
FROM Orders o
INNER JOIN Shippers s ON o.ShipperID = s.ShipperID
ORDER BY s.ShipperName ASC;

-- 9
SELECT s.SupplierName, p.ProductName
FROM Suppliers s
LEFT JOIN Products p ON s.SupplierID = p.SupplierID;

-- 10
SELECT s.ShipperName, COUNT(o.OrderID) AS TotalPedidos
FROM Shippers s
LEFT JOIN Orders o ON s.ShipperID = o.ShipperID
GROUP BY s.ShipperName;

-- 11
SELECT p.ProductName, s.SupplierName
FROM Products p
RIGHT JOIN Suppliers s ON p.SupplierID = s.SupplierID;

-- 12
SELECT s.SupplierName, p.ProductName
FROM Suppliers s
LEFT JOIN Products p ON s.SupplierID = p.SupplierID
WHERE s.Country = 'Germany';

-- 13
SELECT o.OrderID, s.ShipperName
FROM Orders o
RIGHT JOIN Shippers s ON o.ShipperID = s.ShipperID;

-- 14
SELECT p.ProductName, s.SupplierName, sh.ShipperName
FROM OrderDetails od
INNER JOIN Orders o ON od.OrderID = o.OrderID
INNER JOIN Products p ON od.ProductID = p.ProductID
INNER JOIN Suppliers s ON p.SupplierID = s.SupplierID
INNER JOIN Shippers sh ON o.ShipperID = sh.ShipperID ;


-- 15
SELECT DISTINCT s.SupplierName, s.City, o.OrderDate
FROM OrderDetails od
INNER JOIN Orders o ON od.OrderID = o.OrderID
INNER JOIN Products p ON od.ProductID = p.ProductID
INNER JOIN Suppliers s ON p.SupplierID = s.SupplierID
INNER JOIN Shippers sh ON o.ShipperID = sh.ShipperID
WHERE sh.ShipperName = 'United Package';


-- 16
SELECT s.SupplierName, p.ProductName
FROM Suppliers s
INNER JOIN Products p ON s.SupplierID = p.SupplierID
LEFT JOIN OrderDetails od ON p.ProductID = od.ProductID
WHERE od.OrderID IS NULL;

-- 17
SELECT s.ContactName, p.ProductName
FROM Products p
INNER JOIN Suppliers s ON p.SupplierID = s.SupplierID
WHERE p.CategoryID IN (1, 3, 5) AND s.Country = 'UK';

-- 18
SELECT s.SupplierName, COUNT(DISTINCT od.OrderID) AS QuantidadePedidos
FROM Suppliers s
INNER JOIN Products p ON s.SupplierID = p.SupplierID
INNER JOIN OrderDetails od ON p.ProductID = od.ProductID
GROUP BY s.SupplierName;

-- 19
SELECT p.ProductName, p.CategoryID, s.SupplierName
FROM Products p
INNER JOIN Suppliers s ON p.SupplierID = s.SupplierID
WHERE p.Price > (SELECT AVG(Price) FROM Products);

-- 20
SELECT o.OrderID, s.SupplierName, sh.ShipperName
FROM Orders o
INNER JOIN OrderDetails od ON o.OrderID = od.OrderID
INNER JOIN Products p ON od.ProductID = p.ProductID
INNER JOIN Suppliers s ON p.SupplierID = s.SupplierID
INNER JOIN Shippers sh ON o.ShipperID = sh.ShipperID;