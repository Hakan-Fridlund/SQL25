/*
Start till övningsuppgift vecka 1 om databasdesign och SQL.
Kör hela filen i din befintliga SQL Server-anslutning.
Den skapar bara övningsdatabasen om den saknas.
Inga tabeller eller befintliga data tas bort.
*/
USE master;
GO

IF DB_ID(N'DataAcademy_Vecka1') IS NULL
    EXEC(N'CREATE DATABASE DataAcademy_Vecka1;');
GO

USE DataAcademy_Vecka1;
GO

SELECT DB_NAME() AS AktuellDatabas;
