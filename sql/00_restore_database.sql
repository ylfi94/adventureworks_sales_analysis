-- SQL-skriptet är anpassat för SQL Server i Docker-container.
-- Syfte: Återställa databasen AdventureWorks2025 från en backupfil.

-- Hämtar information om backupens filer, inklusive deras logiska
-- filnamn som behövs i RESTORE DATABASE-kommandot.
RESTORE FILELISTONLY
FROM DISK = '/var/opt/mssql/data/AdventureWorks2025.bak';


-- Återställer databasen AdventureWorks2025 från backupfilen.
-- WITH MOVE anger nya sökvägar för datafilen och loggfilen
-- för att anpassa dem till Docker-miljön och undvika filkonflikter.
RESTORE DATABASE AdventureWorks2025
FROM DISK = '/var/opt/mssql/data/AdventureWorks2025.bak'
WITH
    MOVE 'AdventureWorks'
        TO '/var/opt/mssql/data/AdventureWorks2025.mdf',
    MOVE 'AdventureWorks_log'
        TO '/var/opt/mssql/data/AdventureWorks2025_log.ldf';