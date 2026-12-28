-- Val av databas
USE AdventureWorks2025;

-- Hämtar en oberoende referenssumma för totalförsäljningen
-- utan JOIN för att kontrollera totalsummorna från analyserna.
SELECT 
    SUM(LineTotal) AS Referenssumma
FROM Sales.SalesOrderDetail;

-- Separat kontroll av antal orderrader och unika kunder
-- i Central för jämförelse med regionanalysen.
SELECT
    COUNT(sod.SalesOrderDetailID) AS AntalOrderrader,
    COUNT(DISTINCT soh.CustomerID) AS AntalUnikaKunder
FROM Sales.SalesOrderDetail AS sod 
INNER JOIN Sales.SalesOrderHeader AS soh
    ON sod.SalesOrderID = soh.SalesOrderID
INNER JOIN Sales.SalesTerritory AS st
    ON soh.TerritoryID = st.TerritoryID
WHERE st.Name = 'Central';

-- Undersöker befintliga index i SalesOrderDetail
-- som kan vara relevanta för månadsanalysens JOIN.
EXEC sp_helpindex 'Sales.SalesOrderDetail';