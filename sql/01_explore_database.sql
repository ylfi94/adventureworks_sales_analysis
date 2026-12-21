-- ====================================
-- 1. Val av databas
-- ====================================

USE AdventureWorks2025;

-- ====================================
-- 2. Undersökning av relevanta tabeller
-- ====================================

-- Undersöker ett urval av rader från respektive tabell
-- för att identifiera relevanta kolumner inför analyserna.


SELECT TOP 10 *
FROM Sales.SalesOrderHeader;

SELECT TOP 10 *
FROM Sales.SalesOrderDetail;

SELECT TOP 10 *
FROM Sales.SalesTerritory;

SELECT TOP 10 *
FROM Production.Product;

SELECT TOP 10 *
FROM Production.ProductSubcategory;

SELECT TOP 10 *
FROM Production.ProductCategory;

-- ====================================
-- 3. Undersökning av nycklar och relationer
-- ====================================

-- Hänvisar information om tabellerna och deras kolumner, inklusive primära nycklar, främmande nycklar och datatyper.

EXEC sp_help 'Sales.SalesOrderDetail';

EXEC sp_help 'Sales.SpecialOfferProduct';

EXEC sp_help 'Sales.SalesOrderHeader';

EXEC sp_help 'Sales.SalesTerritory';

EXEC sp_help 'Production.Product';

EXEC sp_help 'Production.ProductSubcategory';

EXEC sp_help 'Production.ProductCategory';

-- ====================================
-- 4. Fastställande av datumperiod
-- ====================================

-- Aktuell datumperiod för försäljningsdata kan fastställas med följande query:

SELECT
    MIN(OrderDate) AS TidigasteOrderDatum,
    MAX(OrderDate) AS SenasteOrderDatum
FROM Sales.SalesOrderHeader;