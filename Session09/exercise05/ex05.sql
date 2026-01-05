CREATE VIEW View_High_Value_Customers AS
SELECT c.CustomerId, c.FirstName, c.LastName, c.Email,c.Country, SUM(i.Total) AS Total_Spending
FROM Customer c
JOIN Invoice i ON i.CustomerId = c.CustomerId
GROUP BY i.CustomerId
ORDER BY Total_Spending DESC;

SELECT * FROM View_High_Value_Customers;
DROP VIEW View_High_Value_Customers;

CREATE VIEW View_Popular_Tracks AS
SELECT t.TrackId, t.Name, SUM(i.Quantity) AS Total_quantity
FROM Track t
JOIN InvoiceLine i ON i.TrackId = t.TrackId
GROUP BY i.InvoiceId
ORDER BY Total_quantity DESC;

SELECT * FROM View_Popular_Tracks;
DROP VIEW View_Popular_Tracks;

CREATE INDEX idx_Customer_Country ON Customer (Country);
DROP INDEX idx_Customer_Country ON Customer;
CREATE FULLTEXT INDEX idx_Track_Name_FT ON Track (Name);
DROP INDEX idx_Track_Name_FT ON Track;

EXPLAIN
SELECT * 
FROM Track 
WHERE MATCH(Name)
AGAINST ('Balls to the Wall');

DELIMITER $$
CREATE PROCEDURE GetHighValueCustomersByCountry(IN p_Country NVARCHAR(40))
BEGIN
	SELECT *
    FROM View_High_Value_Customers
    WHERE Country = p_Country;
END $$
DELIMITER ;

CALL GetHighValueCustomersByCountry('USA');
DROP PROCEDURE GetHighValueCustomersByCountry;

