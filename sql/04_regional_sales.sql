-- Val av databas
USE AdventureWorks2025;

-- Analyserar försäljning per region och antal unika kunder
-- under hela den tillgängliga datumperioden (2022-05-30 till 2025-06-29).
-- INNER JOIN används för att koppla samman SalesOrderDetail
-- och SalesOrderHeader. Eftersom SalesOrderID i SalesOrderDetail
-- är NOT NULL och en främmande nyckel säkerställs att varje
-- orderrad har en motsvarande order.
-- LEFT JOIN används för att inte riskera att utesluta
-- orderrader som saknar koppling till en region.
-- COALESCE används för att hantera eventuella NULL-värden i region-kolumnen,
-- dessa ersätts i sådana fall med 'Saknar region'.
-- GROUP BY grupperar resultatet efter region, 
-- SUM beräknar totalförsäljningen på kolumnen LineTotal, skatt och frakt exkluderas.
-- Samtliga orderstatusar inkluderas i analysen.
-- COUNT(DISTINCT) räknar antalet unika kunder per region.
-- Resultatet sorteras i fallande ordning baserat på totalförsäljningen.

SELECT
    COALESCE(st.Name, 'Saknar region') AS Region,
    SUM(sod.LineTotal) AS TotalForsaljning,
    COUNT(DISTINCT soh.CustomerID) AS AntalUnikaKunder
FROM Sales.SalesOrderDetail AS sod
INNER JOIN Sales.SalesOrderHeader AS soh
    ON sod.SalesOrderID = soh.SalesOrderID
LEFT JOIN Sales.SalesTerritory AS st
    ON soh.TerritoryID = st.TerritoryID
GROUP BY COALESCE(st.Name, 'Saknar region')
ORDER BY TotalForsaljning DESC;