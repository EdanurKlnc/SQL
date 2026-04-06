----------------------------------------------------------------------
-- JOIN OPERATIONS
-- Joins are used to combine data from two or more tables.
-- Types: INNER, LEFT, RIGHT, FULL OUTER, CROSS, SELF, COMPOSITE
----------------------------------------------------------------------

USE OduncKitapDB;

----------------------------------------------------------------------
-- INNER JOIN: Returns only matching rows between tables
----------------------------------------------------------------------
-- Example: Book name and its type
SELECT 
    k.KitapAdi,
    k.SayfaSayisi,
    t.TurAdi
FROM Kitaplar k (NOLOCK)
INNER JOIN Turler t (NOLOCK) ON k.TurId = t.Id;

-- Example: Book name, type, and author full name
SELECT 
    k.KitapAdi,
    t.TurAdi,
    y.YazarAdi + ' ' + y.YazarSoyadi AS Yazar
FROM Kitaplar k (NOLOCK)
INNER JOIN Turler t (NOLOCK) ON k.TurId = t.Id
INNER JOIN Yazarlar y (NOLOCK) ON k.YazarId = y.Id
WHERE k.SayfaSayisi > 300;

----------------------------------------------------------------------
-- LEFT JOIN: Returns all rows from left table, with matching rows from right table
----------------------------------------------------------------------
-- Example: Books and their loan status
SELECT *
FROM Kitaplar k (NOLOCK)
LEFT JOIN OduncIslemler oi (NOLOCK) ON k.Id = oi.KitapId;

-- Insert sample loan records
INSERT INTO OduncIslemler 
    (KayitTarihi, KitapId, OduncAlinmaTarihi, OduncBitisTarihi, PersonelId, TeslimEttigiTarih, TeslimEttiMi, UyeId)
VALUES 
    (GETDATE(), 53, GETDATE(), '2023-04-21 13:50:58.903', 1, NULL, 0, 5),
    (GETDATE(), 2, GETDATE(), '2023-05-21 13:50:58.903', 1, NULL, 0, 2);

----------------------------------------------------------------------
-- Example: Which employee sold and which shipper handled order 10248
----------------------------------------------------------------------
USE NORTHWND;

SELECT 
    o.OrderID AS SiparisNo,
    e.FirstName + ' ' + e.LastName AS SatisYapan,
    s.CompanyName AS KargoFirmasi
FROM Orders o (NOLOCK)
INNER JOIN Employees e ON e.EmployeeID = o.EmployeeID
INNER JOIN Shippers s ON o.ShipVia = s.ShipperID
WHERE o.OrderID = 10248;

----------------------------------------------------------------------
-- Find products with no orders
----------------------------------------------------------------------
-- Solution 1: LEFT JOIN
SELECT p.*
FROM Products p (NOLOCK)
LEFT JOIN [Order Details] od (NOLOCK) ON p.ProductID = od.ProductID
WHERE od.OrderID IS NULL;

-- Solution 2: RIGHT JOIN
SELECT p.*
FROM [Order Details] od (NOLOCK)
RIGHT JOIN Products p (NOLOCK) ON p.ProductID = od.ProductID
WHERE od.OrderID IS NULL;

----------------------------------------------------------------------
-- Find books that were never borrowed
----------------------------------------------------------------------
-- Solution 1: RIGHT JOIN
SELECT k.*
FROM OduncIslemler oi (NOLOCK)
RIGHT JOIN Kitaplar k ON k.Id = oi.KitapId
WHERE oi.Id IS NULL;

-- Solution 2: LEFT JOIN
SELECT k.*
FROM Kitaplar k (NOLOCK)
LEFT JOIN OduncIslemler oi ON k.Id = oi.KitapId
WHERE oi.Id IS NULL;

----------------------------------------------------------------------
-- SELF JOIN: Join the same table with itself using aliases
----------------------------------------------------------------------
SELECT 
    clsn.FirstName + ' ' + clsn.LastName AS Calisan,
    mdr.FirstName + ' ' + mdr.LastName AS UstYonetici
FROM Employees clsn (NOLOCK)
LEFT JOIN Employees mdr (NOLOCK) ON clsn.ReportsTo = mdr.EmployeeID;

----------------------------------------------------------------------
-- FULL OUTER JOIN: Combines LEFT and RIGHT JOIN
-- Returns all matched and unmatched rows from both tables
----------------------------------------------------------------------
SELECT *
FROM Kitaplar k (NOLOCK)
FULL OUTER JOIN Turler t (NOLOCK) ON t.Id = k.TurId;

SELECT *
FROM Kitaplar k (NOLOCK)
FULL OUTER JOIN OduncIslemler oi ON oi.KitapId = k.Id;

----------------------------------------------------------------------
-- COMPOSITE JOIN: Join on multiple columns
-- Example: Employees in the same city as customers
----------------------------------------------------------------------
USE NORTHWND;

SELECT *
FROM Customers c (NOLOCK)
INNER JOIN Employees e (NOLOCK) 
    ON e.Country = c.Country 
   AND e.City = c.City 
   AND e.PostalCode = c.PostalCode;
