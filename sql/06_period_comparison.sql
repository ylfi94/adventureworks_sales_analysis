USE AdventureWorks2025;
-- Datumvärdena i denna fil används för testkörning i SQL Server.
-- I notebooken används motsvarande SQL-frågor med parametriserade datum.


-- Summerar försäljningen per huvudkategori för ett angivet tidsintervall.
-- Används som underlag för jämförelse mellan två perioder i Python.
SELECT 
    COALESCE(pc.Name, 'Saknar kategori') AS Huvudkategori,
    SUM(sod.LineTotal) AS TotalForsaljning
FROM Sales.SalesOrderDetail AS sod
LEFT JOIN Production.Product AS p
    ON sod.ProductID = p.ProductID
LEFT JOIN Production.ProductSubcategory AS psc
    ON p.ProductSubcategoryID = psc.ProductSubcategoryID
LEFT JOIN Production.ProductCategory AS pc
    ON psc.ProductCategoryID = pc.ProductCategoryID
INNER JOIN Sales.SalesOrderHeader AS soh
    ON sod.SalesOrderID = soh.SalesOrderID
WHERE soh.OrderDate >= '2023-01-01'
    AND soh.OrderDate < '2024-01-01'
GROUP BY COALESCE(pc.Name, 'Saknar kategori')
ORDER BY TotalForsaljning DESC;

-- Beräknar en separat referenssumma för ett angivet datumintervall.
-- COALESCE säkerställer att noll returneras när försäljningsdata saknas.
SELECT
    COALESCE(SUM(sod.LineTotal), 0) AS Referenssumma
FROM Sales.SalesOrderDetail AS sod
INNER JOIN Sales.SalesOrderHeader AS soh
    ON sod.SalesOrderID = soh.SalesOrderID
WHERE soh.OrderDate >= '2023-01-01'
    AND soh.OrderDate < '2024-01-01';