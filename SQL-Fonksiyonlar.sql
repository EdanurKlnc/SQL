----------------------------------------------------------------------
-- MATHEMATICAL FUNCTIONS
----------------------------------------------------------------------
-- Basic constants and calculations
SELECT PI() AS PiValue;
SELECT POWER(2,3) AS PowerResult; -- 2^3
SELECT SQRT(81) AS SquareRoot;
SELECT CEILING(9.0000001) AS CeilingValue; -- rounds up
SELECT ROUND(9.20125,2) AS RoundedValue; -- round to 2 decimals

----------------------------------------------------------------------
-- DATETIME FUNCTIONS
----------------------------------------------------------------------
-- Current date and components
SELECT GETDATE() AS CurrentDate;
SELECT YEAR(GETDATE()) AS CurrentYear;
SELECT MONTH(GETDATE()) AS CurrentMonth;
SELECT DAY(GETDATE()) AS CurrentDay;

-- Date arithmetic
SELECT DATEADD(DAY, 3, GETDATE()) AS ThreeDaysLater;
SELECT DATEADD(YEAR, -3, GETDATE()) AS ThreeYearsAgo;
SELECT DATEADD(DAY, 3, '20230322') AS CustomDatePlus3Days;

-- Example: Estimated shipping date 3 days after order
USE NORTHWND;
SELECT 
    o.OrderID,
    o.OrderDate,
    DATEADD(DAY, 3, o.OrderDate) AS EstimatedShipDate
FROM Orders o (NOLOCK);

-- Difference between two dates
SELECT DATEDIFF(DAY,'20220322','20230322') AS DaysDifference;
SELECT DATEDIFF(MONTH,'20220322','20230322') AS MonthsDifference;
SELECT DATEDIFF(YEAR,'20220322','20230322') AS YearsDifference;

-- Example: Orders taking more than 20 days to ship via ShipVia=3
SELECT 
    o.OrderID,
    o.OrderDate,
    o.ShippedDate,
    DATEDIFF(DAY,o.OrderDate,o.ShippedDate) AS DaysToShip
FROM Orders o (NOLOCK)
WHERE o.ShipVia = 3 
  AND DATEDIFF(DAY,o.OrderDate,o.ShippedDate) > 20;

-- With customer info
SELECT 
    o.OrderID,
    o.OrderDate,
    o.ShippedDate,
    c.CompanyName,
    c.ContactName,
    c.Phone,
    DATEDIFF(DAY,o.OrderDate,o.ShippedDate) AS DaysToShip
FROM Orders o (NOLOCK)
JOIN Customers c ON c.CustomerID = o.CustomerID
WHERE o.ShipVia = 3
  AND DATEDIFF(DAY,o.OrderDate,o.ShippedDate) > 20;

----------------------------------------------------------------------
-- STRING FUNCTIONS
----------------------------------------------------------------------
-- ASCII and character conversions
SELECT ASCII('a') AS ASCIIValue;
SELECT CHAR(97) AS CharacterFromASCII;

-- Search and extract
SELECT CHARINDEX('a','ali ata bak') AS FirstIndexOfA;
SELECT LEFT('betül',3) AS Left3Chars;
SELECT RIGHT('betül',3) AS Right3Chars;

-- Trim whitespace
SELECT TRIM('    edanur   ') AS Trimmed;
SELECT LTRIM('    edanur   ') AS LeftTrimmed;
SELECT RTRIM('    edanur   ') AS RightTrimmed;

-- Substring and replace
SELECT SUBSTRING('edanur kılınç',1,4) AS SubStr1; -- edan
SELECT SUBSTRING('edanur kılınç',3,7) AS SubStr2; -- anur kıl
SELECT REPLACE('edanur kılınç','e','a') AS ReplacedChars;
SELECT REPLACE('edanur kılınç','nur','eda') AS ReplacedWords;

-- String length and concatenation
SELECT LEN('e d a n u r') AS StringLength; -- counts spaces
SELECT CONCAT('eda',' ','nur') AS ConcatenatedString;

-- Convert to string
SELECT STR(GETDATE()) AS DateAsString;
SELECT STR(12) AS NumberAsString;
SELECT TRIM(STR(GETDATE())) AS TrimmedDateString;

-- Example: Format date as DD/MM/YYYY from Orders
SELECT 
    CONCAT(
        TRIM(STR(DAY(o.OrderDate))),'/',
        TRIM(STR(MONTH(o.OrderDate))),'/',
        TRIM(STR(YEAR(o.OrderDate)))
    ) AS FormattedOrderDate
FROM Orders o;

----------------------------------------------------------------------
-- AGGREGATE FUNCTIONS
----------------------------------------------------------------------
USE NORTHWND;

-- Count, sum, min, max, avg
SELECT COUNT(*) AS TotalCustomers FROM Customers c (NOLOCK);
SELECT COUNT(Region) AS RegionCount FROM Customers c (NOLOCK);
SELECT MAX(UnitPrice) AS MaxPrice FROM Products;
SELECT SUM(UnitPrice) AS TotalPrice FROM Products;
SELECT AVG(UnitPrice) AS AvgPrice FROM Products;

-- Handling NULL values
CREATE TABLE DenemeNull(
    id INT IDENTITY(1,1) PRIMARY KEY,
    Deger INT NULL
);

INSERT INTO DenemeNull (Deger) VALUES (100),(NULL),(150),(200),(NULL),(50);
SELECT AVG(Deger) AS AvgIgnoringNulls FROM DenemeNull;
SELECT AVG(ISNULL(Deger,0)) AS AvgWithZeroForNulls FROM DenemeNull;

----------------------------------------------------------------------
-- ROW_NUMBER()
----------------------------------------------------------------------
-- Add row number over ordered data
SELECT 
    ROW_NUMBER() OVER (ORDER BY p.ProductName) AS RowNum,
    p.ProductName, 
    p.CategoryID,
    p.UnitPrice
FROM Products p (NOLOCK);

USE OduncKitapDB;
SELECT 
    ROW_NUMBER() OVER (ORDER BY k.SayfaSayisi DESC) AS RowNum,
    k.KitapAdi,
    t.TurAdi,
    y.YazarAdi,
    k.*
FROM Kitaplar k (NOLOCK)
JOIN Turler t ON t.Id = k.TurId
JOIN Yazarlar y ON y.Id = k.YazarId;
