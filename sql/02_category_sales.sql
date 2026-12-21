
-- Vald databas
USE AdventureWorks2025;

-- Analyserar försäljning per huvudkategori under hela den
-- tillgängliga datumperioden (2022-05-30 till 2025-06-29).
-- LEFT JOIN används för att bevara samtliga orderrader,
-- även om en produkt saknar koppling till en huvudkategori.
-- COALESCE används för att hantera eventuella NULL-värden i huvudkategori-kolumnen och ersätta dem med texten 'Saknar kategori'.
-- För att beräkna totalförsäljningen används SUM-funktionen på kolumnen LineTotal från SalesOrderDetail-tabellen.
-- Försäljningsbeloppet exkluderar skatt och frakt.
-- Samtliga orderstatusar inkluderas i analysen.
-- Resultatet grupperas efter huvudkategori och sorteras i fallande ordning baserat på totalförsäljningen.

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
GROUP BY COALESCE(pc.Name, 'Saknar kategori')
ORDER BY TotalForsaljning DESC;