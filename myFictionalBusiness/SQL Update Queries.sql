USE myFictionalBusiness2
GO

/*ALTER TABLE Customers
DROP CONSTRAINT UQ__Customer__E546D6BE0652C01D;*/

BEGIN TRY
BEGIN TRANSACTION
	INSERT INTO Customers (ID, FirstName, LastName, Address, Zipcode, Email, CellPh)
	/*VALUES (20, 'Cindy', 'Louwho', '123 Main St', '98116', 'louwho@xmas.com', '231-456-7890'),
	(21, 'Frant', 'Furter', '456 Oak Ave', '98116', 'hotdog@stadium.net', '987-654-3210'),
	(22, 'Cookie', 'Crumb', '789 Pine Rd', '85001', 'cookies@crumble.com', '555-123-4567');
	COMMIT TRANSACTION
	END TRY
	BEGIN CATCH
	ROLLBACK TRANSACTION
	PRINT 'FAILURE: Cuustomers were not added.'; PRINT 'Error ' + CONVERT(varchar, ERROR_NUMBER(), 1) + ': ' + ERROR_MESSAGE();
	END CATCH;
	GO*/

	VALUES (30, 'Selena', 'Gomez', '123 Main St', '98116', 'sgmoez@music.net', '231-456-7890'),
	(31, 'Bruno', 'Mars', '456 Oak Ave', '98116', 'reciever@retiredsports.com', '987-654-3210'),
	(32, 'Ariana', 'Grande', '789 Pine Rd', '12345', 'happy@letseat.com', '555-123-4567');

	COMMIT TRANSACTION
	END TRY
	BEGIN CATCH
	ROLLBACK TRANSACTION
	PRINT 'FAILURE: Cuustomers were not added.'; PRINT 'Error ' + CONVERT(varchar, ERROR_NUMBER(), 1) + ': ' + ERROR_MESSAGE();
	END CATCH;
	GO
	SELECT * FROM Customers