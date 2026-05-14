/*----1294926---Ahm Zafir Hasan---
==========================================================================
  BD PowerPlant Reporting Database - DDL Script
  Database: BDPowerPlantReportingDB
  Total DDL Queries: 56
==========================================================================

  INDEX
  -----
  DDL-01. Create Database .................................... Line 73
  DDL-02. Create Tables ...................................... Line 97
  DDL-03. Create Non-clustered Index ......................... Line 110
  DDL-04. Create Clustered Index ............................. Line 120
  DDL-05. Modify a Table ..................................... Line 141
  DDL-06. Delete a TABLE ..................................... Line 186
  DDL-07. TRUNCATE TABLE ..................................... Line 190
  DDL-08. CREATE VIEW ........................................ Line 195
  DDL-09. VIEW with ENCRYPTION ............................... Line 218
  DDL-10. VIEW with SCHEMABINDING ............................ Line 242
  DDL-11. VIEW with ENCRYPTION and SCHEMABINDING ............. Line 266
  DDL-12. ALTER VIEW ......................................... Line 290
  DDL-13. CREATE an Updatable View ........................... Line 314
  DDL-14. ALTER Updatable View ............................... Line 323
  DDL-15. Create View With Check Option ...................... Line 332
  DDL-16. DROP VIEW .......................................... Line 342
  DDL-17. CREATE SEQUENCE .................................... Line 346
  DDL-18. CREATE a TABLE by using SEQUENCE ................... Line 360
  DDL-19. ALTER SEQUENCE ..................................... Line 367
  DDL-20. DROP SEQUENCE ...................................... Line 374
  DDL-21. SELECT PROCEDURE ................................... Line 379
  DDL-22. ALTER Procedure .................................... Line 406
  DDL-23. Create PROCEDURE WITH ENCRYPTION ................... Line 421
  DDL-24. Create PROCEDURE WITH RECOMPILE .................... Line 440
  DDL-25. Create PROCEDURE WITH ENCRYPTION and RECOMPILE ..... Line 459
  DDL-26. Create PROCEDURE with Required Parameter ........... Line 478
  DDL-27. Create PROCEDURE with Optional Parameter ........... Line 491
  DDL-28. INSERT PROCEDURE ................................... Line 506
  DDL-29. Create a procedure using THROW ..................... Line 523
  DDL-30. Creates a User-Defined Table Type .................. Line 544
  DDL-31. Create Procedure that accepts a table as a parameter Line 554
  DDL-32. Multiple Action Procedure w/o Transaction .......... Line 563
  DDL-33. Procedure with error handling ...................... Line 611
  DDL-34. Procedure with Transaction ......................... Line 662
  DDL-35. Multiple Action Procedure w/ Transaction & Error ... Line 716
  DDL-36. DROP PROCEDURE ..................................... Line 791
  DDL-37. Create Scalar-valued Function ...................... Line 796
  DDL-38. Create Simple/Inline Table-valued Function ......... Line 815
  DDL-39. Create Multi-statement Table-valued Function ....... Line 828
  DDL-40. Create Function With Encryption/Schemabinding ...... Line 847
  DDL-41. Alter Function ..................................... Line 869
  DDL-42. DROP Function ...................................... Line 889
  DDL-43. Instead Of Trigger ................................. Line 894
  DDL-44. INSTEAD OF Trigger for a View ...................... Line 934
  DDL-45. ALTER Trigger ...................................... Line 958
  DDL-46. AFTER TRIGGER (shows result) ....................... Line 1006
  DDL-47. AFTER TRIGGER (archives deleted data) .............. Line 1015
  DDL-48. FOR TRIGGER ........................................ Line 1026
  DDL-49. DROP TRIGGER ....................................... Line 1036
  DDL-50. CREATE LOGIN ....................................... Line 1041
  DDL-51. ALTER LOGIN ........................................ Line 1046
  DDL-52. DROP LOGIN ......................................... Line 1051
  DDL-53. GRANT .............................................. Line 1055
  DDL-54. REVOKE ............................................. Line 1061
  DDL-55. WITH GRANT OPTION .................................. Line 1065
  DDL-56. GRANT OPTION FOR ................................... Line 1069

==========================================================================
*/

USE master
GO

-- DDL-01. Create Database
IF DB_ID('BDPowerPlantReportingDB') IS NOT NULL
DROP DATABASE BDPowerPlantReportingDB
GO
CREATE DATABASE BDPowerPlantReportingDB
ON(
    Name = PowerPlantDB_Data_1,
    Filename = 'C:\Program Files\Microsoft SQL Server\MSSQL16.SQLEXPRESS\MSSQL\DATA\PowerPlantDB_Data.mdf',
    Size = 25MB,
    Maxsize = 100MB,
    Filegrowth = 5%
)
LOG ON(
    Name = PowerPlantDB_Log_1,
    Filename = 'C:\Program Files\Microsoft SQL Server\MSSQL16.SQLEXPRESS\MSSQL\DATA\PowerPlantDB_Log.ldf',
    Size = 5MB,
    Maxsize = 50MB,
    Filegrowth = 1%
)
GO


USE BDPowerPlantReportingDB
GO
-- DDL-02. Create Tables
--- Lookup Tables ---
CREATE TABLE FuelType (
    FuelID int PRIMARY KEY,
    FuelName varchar(50) NOT NULL
);

CREATE TABLE PlantStatus (
    StatusID int PRIMARY KEY,
    StatusName varchar(50) NOT NULL
);


-- DDL-03. Create Non-clustered Index
CREATE NONCLUSTERED INDEX ix_FuelType_FuelName ON FuelType(FuelName)


CREATE TABLE ZoneRegion (
    ZoneID int PRIMARY KEY NONCLUSTERED,
    ZoneName varchar(50) NOT NULL
);


-- DDL-04. Create Clustered Index
CREATE CLUSTERED INDEX ix_ZoneRegion_ZoneName ON ZoneRegion(ZoneName)


CREATE TABLE OwnershipType (
    OwnershipID int PRIMARY KEY,
    OwnershipName varchar(50) NOT NULL
);

--- Core Tables ---
CREATE TABLE PowerPlant (
    PlantID int PRIMARY KEY Identity(1, 1),
    PlantName varchar(100) NOT NULL,
    OwnershipID int REFERENCES OwnershipType(OwnershipID) NOT NULL,
    ZoneID int REFERENCES ZoneRegion(ZoneID) NOT NULL,
    InstalledCapacityMW decimal(10,2),
    DeratedCapacityMW decimal(10,2),
    VoltageLevelKV int
);


-- DDL-05. Modify a Table
ALTER TABLE PowerPlant
ADD CommissionYear int;


CREATE TABLE TimePeriod (
    FiscalYear varchar(15) NOT NULL,
    FiscalMonthNumber int NOT NULL,
    MonthName varchar(20) NOT NULL,
    PRIMARY KEY (FiscalYear, FiscalMonthNumber)
);

--- Relationship / Transactional Tables ---
CREATE TABLE PlantFuel (
    PlantID int REFERENCES PowerPlant(PlantID),
    FuelID int REFERENCES FuelType(FuelID) NOT NULL,
    PRIMARY KEY (PlantID, FuelID)
);

CREATE TABLE PlantOperation (
    OperationID int PRIMARY KEY Identity(1001, 1),
    PlantID int REFERENCES PowerPlant(PlantID),
    FuelID int REFERENCES FuelType(FuelID),
    FiscalYear varchar(15) NOT NULL,
    FiscalMonthNumber int NOT NULL,
    GrossEnergyMkWh decimal(18,2) NOT NULL,
    StationUseMkWh decimal(18,2) NOT NULL,
    FuelConsumption decimal(18,2) NOT NULL,
    StatusID int REFERENCES PlantStatus(StatusID) DEFAULT 1,
    FOREIGN KEY (FiscalYear, FiscalMonthNumber) REFERENCES TimePeriod(FiscalYear, FiscalMonthNumber)
);

CREATE TABLE PlantOperationArchive (
    OperationID int PRIMARY KEY Identity(1001, 1),
    PlantID int REFERENCES PowerPlant(PlantID),
    FuelID int REFERENCES FuelType(FuelID),
    FiscalYear varchar(15) NOT NULL,
    FiscalMonthNumber int NOT NULL,
    GrossEnergyMkWh decimal(18,2) NOT NULL,
    StationUseMkWh decimal(18,2) NOT NULL,
    FuelConsumption decimal(18,2) NOT NULL,
    StatusID int REFERENCES PlantStatus(StatusID)
);


-- DDL-06. Delete a TABLE
-- DROP TABLE PlantFuel;


-- DDL-07. TRUNCATE TABLE
TRUNCATE TABLE PlantOperation;
GO


-- DDL-08. CREATE VIEW
CREATE VIEW vu_PlantOperationDashboard
AS
    SELECT  po.OperationID, p.PlantName, z.ZoneName, ot.OwnershipName AS OwnershipType,
            f.FuelName, t.MonthName, ps.StatusName AS PlantStatus, po.FiscalYear,
            po.GrossEnergyMkWh, po.StationUseMkWh,
            (po.GrossEnergyMkWh - po.StationUseMkWh) AS NetGenerationMkWh
    FROM PlantOperation po
    JOIN PowerPlant p
        ON po.PlantID = p.PlantID
    JOIN OwnershipType ot
        ON ot.OwnershipID = p.OwnershipID
    JOIN ZoneRegion z
        ON z.ZoneID = p.ZoneID
    JOIN FuelType f
        ON f.FuelID = po.FuelID
    JOIN TimePeriod t
        ON t.FiscalYear = po.FiscalYear AND t.FiscalMonthNumber = po.FiscalMonthNumber
    JOIN PlantStatus ps
        ON ps.StatusID = po.StatusID;
GO


-- DDL-09. VIEW with ENCRYPTION
CREATE VIEW vu_PlantOperationDashboardEncrypt
WITH ENCRYPTION
AS
    SELECT  po.OperationID, p.PlantName, z.ZoneName, ot.OwnershipName AS OwnershipType,
            f.FuelName, t.MonthName, ps.StatusName AS PlantStatus, po.FiscalYear,
            po.GrossEnergyMkWh, po.StationUseMkWh,
            (po.GrossEnergyMkWh - po.StationUseMkWh) AS NetGenerationMkWh
    FROM PlantOperation po
    JOIN PowerPlant p
        ON po.PlantID = p.PlantID
    JOIN OwnershipType ot
        ON ot.OwnershipID = p.OwnershipID
    JOIN ZoneRegion z
        ON z.ZoneID = p.ZoneID
    JOIN FuelType f
        ON f.FuelID = po.FuelID
    JOIN TimePeriod t
        ON t.FiscalYear = po.FiscalYear AND t.FiscalMonthNumber = po.FiscalMonthNumber
    JOIN PlantStatus ps
        ON ps.StatusID = po.StatusID;
GO


-- DDL-10. VIEW with SCHEMABINDING
CREATE VIEW vu_PlantOperationSchemabind
WITH SCHEMABINDING
AS
    SELECT  po.OperationID, p.PlantName, z.ZoneName, ot.OwnershipName AS OwnershipType,
            f.FuelName, t.MonthName, ps.StatusName AS PlantStatus, po.FiscalYear,
            po.GrossEnergyMkWh, po.StationUseMkWh,
            (po.GrossEnergyMkWh - po.StationUseMkWh) AS NetGenerationMkWh
    FROM dbo.PlantOperation po
    JOIN dbo.PowerPlant p
        ON po.PlantID = p.PlantID
    JOIN dbo.OwnershipType ot
        ON ot.OwnershipID = p.OwnershipID
    JOIN dbo.ZoneRegion z
        ON z.ZoneID = p.ZoneID
    JOIN dbo.FuelType f
        ON f.FuelID = po.FuelID
    JOIN dbo.TimePeriod t
        ON t.FiscalYear = po.FiscalYear AND t.FiscalMonthNumber = po.FiscalMonthNumber
    JOIN dbo.PlantStatus ps
        ON ps.StatusID = po.StatusID;
GO


-- DDL-11. VIEW with ENCRYPTION and SCHEMABINDING
CREATE VIEW vu_PlantOperationEncryptAndSchemabind
WITH ENCRYPTION, SCHEMABINDING
AS
    SELECT  po.OperationID, p.PlantName, z.ZoneName, ot.OwnershipName AS OwnershipType,
            f.FuelName, t.MonthName, ps.StatusName AS PlantStatus, po.FiscalYear,
            po.GrossEnergyMkWh, po.StationUseMkWh,
            (po.GrossEnergyMkWh - po.StationUseMkWh) AS NetGenerationMkWh
    FROM dbo.PlantOperation po
    JOIN dbo.PowerPlant p
        ON po.PlantID = p.PlantID
    JOIN dbo.OwnershipType ot
        ON ot.OwnershipID = p.OwnershipID
    JOIN dbo.ZoneRegion z
        ON z.ZoneID = p.ZoneID
    JOIN dbo.FuelType f
        ON f.FuelID = po.FuelID
    JOIN dbo.TimePeriod t
        ON t.FiscalYear = po.FiscalYear AND t.FiscalMonthNumber = po.FiscalMonthNumber
    JOIN dbo.PlantStatus ps
        ON ps.StatusID = po.StatusID;
GO


-- DDL-12. ALTER VIEW
ALTER VIEW vu_PlantOperationEncryptAndSchemabind
WITH ENCRYPTION, SCHEMABINDING
AS
    SELECT  po.OperationID, p.PlantName, z.ZoneName, ot.OwnershipName AS OwnershipType,
            f.FuelName, t.MonthName, ps.StatusName AS PlantStatus, po.FiscalYear,
            po.GrossEnergyMkWh, po.StationUseMkWh, po.FuelConsumption,
            (po.GrossEnergyMkWh - po.StationUseMkWh) AS NetGenerationMkWh
    FROM dbo.PlantOperation po
    JOIN dbo.PowerPlant p
        ON po.PlantID = p.PlantID
    JOIN dbo.OwnershipType ot
        ON ot.OwnershipID = p.OwnershipID
    JOIN dbo.ZoneRegion z
        ON z.ZoneID = p.ZoneID
    JOIN dbo.FuelType f
        ON f.FuelID = po.FuelID
    JOIN dbo.TimePeriod t
        ON t.FiscalYear = po.FiscalYear AND t.FiscalMonthNumber = po.FiscalMonthNumber
    JOIN dbo.PlantStatus ps
        ON ps.StatusID = po.StatusID;
GO


-- DDL-13. CREATE an Updatable View
CREATE VIEW vu_Dhaka_Plants
AS
SELECT PlantID, PlantName, ZoneID, InstalledCapacityMW
FROM PowerPlant
WHERE ZoneID = (SELECT ZoneID FROM ZoneRegion WHERE ZoneName = 'Dhaka');
GO


-- DDL-14. ALTER Updatable View
ALTER VIEW vu_Dhaka_Plants
AS
SELECT PlantID, PlantName, ZoneID, OwnershipID, InstalledCapacityMW, DeratedCapacityMW
FROM PowerPlant
WHERE ZoneID = (SELECT ZoneID FROM ZoneRegion WHERE ZoneName = 'Dhaka');
GO


-- DDL-15. Create View With Check Option
CREATE VIEW vu_Dhaka_Plants_With_Check
AS
SELECT PlantID, PlantName, ZoneID, OwnershipID, InstalledCapacityMW, DeratedCapacityMW
FROM PowerPlant
WHERE ZoneID = (SELECT ZoneID FROM ZoneRegion WHERE ZoneName = 'Dhaka')
WITH CHECK OPTION;
GO


-- DDL-16. DROP VIEW
DROP VIEW vu_PlantOperationEncryptAndSchemabind;


-- DDL-17. CREATE SEQUENCE
CREATE SEQUENCE InvoiceSequence
    START WITH 1
    INCREMENT BY 10;

CREATE SEQUENCE FacilitySequence
    AS int
    START WITH 10
    INCREMENT BY 10
    MINVALUE 10
    MAXVALUE 10000
    CYCLE CACHE 10;


-- DDL-18. CREATE a TABLE by using SEQUENCE
CREATE TABLE InvoiceLog(
    InvoiceNumber int,
    InvoiceDescription varchar(50)
);


-- DDL-19. ALTER SEQUENCE
ALTER SEQUENCE FacilitySequence
INCREMENT BY 15
CACHE 5
CYCLE;


-- DDL-20. DROP SEQUENCE
DROP SEQUENCE InvoiceSequence, FacilitySequence;
GO


-- DDL-21. SELECT PROCEDURE
CREATE PROC spPlantGenerationReport
AS

BEGIN
    SELECT DISTINCT p.PlantID, p.PlantName, z.ZoneName,
                    SUM(po.GrossEnergyMkWh) OVER(PARTITION BY po.PlantID) AS TotalGeneration
    FROM PowerPlant AS p
    JOIN PlantOperation AS po
        ON p.PlantID = po.PlantID
    JOIN ZoneRegion AS z
        ON z.ZoneID = p.ZoneID
    WHERE po.GrossEnergyMkWh > 200
    ORDER BY p.PlantName
END;
GO

CREATE PROC spPlantsByZone
    @ZoneName varchar(50)
AS
SELECT  p.PlantName, z.ZoneName
FROM PowerPlant p
JOIN ZoneRegion z ON z.ZoneID = p.ZoneID
WHERE z.ZoneName = @ZoneName;
GO


-- DDL-22. ALTER Procedure
ALTER PROC spPlantsByZone
    @ZoneName varchar(50) = NULL
AS
    IF @ZoneName IS NULL
        SELECT  p.PlantName, z.ZoneName
        FROM PowerPlant p
        JOIN ZoneRegion z ON z.ZoneID = p.ZoneID
    ELSE
        SELECT  p.PlantName, z.ZoneName
        FROM PowerPlant p
        JOIN ZoneRegion z ON z.ZoneID = p.ZoneID
        WHERE z.ZoneName = @ZoneName;


-- DDL-23. Create PROCEDURE WITH ENCRYPTION
IF OBJECT_ID('spOperationCopy') IS NOT NULL
    DROP PROC spOperationCopy
GO

CREATE PROC spOperationCopy
WITH ENCRYPTION
AS

BEGIN
    IF OBJECT_ID('PlantOperationCopy') IS NOT NULL
    DROP TABLE PlantOperationCopy
        
    SELECT * INTO PlantOperationCopy
    FROM PlantOperation
END;
GO


-- DDL-24. Create PROCEDURE WITH RECOMPILE
IF OBJECT_ID('spOperationCopy2') IS NOT NULL
    DROP PROC spOperationCopy2
GO

CREATE PROC spOperationCopy2
WITH RECOMPILE
AS

BEGIN
    IF OBJECT_ID('PlantOperationCopy') IS NOT NULL
    DROP TABLE PlantOperationCopy
        
    SELECT * INTO PlantOperationCopy
    FROM PlantOperation
END;
GO


-- DDL-25. Create PROCEDURE WITH ENCRYPTION and RECOMPILE
IF OBJECT_ID('spOperationCopy3') IS NOT NULL
    DROP PROC spOperationCopy3
GO

CREATE PROC spOperationCopy3
WITH ENCRYPTION, RECOMPILE
AS

BEGIN
    IF OBJECT_ID('PlantOperationCopy') IS NOT NULL
    DROP TABLE PlantOperationCopy
        
    SELECT * INTO PlantOperationCopy
    FROM PlantOperation
END;
GO


-- DDL-26. Create PROCEDURE with Required Parameter 
CREATE PROC spMonthlyGenerationTotal
    @FiscalMonth int,
    @GenerationTotal decimal(18,2) OUTPUT
AS

BEGIN
    SELECT @GenerationTotal = SUM(GrossEnergyMkWh) FROM PlantOperation
    WHERE FiscalMonthNumber = @FiscalMonth
END;
GO


-- DDL-27. Create PROCEDURE with Optional Parameter 
CREATE PROC spMonthlyGenerationTotal2
    @FiscalMonth int = NULL,
    @GenerationTotal decimal(18,2) OUTPUT
AS

BEGIN
    IF @FiscalMonth IS NULL
    SELECT @FiscalMonth = MAX(FiscalMonthNumber) FROM PlantOperation
    SELECT @GenerationTotal = SUM(GrossEnergyMkWh) FROM PlantOperation
    WHERE FiscalMonthNumber >= @FiscalMonth
END;
GO


-- DDL-28. INSERT PROCEDURE 
CREATE PROC spAddPlant
    @PlantName varchar(100),
    @OwnershipID int,
    @ZoneID int,
    @InstalledCapacityMW decimal(10,2),
    @DeratedCapacityMW decimal(10,2),
    @VoltageLevelKV int
AS

BEGIN
    INSERT INTO PowerPlant (PlantName, OwnershipID, ZoneID, InstalledCapacityMW, DeratedCapacityMW, VoltageLevelKV)
    VALUES (@PlantName, @OwnershipID, @ZoneID, @InstalledCapacityMW, @DeratedCapacityMW, @VoltageLevelKV)
END;
GO


-- DDL-29. Create a procedure using THROW 
CREATE PROC spInsertPlantOperation
    @PlantID int,
    @FuelID int,
    @FiscalYear varchar(15),
    @FiscalMonthNumber int,
    @GrossEnergyMkWh decimal(18,2),
    @StationUseMkWh decimal(18,2),
    @FuelConsumption decimal(18,2)
AS

BEGIN
    IF EXISTS (SELECT * FROM PowerPlant WHERE PlantID = @PlantID)
        INSERT INTO PlantOperation (PlantID, FuelID, FiscalYear, FiscalMonthNumber, GrossEnergyMkWh, StationUseMkWh, FuelConsumption)
        VALUES (@PlantID, @FuelID, @FiscalYear, @FiscalMonthNumber, @GrossEnergyMkWh, @StationUseMkWh, @FuelConsumption);
    ELSE
        THROW 50001, 'Not a valid Power Plant', 1;
END;
GO


-- DDL-30. Creates a User-Defined Table Type
CREATE TYPE PlantFuelUpdates AS TABLE
(
    PlantID int NOT NULL,
    FuelSequence int NOT NULL,
    PRIMARY KEY (PlantID, FuelSequence)
);
GO


-- DDL-31. Create Procedure that accepts a table as a parameter
CREATE PROC spBulkPlantFuelUpdate
    @PlantFuelUpdates PlantFuelUpdates READONLY
AS
    INSERT INTO PlantFuel
    SELECT * FROM @PlantFuelUpdates;
GO


-- DDL-32. Multiple Action Procedure without Transaction and Error Handling
CREATE PROC spManagePlantFuelCRUD
    @operation_Type char (1),
    @plant_ID int,
    @fuel_ID int,
    @fuel_Name varchar (50) OUTPUT,
    @total_Count int
AS
BEGIN
    IF @operation_Type = 'S'
    BEGIN
        SELECT * FROM PlantFuel
    END

    IF @operation_Type = 'I'
    BEGIN
        INSERT INTO PlantFuel (PlantID, FuelID)
        VALUES (@plant_ID, @fuel_ID)
    END

    IF @operation_Type = 'U'
    BEGIN
        UPDATE PlantFuel
        SET FuelID = @fuel_ID
        WHERE PlantID = @plant_ID
    END

    IF @operation_Type = 'D'
    BEGIN
        DELETE FROM PlantFuel WHERE PlantID = @plant_ID
    END

    IF @operation_Type = 'O'
    BEGIN
        SELECT @fuel_Name = FuelName FROM FuelType
        WHERE FuelID = @fuel_ID
    END

    IF @operation_Type = 'R'
    BEGIN
        SELECT @total_Count = COUNT(*) FROM PlantFuel
        WHERE PlantID = @plant_ID
        RETURN @total_Count
    END
END;
GO


-- DDL-33. Procedure with error handling
CREATE PROC spManagePlantFuelWithErrorHandling
    @operation_Type char (1),
    @plant_ID int,
    @fuel_ID int
AS
BEGIN
    IF @operation_Type = 'S'
    BEGIN
        SELECT * FROM PlantFuel
    END

    IF @operation_Type = 'I'
    BEGIN
        BEGIN TRY
            INSERT INTO PlantFuel (PlantID, FuelID)
            VALUES (@plant_ID, @fuel_ID)
        END TRY
        BEGIN CATCH
            SELECT ERROR_NUMBER() AS ErNum, ERROR_MESSAGE() AS ErMsg, ERROR_SEVERITY() AS ErSever,
            ERROR_LINE() AS ErLine
        END CATCH        
    END

    IF @operation_Type = 'U'
    BEGIN
        BEGIN TRY
            UPDATE PlantFuel
            SET FuelID = @fuel_ID
            WHERE PlantID = @plant_ID
        END TRY
        BEGIN CATCH
            SELECT ERROR_NUMBER() AS ErNum, ERROR_MESSAGE() AS ErMsg, ERROR_SEVERITY() AS ErSever,
            ERROR_LINE() AS ErLine
        END CATCH        
    END

    IF @operation_Type = 'D'
    BEGIN
        BEGIN TRY
            DELETE FROM PlantFuel WHERE PlantID = @plant_ID
        END TRY
        BEGIN CATCH
            SELECT ERROR_NUMBER() AS ErNum, ERROR_MESSAGE() AS ErMsg, ERROR_SEVERITY() AS ErSever,
            ERROR_LINE() AS ErLine
        END CATCH        
    END
END;
GO


-- DDL-34. Procedure with Transaction
CREATE PROC spManagePlantFuelWithTransaction
    @operation_Type char (1),
    @plant_ID int,
    @fuel_ID int
AS
BEGIN
    IF @operation_Type = 'S'
    BEGIN
        SELECT * FROM PlantFuel
    END

    IF @operation_Type = 'I'
    BEGIN
        BEGIN TRY
            BEGIN TRAN
                INSERT INTO PlantFuel (PlantID, FuelID)
                VALUES (@plant_ID, @fuel_ID)
            COMMIT TRAN
        END TRY
        BEGIN CATCH
            ROLLBACK TRAN
        END CATCH        
    END

    IF @operation_Type = 'U'
    BEGIN
        BEGIN TRY
            BEGIN TRAN
                UPDATE PlantFuel
                SET FuelID = @fuel_ID
                WHERE PlantID = @plant_ID
            COMMIT TRAN
        END TRY
        BEGIN CATCH
            ROLLBACK TRAN           
        END CATCH        
    END

    IF @operation_Type = 'D'
    BEGIN
        BEGIN TRY
            BEGIN TRAN
                DELETE FROM PlantFuel WHERE PlantID = @plant_ID
            COMMIT TRAN
        END TRY
        BEGIN CATCH
            ROLLBACK TRAN           
        END CATCH    
    END
END;
GO


-- DDL-35. Multiple Action Procedure with Transaction and Error Handling
CREATE PROC spManagePlantFuelCRUDWithTransactionAndError
    @operation_Type char (1),
    @plant_ID int,
    @fuel_ID int,
    @fuel_Name varchar (50) OUTPUT,
    @total_Count int
AS
BEGIN
    IF @operation_Type = 'S'
    BEGIN
        SELECT * FROM PlantFuel
    END

    IF @operation_Type = 'I'
    BEGIN
        BEGIN TRY
            BEGIN TRAN
                INSERT INTO PlantFuel (PlantID, FuelID)
                VALUES (@plant_ID, @fuel_ID)
            COMMIT TRAN
        END TRY
        BEGIN CATCH
            SELECT ERROR_NUMBER() AS ErNum, ERROR_MESSAGE() AS ErMsg, ERROR_SEVERITY() AS ErSever,
            ERROR_LINE() AS ErLine
            ROLLBACK TRAN
        END CATCH
    END

    IF @operation_Type = 'U'
    BEGIN
        BEGIN TRY
            BEGIN TRAN
                UPDATE PlantFuel
                SET FuelID = @fuel_ID
                WHERE PlantID = @plant_ID
            COMMIT TRAN
        END TRY
        BEGIN CATCH
            SELECT ERROR_NUMBER() AS ErNum, ERROR_MESSAGE() AS ErMsg, ERROR_SEVERITY() AS ErSever,
            ERROR_LINE() AS ErLine
            ROLLBACK TRAN
        END CATCH
    END

    IF @operation_Type = 'D'
    BEGIN
        BEGIN TRY
            BEGIN TRAN
                DELETE FROM PlantFuel WHERE PlantID = @plant_ID
            COMMIT TRAN
        END TRY
        BEGIN CATCH
            SELECT ERROR_NUMBER() AS ErNum, ERROR_MESSAGE() AS ErMsg, ERROR_SEVERITY() AS ErSever,
            ERROR_LINE() AS ErLine
            ROLLBACK TRAN
        END CATCH
    END

    IF @operation_Type = 'O'
    BEGIN
        SELECT @fuel_Name = FuelName FROM FuelType
        WHERE FuelID = @fuel_ID
    END

    IF @operation_Type = 'R'
    BEGIN
        SELECT @total_Count = COUNT(*) FROM PlantFuel
        WHERE PlantID = @plant_ID
        RETURN @total_Count
    END
END;
GO


-- DDL-36. DROP PROCEDURE
DROP PROC spPlantGenerationReport;
GO


-- DDL-37. Create Scalar-valued Function
CREATE FUNCTION fnPlantFuelCount
    (@FuelID int)
    RETURNS int
BEGIN
    RETURN (SELECT COUNT(*) FROM PlantFuel WHERE FuelID = @FuelID)
END;
GO
-----
CREATE FUNCTION fnTotalNetGeneration()
    RETURNS decimal(18, 2)
BEGIN
    RETURN  (SELECT SUM(GrossEnergyMkWh - StationUseMkWh) 
            FROM PlantOperation 
            WHERE (GrossEnergyMkWh - StationUseMkWh) > 100)
END;
GO


-- DDL-38. Create Simple/Inline Table-valued Function
CREATE FUNCTION fnTopPlantsGeneration
    (@topTotal decimal(18,2))
    RETURNS TABLE
RETURN
    (SELECT p.PlantName, SUM(po.GrossEnergyMkWh - po.StationUseMkWh) AS TotalNetGeneration
    FROM PlantOperation po JOIN PowerPlant p ON po.PlantID = p.PlantID
    WHERE (po.GrossEnergyMkWh - po.StationUseMkWh) > 50
    GROUP BY p.PlantName
    HAVING SUM(po.GrossEnergyMkWh - po.StationUseMkWh) > @topTotal);
GO


-- DDL-39. Create Multi-statement Table-valued Function
CREATE FUNCTION fnPlantOperationHistory(@PlantID int)
    RETURNS @PlantHistory TABLE
        (PlantID int, PlantName varchar(100), FuelName varchar(50), FiscalMonth int,
        GrossEnergyMkWh decimal(18,2), NetGeneration decimal(18, 2))
AS
BEGIN
    INSERT INTO @PlantHistory
        SELECT  po.PlantID, p.PlantName, f.FuelName, po.FiscalMonthNumber,
                po.GrossEnergyMkWh, (po.GrossEnergyMkWh - po.StationUseMkWh)
        FROM PlantOperation AS po
        JOIN PowerPlant AS p ON po.PlantID = p.PlantID
        JOIN FuelType AS f ON f.FuelID = po.FuelID
        WHERE po.PlantID = @PlantID;
    RETURN
END;
GO


-- DDL-40. Create Function With Encryption, Schemabinding and Execute_As_Clause
CREATE FUNCTION fnPlantOperationHistoryEncryptSchemabindExecAsClause
            (@PlantID int)
    RETURNS @PlantHistory TABLE
        (PlantID int, PlantName varchar(100), FuelName varchar(50), FiscalMonth int,
        GrossEnergyMkWh decimal(18,2), NetGeneration decimal(18, 2))
    WITH ENCRYPTION, SCHEMABINDING, EXECUTE AS CALLER
AS
BEGIN
    INSERT INTO @PlantHistory
        SELECT  po.PlantID, p.PlantName, f.FuelName, po.FiscalMonthNumber,
                po.GrossEnergyMkWh,
                CAST((po.GrossEnergyMkWh - po.StationUseMkWh) AS decimal(18,2))
        FROM dbo.PlantOperation AS po
        JOIN dbo.PowerPlant AS p ON po.PlantID = p.PlantID
        JOIN dbo.FuelType AS f ON f.FuelID = po.FuelID
        WHERE po.PlantID = @PlantID;
    RETURN
END;
GO


-- DDL-41. Alter Function
ALTER FUNCTION fnPlantOperationHistory(@PlantID int)
    RETURNS @PlantHistory TABLE
        (PlantID int, PlantName varchar(100), FuelName varchar(50), FiscalMonth int,
        GrossEnergyMkWh decimal(18,2), StationUseMkWh decimal(18,2), NetGeneration decimal(18, 2))
AS
BEGIN
    INSERT INTO @PlantHistory
        SELECT  po.PlantID, p.PlantName, f.FuelName, po.FiscalMonthNumber,
                po.GrossEnergyMkWh, po.StationUseMkWh,
                (po.GrossEnergyMkWh - po.StationUseMkWh)
        FROM PlantOperation AS po
        JOIN PowerPlant AS p ON po.PlantID = p.PlantID
        JOIN FuelType AS f ON f.FuelID = po.FuelID
        WHERE po.PlantID = @PlantID;
    RETURN
END;
GO


-- DDL-42. DROP Function
DROP FUNCTION fnPlantOperationHistory, fnPlantOperationHistoryEncryptSchemabindExecAsClause;
GO


-- DDL-43. Instead Of Trigger - Raise an error if more than one row is being inserted or updated
CREATE TRIGGER tr_OperationInsertUpdate
    ON PlantOperation
    INSTEAD OF UPDATE, DELETE
AS
BEGIN
    SET NOCOUNT ON;
    DECLARE @UpdateCount int = (SELECT COUNT(*) FROM inserted);
    DECLARE @DeleteCount int = (SELECT COUNT(*) FROM deleted);

    IF @UpdateCount>1 OR (@UpdateCount=0 AND @DeleteCount>1)
    BEGIN
        RAISERROR('Security policy: Bulk operations are disabled on PlantOperation.', 16, 1);
        ROLLBACK TRANSACTION;
    RETURN
    END

    IF @UpdateCount=1
    BEGIN
        UPDATE PlantOperation 
        SET GrossEnergyMkWh = i.GrossEnergyMkWh, StationUseMkWh = i.StationUseMkWh,
            FuelConsumption = i.FuelConsumption
        FROM PlantOperation po 
        JOIN inserted i 
            ON  po.OperationID = i.OperationID 
            AND po.PlantID = i.PlantID
    END

    ELSE IF @DeleteCount=1
    BEGIN
        DELETE FROM PlantOperation
        FROM PlantOperation po 
        JOIN deleted d 
            ON po.OperationID = d.OperationID 
            AND po.PlantID = d.PlantID
    END
END;
GO


-- DDL-44. INSTEAD OF Trigger for a View
CREATE TRIGGER trg_AllAction_vu_Dhaka_Plants
    ON vu_Dhaka_Plants
    INSTEAD OF INSERT
AS
BEGIN
    SET NOCOUNT ON;

    DECLARE @DhakaZoneID INT;    
    SELECT @DhakaZoneID = ZoneID FROM ZoneRegion WHERE ZoneName = 'Dhaka';

    IF @DhakaZoneID IS NULL
    BEGIN
        RAISERROR ('Operation aborted: Zone "Dhaka" is not found in ZoneRegion table.', 16, 1);
        ROLLBACK TRANSACTION;
        RETURN;
    END
    INSERT INTO PowerPlant (PlantName, OwnershipID, ZoneID, InstalledCapacityMW, DeratedCapacityMW)
    SELECT  PlantName, OwnershipID, @DhakaZoneID, InstalledCapacityMW, DeratedCapacityMW
    FROM inserted;
END;
GO


-- DDL-45. ALTER Trigger
ALTER TRIGGER trg_AllAction_vu_Dhaka_Plants
    ON vu_Dhaka_Plants
    INSTEAD OF INSERT, UPDATE, DELETE
AS
BEGIN
    SET NOCOUNT ON;

    DECLARE @DhakaZoneID INT;
    SELECT @DhakaZoneID = ZoneID FROM ZoneRegion WHERE ZoneName = 'Dhaka';

    IF @DhakaZoneID IS NULL AND (EXISTS (SELECT 1 FROM inserted))
    BEGIN
        RAISERROR ('Zone "Dhaka" does not exist. Operation aborted.', 16, 1);
        ROLLBACK TRANSACTION;
        RETURN;
    END

    -- If there are rows in 'inserted' but NOT in 'deleted', it's a pure INSERT
    IF EXISTS (SELECT 1 FROM inserted) AND NOT EXISTS (SELECT 1 FROM deleted)
    BEGIN
        INSERT INTO PowerPlant (PlantName, OwnershipID, ZoneID, InstalledCapacityMW, DeratedCapacityMW)
        SELECT PlantName, OwnershipID, @DhakaZoneID, InstalledCapacityMW, DeratedCapacityMW
        FROM inserted;
    END

    -- If rows exist in both 'inserted' and 'deleted', it's an UPDATE
    ELSE IF EXISTS (SELECT 1 FROM inserted) AND EXISTS (SELECT 1 FROM deleted)
    BEGIN
        UPDATE PP
        SET PP.PlantName = i.PlantName,
            PP.InstalledCapacityMW = i.InstalledCapacityMW,
            PP.DeratedCapacityMW = i.DeratedCapacityMW,
            PP.ZoneID = @DhakaZoneID
        FROM PowerPlant PP
        INNER JOIN inserted i ON PP.PlantID = i.PlantID;
    END

    ELSE IF EXISTS (SELECT 1 FROM deleted) AND NOT EXISTS (SELECT 1 FROM inserted)
    BEGIN
        DELETE PP
        FROM PowerPlant PP
        INNER JOIN deleted d ON PP.PlantID = d.PlantID;
    END
END;
GO


-- DDL-46. AFTER TRIGGER that shows the result after an action
CREATE TRIGGER FuelType_Insert_Update
    ON FuelType
    AFTER INSERT, UPDATE
AS
SELECT * FROM inserted;
GO


-- DDL-47. AFTER TRIGGER that archives deleted data
CREATE TRIGGER PlantOperation_DELETE
    ON PlantOperation
    AFTER DELETE
AS
INSERT INTO PlantOperationArchive (PlantID, FuelID, FiscalYear, FiscalMonthNumber, GrossEnergyMkWh, StationUseMkWh, FuelConsumption, StatusID)
    SELECT PlantID, FuelID, FiscalYear, FiscalMonthNumber, GrossEnergyMkWh, StationUseMkWh, FuelConsumption, StatusID
    FROM deleted;
GO


-- DDL-48. FOR TRIGGER 
CREATE TRIGGER OwnershipType_Insert_Update
    ON OwnershipType
    WITH ENCRYPTION
    FOR INSERT, UPDATE
AS
SELECT * FROM inserted;
GO


-- DDL-49. DROP TRIGGER
DROP TRIGGER tr_OperationInsertUpdate;
GO


-- DDL-50. CREATE LOGIN: Create a new identity on the server
CREATE LOGIN GridEngineer WITH PASSWORD = 'StrongPassword123!', 
DEFAULT_DATABASE = [BDPowerPlantReportingDB];


-- DDL-51. ALTER LOGIN: Change the password or rename the login
ALTER LOGIN GridEngineer WITH PASSWORD = 'NewEvenStrongerPassword456!';
ALTER LOGIN GridEngineer WITH NAME = SeniorGridEngineer;


-- DDL-52. DROP LOGIN: Remove the login from the server
DROP LOGIN SeniorGridEngineer;


-- DDL-53. GRANT: Give permission to read and modify the PlantOperation table
CREATE USER GridUser1 FOR LOGIN GridEngineer;

GRANT SELECT, INSERT, UPDATE ON PlantOperation TO GridUser1;


-- DDL-54. REVOKE: Take away the Insert and Update permissions
REVOKE INSERT, UPDATE ON PlantOperation FROM GridUser1;


-- DDL-55. WITH GRANT OPTION - Granting SELECT with the ability for GridUser1 to give it to others
GRANT SELECT ON PowerPlant TO GridUser1 WITH GRANT OPTION;


-- DDL-56. GRANT OPTION FOR - GridUser1 can still SELECT from PowerPlant, but can no longer GRANT it to anyone else
REVOKE GRANT OPTION FOR SELECT ON PowerPlant FROM GridUser1;
