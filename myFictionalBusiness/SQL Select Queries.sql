USE myFictionalBusiness2;
GO

/*SELECT * FROM Customers
ORDER BY LastName ASC;*/ 

/*SELECT * FROM Inventory
ORDER BY Description ASC;*/ 

/*SELECT * FROM Orders
ORDER BY OrderDate ASC;*/ 

/*SELECT o.Id AS OrderId,
o.OrderDate,
l.Name AS LocationName, 
c.FirstName AS CustomerName, 
c.LastName AS CustomerLastName 
FROM Orders o
JOIN Locations l ON o.LocationID = l.ID
JOIN Customers c ON o.CustomerID = c.ID
ORDER BY o.OrderDate ASC;*/

/*SELECT DISTINCT i.*
FROM Inventory i
JOIN OrderDetails od ON i.ArtworkID = od.InventoryNumber
JOIN Orders o ON od.OrderID = o.ID
WHERE o.ID = 3;*/

/*SELECT l.Name AS LocationName,
COUNT(o.ID) AS TotalOrders
FROM Orders o
JOIN Locations l ON o.LocationID = l.ID
GROUP BY l.Name;*/

/*SELECT i.Description,
SUM(od.Quantity) AS TotalSold
FROM Inventory i
JOIN OrderDetails od ON i.ArtworkID = od.InventoryNumber
GROUP BY i.Description 
ORDER BY TotalSold DESC;*/