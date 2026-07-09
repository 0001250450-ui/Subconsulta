--Exercício 1
SELECT ProductName, Price 
FROM Products 
WHERE Price > (SELECT AVG(Price) FROM Products)
LIMIT 15;

--Exercício 2
SELECT CONCAT(LastName, ' ', FirstName) AS EmployeeName
FROM Employees
WHERE BirthDate < (SELECT MAX(BirthDate) FROM Employees)
LIMIT 5;

--Exercício 3
SELECT ProductName, Price,
       (SELECT AVG(sub.Price) FROM Products sub WHERE sub.CategoryID = p.CategoryID) AS AvgCategoryPrice
FROM Products p
LIMIT 10;

--Exercício 4
SELECT CONCAT(CustomerName, ' - ', Country) AS ClientCountry
FROM Customers
WHERE Country = (SELECT Country FROM Suppliers WHERE SupplierID = 1);

--Exercício 5
SELECT ProductName, Price
FROM Products
WHERE (Price * 10) < (SELECT MAX(Price) FROM Products)
LIMIT 12;

--Exercício 6
SELECT CustomerName,
       CONCAT('Última compra em: ', (SELECT MAX(OrderDate) FROM Orders o WHERE o.CustomerID = c.CustomerID)) AS LastOrder
FROM Customers c
LIMIT 8;

--Exercício 7
SELECT OrderDetailID, Quantity
FROM OrderDetails
WHERE Quantity = (SELECT MAX(Quantity) FROM OrderDetails)
LIMIT 5;

--Exercício 8
SELECT CONCAT(ShipperName, ' - ', Phone) AS ShipperContact
FROM Shippers
WHERE ShipperID IN (SELECT ShipperID FROM Orders WHERE CustomerID = 4)
LIMIT 3;

--Exercício 9
SELECT ProductName, NewPrice
FROM (
    SELECT ProductName, (Price * 0.80) AS NewPrice
    FROM Products
) AS DiscountedProducts
WHERE NewPrice > 50
LIMIT 10;

--Exercício 10
SELECT CONCAT(ProductName, ' (', Unit, ')') AS ProductUnit
FROM Products
WHERE SupplierID IN (SELECT SupplierID FROM Suppliers WHERE City = 'London');

--Exercício 11
SELECT EmployeeID, COUNT(OrderID) AS TotalOrders
FROM Orders
WHERE OrderID IN (
    SELECT od.OrderID 
    FROM OrderDetails od
    JOIN Products p ON od.ProductID = p.ProductID
    WHERE p.ProductName = 'Chais'
)
GROUP BY EmployeeID;

--Exercício 12
SELECT City, COUNT(CustomerID) AS TotalCustomers
FROM Customers
WHERE City IN (SELECT DISTINCT City FROM Suppliers)
GROUP BY City
LIMIT 5;

--Exercício 13
SELECT ProductID, COUNT(*) AS TimesSold
FROM OrderDetails
WHERE ProductID IN (
    SELECT ProductID FROM Products 
    WHERE CategoryID = (SELECT CategoryID FROM Categories WHERE CategoryName = 'Beverages')
)
GROUP BY ProductID;

--Exercício 14
SELECT 
    CASE WHEN TotalQuantity > 50 THEN '> 50' ELSE '<= 50' END AS QuantityRange,
    COUNT(OrderID) AS TotalOrders
FROM (
    SELECT OrderID, SUM(Quantity) AS TotalQuantity
    FROM OrderDetails
    GROUP BY OrderID
) AS OrderSums
GROUP BY QuantityRange;

--Exercício 15
SELECT c.CategoryName, COUNT(p.ProductID) AS TotalProducts
FROM Products p
JOIN Categories c ON p.CategoryID = c.CategoryID
WHERE p.Price > (SELECT AVG(sub.Price) FROM Products sub WHERE sub.CategoryID = p.CategoryID)
GROUP BY c.CategoryName;

--Exercício 16
SELECT ShipperID, COUNT(OrderID) AS TotalOrders
FROM Orders o
WHERE EXISTS (
    SELECT 1 FROM Orders sub 
    WHERE sub.OrderID = o.OrderID AND YEAR(sub.OrderDate) = 1996
)
GROUP BY ShipperID;

--Exercício 17
SELECT SupplierID, COUNT(ProductID) AS TotalProducts
FROM Products
WHERE SupplierID IN (
    SELECT SupplierID FROM Suppliers 
    WHERE Country IN (SELECT DISTINCT Country FROM Customers)
)
GROUP BY SupplierID
LIMIT 10;

--Exercício 18
SELECT Country,
       (SELECT COUNT(OrderID) FROM Orders o 
        JOIN Customers sub ON o.CustomerID = sub.CustomerID 
        WHERE sub.Country = Customers.Country) AS TotalCountryOrders
FROM Customers
GROUP BY Country;

--Exercício 19
SELECT ProductID, SUM(Quantity) AS TotalSold
FROM OrderDetails
WHERE ProductID IN (SELECT ProductID FROM Products WHERE Price > 20)
GROUP BY ProductID
ORDER BY TotalSold DESC
LIMIT 5;

--Exercício 20
SELECT City, COUNT(CustomerID) AS VIPClientCount
FROM (
    SELECT c.CustomerID, c.City
    FROM Customers c
    JOIN Orders o ON c.CustomerID = o.CustomerID
    GROUP BY c.CustomerID, c.City
    HAVING COUNT(o.OrderID) > 3
) AS VIPCustomers
GROUP BY City;

--Exercício 21
SELECT EmployeeID, COUNT(OrderID) AS TotalOrders
FROM Orders
GROUP BY EmployeeID
HAVING COUNT(OrderID) > (
    SELECT AVG(OrderCount) 
    FROM (SELECT COUNT(OrderID) AS OrderCount FROM Orders GROUP BY EmployeeID) AS Sub
);

--Exercício 22
SELECT c.CategoryID, c.CategoryName
FROM Products p
JOIN Categories c ON p.CategoryID = c.CategoryID
GROUP BY c.CategoryID, c.CategoryName
HAVING AVG(p.Price) > (SELECT AVG(Price) FROM Products);

--Exercício 23
SELECT Country, COUNT(CustomerID) AS ClientCount
FROM Customers
GROUP BY Country
HAVING COUNT(CustomerID) = (SELECT COUNT(CustomerID) FROM Customers WHERE Country = 'USA');

--Exercício 24
SELECT OrderID, SUM(Quantity) AS TotalQuantity
FROM OrderDetails
GROUP BY OrderID
HAVING SUM(Quantity) > (SELECT MAX(Quantity) FROM OrderDetails);

--Exercício 25
SELECT SupplierID, COUNT(ProductID) AS ProductCount
FROM Products
GROUP BY SupplierID
HAVING COUNT(ProductID) > ALL (
    SELECT COUNT(ProductID) FROM Products p
    JOIN Suppliers s ON p.SupplierID = s.SupplierID
    WHERE s.Country = 'UK'
    GROUP BY s.SupplierID
);

--Exercício 26
SELECT CustomerID, COUNT(OrderID) AS OrderCount
FROM Orders
GROUP BY CustomerID
HAVING COUNT(OrderID) > (SELECT COUNT(OrderID) FROM Orders WHERE CustomerID = 1)
LIMIT 5;

--Exercício 27
SELECT CategoryID, MAX(Price) AS MaxPrice
FROM Products
GROUP BY CategoryID
HAVING MAX(Price) < 100;

--Exercício 28
SELECT EmployeeID, COUNT(OrderID) AS OrderCount
FROM Orders
GROUP BY EmployeeID
HAVING EXISTS (SELECT 1 FROM Orders WHERE OrderDate = '1996-07-04');

--Exercício 29
SELECT ProductID, SUM(Quantity) AS TotalQuantity
FROM OrderDetails
GROUP BY ProductID
HAVING SUM(Quantity) > (
    SELECT SUM(Quantity) FROM OrderDetails 
    WHERE ProductID = (SELECT ProductID FROM Products WHERE ProductName = 'Tofu')
);

--Exercício 30
SELECT City, COUNT(SupplierID) AS SupplierCount
FROM Suppliers
GROUP BY City
HAVING COUNT(SupplierID) = (SELECT COUNT(*) FROM Shippers);

--Exercício 31
CREATE TABLE Produtos_Fornecedores_EUA AS
SELECT * FROM Products
WHERE SupplierID IN (SELECT SupplierID FROM Suppliers WHERE Country = 'USA');

--Exercício 32
CREATE TABLE Clientes_Compradores AS
SELECT * FROM Customers
WHERE CustomerID IN (SELECT DISTINCT CustomerID FROM Orders);

--Exercício 33
CREATE TABLE Produtos_AcimaDaMedia AS
SELECT ProductName, Price
FROM Products
WHERE Price > (SELECT AVG(Price) FROM Products);

--Exercício 34
CREATE TABLE Equipa_Londres AS
SELECT DISTINCT CONCAT(FirstName, ' ', LastName) AS EmployeeName
FROM Employees e
WHERE EXISTS (
    SELECT 1 FROM Orders o
    JOIN Customers c ON o.CustomerID = c.CustomerID
    WHERE o.EmployeeID = e.EmployeeID AND c.City = 'London'
);

--Exercício 35
CREATE TABLE Encomendas_Volumosas AS
SELECT OrderID, TotalQuantity
FROM (
    SELECT OrderID, SUM(Quantity) AS TotalQuantity
    FROM OrderDetails
    GROUP BY OrderID
) AS Sub
WHERE TotalQuantity > 100;

--Exercício 36
CREATE TABLE Ultimas_Encomendas AS
SELECT * FROM Orders o
WHERE OrderDate = (SELECT MAX(OrderDate) FROM Orders sub WHERE sub.CustomerID = o.CustomerID);

--Exercício 37
CREATE TABLE Categorias_Sem_Produtos AS
SELECT * FROM Categories
WHERE CategoryID NOT IN (SELECT DISTINCT CategoryID FROM Products WHERE CategoryID IS NOT NULL);

--Exercício 38
CREATE TABLE Super_Clientes AS
SELECT * FROM Customers
WHERE CustomerID > ALL (SELECT EmployeeID FROM Employees)
LIMIT 5;

--Exercício 39
CREATE TABLE Tabela_Auditoria AS
SELECT ProductName, Price,
       (SELECT COUNT(*) FROM Products) AS TotalProducts
FROM Products;

--Exercício 40
CREATE TABLE Logistica_Ativa AS
SELECT * FROM Shippers
WHERE ShipperID IN (
    SELECT ShipperID FROM Orders WHERE OrderID IN (
        SELECT OrderID FROM OrderDetails WHERE ProductID IN (
            SELECT ProductID FROM Products WHERE CategoryID = (
                SELECT CategoryID FROM Categories WHERE CategoryName = 'Seafood'
            )
        )
    )
);
--Exercício 41
SELECT CONCAT(CustomerName, ' - ', City) AS ClientCity, COUNT(OrderID) AS OrderCount
FROM Customers c
JOIN Orders o ON c.CustomerID = o.CustomerID
GROUP BY c.CustomerID, c.CustomerName, c.City
HAVING COUNT(OrderID) > (
    SELECT AVG(CityOrders) FROM (
        SELECT COUNT(subO.OrderID) AS CityOrders, subC.City 
        FROM Orders subO 
        JOIN Customers subC ON subO.CustomerID = subC.CustomerID 
        GROUP BY subC.CustomerID, subC.City
    ) AS CitySub WHERE CitySub.City = c.City
)
LIMIT 5;

--Exercício 42
CREATE TABLE Relatorio_Precos AS
SELECT ProductName, Price,
       (Price - (SELECT AVG(Price) FROM Products)) AS PriceDifference
FROM Products
LIMIT 20;

--Exercício 43
SELECT CONCAT('Categoria: ', CategoryName) AS CategoryLabel, COUNT(ProductID) AS ProductCount
FROM Products p
JOIN Categories c ON p.CategoryID = c.CategoryID
WHERE p.CategoryID IN (SELECT DISTINCT CategoryID FROM Products WHERE Price > 50)
GROUP BY c.CategoryID, c.CategoryName;

--Exercício 44
CREATE TABLE Funcionarios_Destaque AS
SELECT EmployeeID, COUNT(OrderID) AS ProcessedOrders
FROM Orders
GROUP BY EmployeeID
HAVING COUNT(OrderID) > (SELECT COUNT(OrderID) FROM Orders WHERE EmployeeID = 3);

--Exercício 45
SELECT CONCAT(ProductName, ' - Ação Necessária') AS ActionItem, PendingStock
FROM (
    SELECT p.ProductName, SUM(od.Quantity) AS PendingStock
    FROM OrderDetails od
    JOIN Products p ON od.ProductID = p.ProductID
    GROUP BY p.ProductID, p.ProductName
) AS StockTable
ORDER BY PendingStock DESC
LIMIT 10;

--Exercício 46
SELECT SupplierID, COUNT(ProductID) AS ProductCount
FROM Products
WHERE CategoryID = (SELECT CategoryID FROM Categories WHERE CategoryName = 'Condiments')
GROUP BY SupplierID
HAVING COUNT(ProductID) > 1;

--Exercício 47
SELECT CONCAT('Novo Preço: ', (Price * 1.05)) AS IncreasedPrice, ProductName
FROM Products p
WHERE EXISTS (
    SELECT 1 FROM Suppliers s 
    WHERE s.SupplierID = p.SupplierID 
    AND s.Country IN ('UK', 'Spain', 'Sweden', 'Germany', 'Italy', 'Norway', 'France', 'Denmark', 'Netherlands', 'Finland')
)
LIMIT 15;

--Exercício 48
CREATE TABLE Estatistica_Cidades AS
SELECT City, COUNT(CustomerID) AS CityCustomers,
       (SELECT COUNT(*) FROM Customers) AS TotalAbsoluteCustomers
FROM Customers
GROUP BY City;

--Exercício 49
SELECT CONCAT(YEAR(OrderDate), ' - Total: ') AS YearLabel, COUNT(OrderID) AS Vol
FROM Orders
GROUP BY YEAR(OrderDate)
HAVING COUNT(OrderID) > (SELECT COUNT(OrderID) FROM Orders WHERE YEAR(OrderDate) = 1997)
LIMIT 3;

--Exercício 50
CREATE TABLE Relatorio_Diretoria AS
SELECT CONCAT(e.LastName, ' ', e.FirstName) AS EmployeeName,
       COUNT(DISTINCT od.ProductID) AS UniqueItemsSold
FROM Employees e
JOIN Orders o ON e.EmployeeID = o.EmployeeID
JOIN OrderDetails od ON o.OrderID = od.OrderID
WHERE o.CustomerID IN (SELECT CustomerID FROM Customers WHERE Country = 'USA')
GROUP BY e.EmployeeID, e.LastName, e.FirstName
HAVING COUNT(od.ProductID) > (
    SELECT AVG(ItemCount) 
    FROM (SELECT COUNT(ProductID) AS ItemCount FROM OrderDetails GROUP BY OrderID) AS Sub
)
ORDER BY UniqueItemsSold DESC
LIMIT 3;
