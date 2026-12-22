-- Val av databas
USE AdventureWorks2025;

-- Analyserar försäljningsbelopp per månad och år
-- under hela den tillgängliga datumperioden (2022-05-30 till 2025-06-29).
-- Tabellerna kopplas samman med INNER JOIN via SalesOrderID.
-- Eftersom SalesOrderID är NOT NULL och en främmande nyckel
-- säkerställs att varje orderrad har en motsvarande order i Sales.SalesOrderHeader.
-- Därför kan INNER JOIN användas utan att orderrader går förlorade i analysen.
-- YEAR() och MONTH() används för att extrahera år och månad,
-- för att kunna gruppera försäljningen per månad och år.
-- Försäljningsbeloppet exkluderar skatt och frakt, 
-- och beräknas med SUM-funktionen på kolumnen LineTotal.
-- Resultatet grupperas och sorteras i stigande ordning efter år och månad.
SELECT
    YEAR(soh.OrderDate) AS Ar,
    MONTH(soh.OrderDate) AS Manad,
    SUM(sod.LineTotal) AS TotalForsaljning
FROM Sales.SalesOrderDetail AS sod
INNER JOIN Sales.SalesOrderHeader AS soh
    ON sod.SalesOrderID = soh.SalesOrderID
GROUP BY YEAR(soh.OrderDate), MONTH(soh.OrderDate)
ORDER BY Ar ASC, Manad ASC;