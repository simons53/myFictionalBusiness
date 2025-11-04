USE myFictionalBusiness2;
GO

/*CREATE TABLE IncomeSummary (
	ID int NOT NULL PRIMARY KEY IDENTITY,
	Date datetime,
	Description varchar(200),
	Revenue money DEFAULT 0,
	Fees money DEFAULT 0,
	LocationID int NOT NULL

);
GO*/

/*ALTER TABLE IncomeSummary
ADD CONSTRAINT FK_IncomeLocation 
FOREIGN KEY(LocationID)
REFERENCES Locations(ID);*/

/*INSERT INTO IncomeSummary (Date, Description, Revenue, Fees, LocationID)
VALUES ('2025-04-01', 'Quarter 1 Sales/Fees', 260, 91, 1);

INSERT INTO IncomeSummary (Date, Description, Revenue, Fees, LocationID)
VALUES ('2025-08-01', 'Quarter 2 Sales/Fees', 460, 161, 1);

INSERT INTO IncomeSummary (Date, Description, Revenue, Fees, LocationID)
VALUES ('2025-01-01', 'Listing Fees', 0, 20, 3);

INSERT INTO IncomeSummary (Date, Description, Revenue, Fees, LocationID)
VALUES ('2025-01-31', 'Etsy Income/Selling,Payment,Ads Fees', 600, 147.25, 3);

INSERT INTO IncomeSummary (Date, Description, Revenue, Fees, LocationID)
VALUES ('2025-06-01', 'July 4 show fee', 0, 125, 5);

INSERT INTO IncomeSummary (Date, Description, Revenue, Fees, LocationID)
VALUES ('2025-07-10', 'Quarter 3 Sales/Fees', 1000, 500, 6);

INSERT INTO IncomeSummary (Date, Description, Revenue, Fees, LocationID)
VALUES ('2025-07-08', 'July 4th sales', 850, 0, 5);*/


/*CREATE PROC spIncomeReport
WITH ENCRYPTION
AS

SELECT L.Name AS LocationName,
       SUM(ISNULL(I.Revenue,0)) AS TotalRevenue,
       SUM(ISNULL(I.Fees,0)) AS TotalFees
FROM IncomeSummary I
JOIN Locations L ON I.LocationID = L.ID
WHERE I.Date > '2025-01-01'
GROUP BY L.Name;
GO

EXEC spIncomeReport;*/

/*CREATE TRIGGER trgAfterInsertUpdateDelete
ON IncomeSummary
AFTER INSERT, UPDATE, DELETE
AS 
BEGIN

EXEC spIncomeReport;
END;
GO*/

/*INSERT INTO IncomeSummary(Date, Description, Revenue, Fees, LocationID)
VALUES ('2025-09-01', 'Website Fee', 0, 112, 2);

INSERT INTO IncomeSummary(Date, Description, Revenue, Fees, LocationID)
VALUES ('2025-10-01', 'Etsy Income/Selling,Payment,Ads Fees', 1200, 294.25, 3);

INSERT INTO IncomeSummary(Date, Description, Revenue, Fees, LocationID)
VALUES ('2025-10-29', 'Website Revenue', 1600, 0, 2);*/


 /* CREATE FUNCTION fnCustomerID (@CustomerID int)

  RETURNS TABLE

  AS

  RETURN

  ( 

SELECT FirstName, LastName, Zipcodes.City, Zipcodes.State, Zipcodes.Zipcode, CellPh
FROM Customers JOIN ZipCodes ON Customers.Zipcode = Zipcodes.Zipcode
WHERE ID = @CustomerID
);
GO*/

SELECT * FROM fnCustomerID(1);


SELECT * FROM fnCustomerID(2);





