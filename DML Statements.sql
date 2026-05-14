/*----1294926---Ahm Zafir Hasan---
==========================================================================
  BD PowerPlant Reporting Database - DML Script
  Database: BDPowerPlantReportingDB
  Total DML Queries: 77
==========================================================================

  INDEX
  -----
  DML-01. Insert Table Data .................................. Line 94
  DML-02. Update Table Data .................................. Line 226
  DML-03. Update Multiple Rows to Different Values ........... Line 230
  DML-04. Delete Table Data .................................. Line 245
  DML-05. Retrieve last 5 (TOP 5 with WHERE) ................. Line 249
  DML-06. Multiple conditions (AND/OR) ....................... Line 255
  DML-07. NOT IN with JOIN ................................... Line 262
  DML-08. Pattern Matching (LIKE %) .......................... Line 271
  DML-09. BETWEEN Operator ................................... Line 276
  DML-10. LIKE with Brackets [A-K] ........................... Line 281
  DML-11. LIKE with negated Brackets [^A-G] .................. Line 286
  DML-12. OFFSET-FETCH (Pagination) .......................... Line 291
  DML-13. GROUP BY and HAVING ................................ Line 297
  DML-14. CUBE Operator ...................................... Line 304
  DML-15. ROLLUP Operator .................................... Line 310
  DML-16. GROUPING SETS Operator ............................. Line 316
  DML-17. OVER Clause ........................................ Line 323
  DML-18. Non-correlated Subquery ............................ Line 329
  DML-19. ANY - Logical Operator ............................. Line 336
  DML-20. ALL - Logical Operator ............................. Line 342
  DML-21. SOME - Logical Operator ............................ Line 348
  DML-22. Correlated Subquery ................................ Line 354
  DML-23. EXISTS - Boolean Operator .......................... Line 361
  DML-24. CTE - Common Table Expression ...................... Line 370
  DML-25. CASE Function ...................................... Line 397
  DML-26. SEARCH CASE Function ............................... Line 410
  DML-27. IIF Function ....................................... Line 421
  DML-28. CHOOSE Function .................................... Line 429
  DML-29. COALESCE Function .................................. Line 437
  DML-30. ISNULL Function .................................... Line 444
  DML-31. GROUPING Function .................................. Line 451
  DML-32. ROW_NUMBER - Ranking Function ...................... Line 470
  DML-33. RANK, DENSE_RANK - Ranking Function ................ Line 477
  DML-34. NTILE - Ranking Function ........................... Line 484
  DML-35. SELECT INTO Clause ................................. Line 493
  DML-36. FIRST_VALUE - Analytic Function .................... Line 500
  DML-37. LAST_VALUE - Analytic Function ..................... Line 507
  DML-38. LEAD - Analytic Function ........................... Line 514
  DML-39. LAG - Analytic Function ............................ Line 521
  DML-40. PERCENT_RANK - Analytic Function ................... Line 528
  DML-41. CUME_DIST - Analytic Function ...................... Line 535
  DML-42. PERCENTILE_CONT - Analytic Function ................ Line 542
  DML-43. PERCENTILE_DISC - Analytic Function ................ Line 550
  DML-44. MERGE .............................................. Line 558
  DML-45. ORDER BY ASC ....................................... Line 572
  DML-46. ORDER BY DESC ...................................... Line 577
  DML-47. Compound Join ...................................... Line 582
  DML-48. Self-Join .......................................... Line 591
  DML-49. A SELECT that Joins four tables .................... Line 601
  DML-50. A left outer join .................................. Line 617
  DML-51. A right outer join ................................. Line 623
  DML-52. A full outer join .................................. Line 629
  DML-53. Outer and inner join combined ...................... Line 635
  DML-54. CROSS Join ......................................... Line 645
  DML-55. UNION operation .................................... Line 653
  DML-56. EXCEPT operation ................................... Line 662
  DML-57. INTERSECT operation ................................ Line 672
  DML-58. DATEDIFF, GETDATE, DATEADD ......................... Line 682
  DML-59. DATEPART, DATENAME, DAY, MONTH, YEAR ............... Line 690
  DML-60. ISDATE - Validation Function ....................... Line 699
  DML-61. Transaction with @@IDENTITY, @@ROWCOUNT ............ Line 704
  DML-62. Transaction with Error Handling .................... Line 732
  DML-63. Justify VIEW ....................................... Line 761
  DML-64. INSERT through View (Without/With Check Option) .... Line 770
  DML-65. Update through View ................................ Line 778
  DML-66. Delete through View ................................ Line 784
  DML-67. Getting Next Value For a Sequence .................. Line 789
  DML-68. Getting Current Value of the Sequence .............. Line 801
  DML-69. CURSOR ............................................. Line 807
  DML-70. Catalog View ....................................... Line 839
  DML-71. Justify PROCEDURE .................................. Line 848
  DML-72. Procedure With Required/Optional Parameter ......... Line 858
  DML-73. Justify Insert Procedure (By Position/Name/Throw) .. Line 869
  DML-74. Justify Procedure (table parameter) ................ Line 879
  DML-75. Multiple Action Procedure Justification ............ Line 892
  DML-76. Justifying Functions ............................... Line 920
  DML-77. Justify TRIGGER .................................... Line 930

==========================================================================
*/

USE BDPowerPlantReportingDB
GO

-- DML-01. Insert Table Data
INSERT INTO PlantStatus (StatusID, StatusName) 
VALUES	(1, 'Operational'), 
		(2, 'Under Maintenance'),
		(3, 'Derated'),
		(4, 'Shutdown'), 
		(5, 'Commissioning');

INSERT INTO FuelType (FuelID, FuelName) 
VALUES	(101, 'Gas'),
		(102, 'Diesel'),
		(103, 'Furnace Oil'),
		(104, 'Coal'),
		(105, 'Hydro'),
		(106, 'Solar'),
		(107, 'Wind');

INSERT INTO ZoneRegion (ZoneID, ZoneName) 
VALUES	(201, 'Dhaka'), 
		(202, 'Chittagong'), 
		(203, 'Rajshahi'), 
		(204, 'Khulna'), 
		(205, 'Barisal'), 
		(206, 'Sylhet'),
		(207, 'Rangpur'),
		(208, 'Mymensingh');

INSERT INTO OwnershipType (OwnershipID, OwnershipName)
VALUES	(301, 'BPDB'),
		(302, 'EGCB'),
		(303, 'NWPGCL'),
		(304, 'Joint Venture'),
		(305, 'IPP'),
		(306, 'RPCL');

INSERT INTO PowerPlant (PlantName, OwnershipID, ZoneID, InstalledCapacityMW, DeratedCapacityMW, VoltageLevelKV, CommissionYear) 
VALUES	('Ghorasal 950 MW CCPP', 301, 201, 950.00, 920.00, 230, 2020),
		('Haripur 412 MW CCPP', 302, 201, 412.00, 412.00, 132, 2018),
		('Siddhirganj 335 MW CCPP', 302, 201, 335.00, 335.00, 230, 2015),
		('Ashuganj 450 MW CCPP', 301, 202, 450.00, 450.00, 400, 2019),
		('Karnaphuli Hydro', 301, 202, 230.00, 230.00, 132, 1962),
		('Matarbari Coal', 304, 202, 1200.00, 1150.00, 400, 2024),
		('Gazipur 52 MW PP', 306, 201, 52.00, 52.00, 33, 2010),
		('Sylhet 225 MW CCPP', 301, 206, 225.00, 225.00, 132, 2017),
		('Bheramara 360 MW', 303, 204, 410.00, 410.00, 132, 2021),
		('Bhola 225 MW CCPP', 301, 205, 225.00, 194.00, 230, 2016),
		('Payra Phase 1', 304, 205, 1320.00, 1244.00, 400, 2023),
		('Barapukuria Coal', 301, 207, 250.00, 170.00, 230, 2006),
		('Kaptai Solar', 301, 202, 7.00, 7.00, 33, 2022),
		('Bibiyana 450 MW CCPP', 301, 206, 450.00, 440.00, 230, 2018),
		('Meghnaghat 450 MW CCPP', 305, 201, 450.00, 435.00, 230, 2014),
		('Shahjibazar 330 MW CCPP', 305, 206, 330.00, 320.00, 132, 2012),
		('Khulna 225 MW CCPP', 303, 204, 225.00, 215.00, 132, 2019),
		('Rangpur 100 MW PP', 305, 207, 100.00, 95.00, 33, 2020),
		('Mymensingh 75 MW PP', 305, 208, 75.00, 70.00, 33, 2021),
		('Rajshahi 80 MW PP', 305, 203, 80.00, 75.00, 33, 2019);

INSERT INTO TimePeriod (FiscalYear, FiscalMonthNumber, MonthName)
VALUES	('2025-2026', 1, 'July'), ('2025-2026', 2, 'August'), ('2025-2026', 3, 'September'),
		('2025-2026', 4, 'October'), ('2025-2026', 5, 'November'), ('2025-2026', 6, 'December');

INSERT INTO PlantFuel (PlantID, FuelID) 
VALUES	(1, 101), (1, 102), -- Ghorasal uses Gas and Diesel
		(2, 101), (2, 102), -- Haripur uses Gas and Diesel
		(3, 101), (3, 103), -- Siddhirganj uses Gas and Furnace Oil
		(4, 101), (4, 102), -- Ashuganj uses Gas and Diesel
		(5, 105), -- Karnaphuli uses Hydro
		(6, 104), -- Matarbari uses Coal
		(7, 103), (7, 102), -- Gazipur uses Furnace Oil and Diesel
		(8, 101), -- Sylhet uses Gas
		(9, 101), (9, 102), -- Bheramara uses Gas and Diesel
		(10, 101), -- Bhola uses Gas
		(11, 104), -- Payra uses Coal
		(12, 104), -- Barapukuria uses Coal
		(13, 106), -- Kaptai Solar uses Solar
		(14, 101), -- Bibiyana uses Gas
		(15, 101), (15, 102), -- Meghnaghat uses Gas and Diesel
		(16, 101), -- Shahjibazar uses Gas
		(17, 101), (17, 103), -- Khulna uses Gas and Furnace Oil
		(18, 102), (18, 103), -- Rangpur uses Diesel and Furnace Oil
		(19, 102), -- Mymensingh uses Diesel
		(20, 101); -- Rajshahi uses Gas

INSERT INTO PlantOperation (PlantID, FuelID, FiscalYear, FiscalMonthNumber, GrossEnergyMkWh, StationUseMkWh, FuelConsumption, StatusID)
VALUES	
		-- July 2025 (Fiscal Month 1) - Monsoon season, moderate demand
		(1, 101, '2025-2026', 1, 350.50, 20.00, 12000.50, 1),
		(2, 101, '2025-2026', 1, 280.00, 15.00, 9500.00, 1),
		(3, 101, '2025-2026', 1, 200.00, 10.00, 7000.00, 1),
		(4, 101, '2025-2026', 1, 320.00, 18.00, 10500.00, 1),
		(5, 105, '2025-2026', 1, 150.00, 5.00, 0.00, 1),
		(6, 104, '2025-2026', 1, 800.00, 50.00, 45000.00, 1),
		(7, 103, '2025-2026', 1, 35.00, 2.00, 1500.00, 3),
		(8, 101, '2025-2026', 1, 160.00, 8.00, 5000.00, 1),
		(9, 101, '2025-2026', 1, 290.00, 14.00, 8500.00, 1),
		(10, 101, '2025-2026', 1, 140.00, 7.00, 4200.00, 1),
		(11, 104, '2025-2026', 1, 850.00, 55.00, 48000.00, 1),
		(12, 104, '2025-2026', 1, 130.00, 9.00, 7500.00, 3),
		(13, 106, '2025-2026', 1, 4.50, 0.20, 0.00, 1),
		(14, 101, '2025-2026', 1, 310.00, 16.00, 10200.00, 1),
		(15, 101, '2025-2026', 1, 300.00, 17.00, 9800.00, 1),
		(16, 101, '2025-2026', 1, 220.00, 12.00, 7200.00, 1),
		(17, 101, '2025-2026', 1, 155.00, 8.00, 5100.00, 1),
		(18, 102, '2025-2026', 1, 65.00, 4.00, 3200.00, 1),
		(19, 102, '2025-2026', 1, 48.00, 3.00, 2400.00, 2),
		(20, 101, '2025-2026', 1, 55.00, 3.50, 2800.00, 1),
		-- August 2025 (Fiscal Month 2) - Peak monsoon / load shedding
		(1, 101, '2025-2026', 2, 345.00, 19.50, 11800.00, 1),
		(2, 101, '2025-2026', 2, 275.00, 14.50, 9400.00, 1),
		(3, 101, '2025-2026', 2, 195.00, 10.50, 6900.00, 1),
		(5, 105, '2025-2026', 2, 160.00, 5.50, 0.00, 1),
		(6, 104, '2025-2026', 2, 780.00, 48.00, 44200.00, 1),
		(10, 101, '2025-2026', 2, 138.00, 7.50, 4100.00, 1),
		(11, 104, '2025-2026', 2, 840.00, 53.00, 47500.00, 1),
		(14, 101, '2025-2026', 2, 305.00, 15.50, 10000.00, 1),
		(15, 101, '2025-2026', 2, 295.00, 16.50, 9600.00, 1),
		(16, 101, '2025-2026', 2, 215.00, 11.50, 7100.00, 1),
		-- September 2025 (Fiscal Month 3) - Tail of monsoon
		(1, 101, '2025-2026', 3, 360.00, 21.00, 12200.00, 1),
		(4, 101, '2025-2026', 3, 330.00, 19.00, 10800.00, 1),
		(6, 104, '2025-2026', 3, 810.00, 51.00, 45500.00, 1),
		(9, 101, '2025-2026', 3, 285.00, 13.50, 8400.00, 1),
		(11, 104, '2025-2026', 3, 860.00, 56.00, 48500.00, 1),
		-- October 2025 (Fiscal Month 4) - Post-monsoon, high demand
		(1, 101, '2025-2026', 4, 380.00, 22.00, 12800.00, 1),
		(2, 101, '2025-2026', 4, 290.00, 15.50, 9700.00, 1),
		(4, 101, '2025-2026', 4, 340.00, 19.50, 11000.00, 1),
		(6, 104, '2025-2026', 4, 820.00, 52.00, 46000.00, 1),
		(8, 101, '2025-2026', 4, 170.00, 9.00, 5400.00, 1),
		(12, 104, '2025-2026', 4, 140.00, 10.00, 8000.00, 1);


-- DML-02. Update Table Data
UPDATE PowerPlant SET VoltageLevelKV = 400 WHERE PlantID = 2;


-- DML-03. Update Multiple Rows of a column to Different Values
UPDATE PowerPlant 
SET CommissionYear = CASE PlantID
	WHEN 1 THEN 2019
	WHEN 3 THEN 2014
	WHEN 5 THEN 1963
	WHEN 7 THEN 2011
	WHEN 10 THEN 2017
	WHEN 12 THEN 2007
	WHEN 14 THEN 2019
	WHEN 16 THEN 2013
END
WHERE PlantID IN (1, 3, 5, 7, 10, 12, 14, 16);


-- DML-04. Delete Table Data
DELETE FROM FuelType WHERE FuelID = 107;


-- DML-05. Retrieve last 5 of those PlantOperation records whose Gross Energy is more than 200
SELECT TOP 5 * FROM PlantOperation
WHERE GrossEnergyMkWh > 200
ORDER BY OperationID DESC;


-- DML-06. Retrieve those PlantOperations whose fiscal month is later than 1 or before 4 and gross energy is greater than 150
SELECT * FROM PlantOperation 
WHERE FiscalMonthNumber > 1 
	OR FiscalMonthNumber < 4
	AND GrossEnergyMkWh > 150;


-- DML-07. Retrieve those operations whose plant zones are all except 'Dhaka', 'Sylhet', 'Rangpur' and gross energy is more than 100
SELECT po.OperationID, po.PlantID, z.ZoneName, po.GrossEnergyMkWh
FROM PlantOperation AS po
JOIN PowerPlant AS p ON po.PlantID = p.PlantID
JOIN ZoneRegion AS z ON p.ZoneID = z.ZoneID
WHERE z.ZoneName NOT IN ('Dhaka', 'Sylhet', 'Rangpur')
	AND po.GrossEnergyMkWh > 100;


-- DML-08. Retrieve plants whose name contains 'CCPP'
SELECT * FROM PowerPlant
WHERE PlantName LIKE '%CCPP%';


-- DML-09. Retrieve operations from fiscal month 1 to 3
SELECT * FROM PlantOperation
WHERE FiscalMonthNumber BETWEEN 1 AND 3;


-- DML-10. Find all plants whose name starts with a letter between A and K
SELECT * FROM PowerPlant
WHERE PlantName LIKE '[A-K]%';


-- DML-11. Find all plants whose name starts with a letter NOT in A through G
SELECT * FROM PowerPlant
WHERE PlantName LIKE '[^A-G]%';


-- DML-12. Retrieve 11 through 20 records of PlantOperation
SELECT * FROM PlantOperation
ORDER BY OperationID
OFFSET 10 ROWS FETCH NEXT 10 ROWS ONLY;


-- DML-13. Write a group query to retrieve plants whose average gross energy is more than 250
SELECT PlantID, AVG(GrossEnergyMkWh) AS AverageGeneration
FROM PlantOperation
GROUP BY PlantID
HAVING AVG(GrossEnergyMkWh) > 250;


-- DML-14. CUBE Operator
SELECT PlantID, FuelID, SUM(GrossEnergyMkWh) AS TotalGeneration 
FROM PlantOperation
GROUP BY CUBE (PlantID, FuelID);


-- DML-15. ROLLUP Operator
SELECT PlantID, FuelID, SUM(GrossEnergyMkWh) AS TotalGeneration 
FROM PlantOperation
GROUP BY ROLLUP (PlantID, FuelID);


-- DML-16. GROUPING SETS Operator
SELECT PlantID, FuelID, SUM(GrossEnergyMkWh) AS TotalGeneration 
FROM PlantOperation
GROUP BY GROUPING SETS ((PlantID), (FuelID), ())
ORDER BY PlantID, FuelID;


-- DML-17. OVER Clause
SELECT PlantID, FuelID, GrossEnergyMkWh, SUM(GrossEnergyMkWh) OVER() TotalGeneration,
		AVG(GrossEnergyMkWh) OVER(PARTITION BY FuelID) AS FuelAverage
FROM PlantOperation;


-- DML-18. Non-correlated Subquery
SELECT PlantID, PlantName, InstalledCapacityMW 
FROM PowerPlant
WHERE PlantID IN
(SELECT DISTINCT PlantID FROM PlantOperation);


-- DML-19. ANY - Logical operator 
SELECT OperationID, PlantID, GrossEnergyMkWh FROM PlantOperation
WHERE GrossEnergyMkWh > ANY
(SELECT GrossEnergyMkWh FROM PlantOperation);


-- DML-20. ALL - Logical operator 
SELECT PlantID, GrossEnergyMkWh FROM PlantOperation
WHERE GrossEnergyMkWh > ALL
(SELECT AVG(GrossEnergyMkWh) FROM PlantOperation);


-- DML-21. SOME - Logical operator 
SELECT PlantID, GrossEnergyMkWh FROM PlantOperation
WHERE GrossEnergyMkWh > SOME
(SELECT GrossEnergyMkWh FROM PlantOperation);


-- DML-22. Correlated Subquery
SELECT PlantID, GrossEnergyMkWh FROM PlantOperation main_po
WHERE GrossEnergyMkWh >
(SELECT AVG(GrossEnergyMkWh) FROM PlantOperation sub_po
WHERE main_po.PlantID = sub_po.PlantID);


-- DML-23. EXISTS - Boolean or Logical operator
SELECT DISTINCT p.PlantName
FROM PowerPlant AS p
WHERE EXISTS 
(SELECT * FROM PlantOperation AS po
WHERE	GrossEnergyMkWh > 300
	AND po.PlantID = p.PlantID);


-- DML-24. CTE - Common Table Expression
WITH PlantHistory 
AS 
(
	SELECT	po.PlantID, p.PlantName, z.ZoneName,
			SUM(po.GrossEnergyMkWh) TotalGeneration
	FROM PlantOperation po
	JOIN PowerPlant p 
		ON po.PlantID = p.PlantID
	JOIN ZoneRegion z
		ON p.ZoneID = z.ZoneID
	GROUP BY po.PlantID, p.PlantName, z.ZoneName
		HAVING SUM(po.GrossEnergyMkWh) > 100
),
SecondPlantTable AS
(
	SELECT PlantID, MAX(TotalGeneration) AS MaximumGeneration 
	FROM PlantHistory 
	GROUP BY PlantID
)
SELECT  ph.PlantID, ph.PlantName, ph.ZoneName, 
		ph.TotalGeneration, sph.MaximumGeneration
FROM PlantHistory AS ph 
JOIN SecondPlantTable AS sph
	ON ph.PlantID = sph.PlantID;


-- DML-25. CASE Function
SELECT	po.OperationID, po.PlantID, po.StatusID,
		CASE po.StatusID
			WHEN 1 THEN 'Operational'
			WHEN 2 THEN 'Under Maintenance'
			WHEN 3 THEN 'Derated'
			WHEN 4 THEN 'Shutdown'
			WHEN 5 THEN 'Commissioning'
		END PlantRunStatus
FROM PlantOperation po
ORDER BY po.StatusID;


-- DML-26. SEARCH CASE Function
SELECT	OperationID, PlantID, GrossEnergyMkWh, 
		CASE 
			WHEN GrossEnergyMkWh > 500 THEN 'Mega Dispatch'
			WHEN GrossEnergyMkWh < 100 THEN 'Under-Dispatch'
			ELSE 'Nominal Load'
		END AS DispatchStatus
FROM PlantOperation
ORDER BY GrossEnergyMkWh;


-- DML-27. IIF Function
SELECT	PlantID, GrossEnergyMkWh,
		IIF(GrossEnergyMkWh > 300, 'High Output', 'Low Output')
		AS OutputCategory
FROM PlantOperation
ORDER BY GrossEnergyMkWh;


-- DML-28. CHOOSE Function
SELECT	PlantID, FuelID,
		CHOOSE	(FuelID - 100, 'Gas', 'Diesel', 'Furnace Oil', 'Coal', 
				'Hydro', 'Solar', 'Wind')
		AS FuelTypeName
FROM PlantOperation;


-- DML-29. COALESCE Function
SELECT	PlantID, PlantName, CommissionYear,
		COALESCE (CAST(CommissionYear AS varchar), 'Unknown')
		AS SafeCommissionYear
FROM PowerPlant;


-- DML-30. ISNULL Function
SELECT	PlantID, PlantName, CommissionYear,
		ISNULL (CommissionYear, 0)
		AS SafeCommissionYear
FROM PowerPlant;


-- DML-31. GROUPING Function
SELECT 
	CASE
		WHEN GROUPING(p.PlantName) = 1 THEN 'ALL'
		ELSE p.PlantName
	END PlantName,
	CASE
		WHEN GROUPING(z.ZoneName) = 1 THEN 'ALL'
		ELSE z.ZoneName
	END ZoneName,
	COUNT(*) AS OperationCount
FROM PlantOperation po
JOIN PowerPlant p ON po.PlantID = p.PlantID
JOIN ZoneRegion z ON p.ZoneID = z.ZoneID
WHERE z.ZoneName IN ('Dhaka', 'Chittagong', 'Sylhet')
GROUP BY z.ZoneName, p.PlantName WITH ROLLUP
ORDER BY z.ZoneName, p.PlantName;


-- DML-32. ROW_NUMBER - Ranking Function
SELECT	ROW_NUMBER() OVER(PARTITION BY z.ZoneName ORDER BY z.ZoneName) AS ZoneRows,
		p.PlantID, p.PlantName, z.ZoneName
FROM PowerPlant p
JOIN ZoneRegion z ON p.ZoneID = z.ZoneID;


-- DML-33. RANK, DENSE_RANK - Ranking Function
SELECT	RANK() OVER(ORDER BY GrossEnergyMkWh) AS GenerationRank,
		DENSE_RANK() OVER(ORDER BY GrossEnergyMkWh) AS GenerationDenseRank,
		OperationID, PlantID, GrossEnergyMkWh
FROM PlantOperation;


-- DML-34. NTILE - Ranking Function
SELECT	PlantID, PlantName,
		NTILE(2) OVER(ORDER BY InstalledCapacityMW) TwoPlantGroups,
		NTILE(3) OVER(ORDER BY InstalledCapacityMW) ThreePlantGroups,
		NTILE(4) OVER(ORDER BY InstalledCapacityMW) FourPlantGroups,
		NTILE(5) OVER(ORDER BY InstalledCapacityMW) FivePlantGroups
FROM PowerPlant;


-- DML-35. SELECT INTO Clause
SELECT * INTO PlantOperationCopy
FROM PlantOperation
WHERE	GrossEnergyMkWh > 100
	AND FuelConsumption > 0;


-- DML-36. FIRST_VALUE - Analytic Function
SELECT	OperationID, PlantID, FiscalMonthNumber, GrossEnergyMkWh,
		FIRST_VALUE(GrossEnergyMkWh) OVER(PARTITION BY PlantID ORDER BY FiscalMonthNumber)
		AS "Plant's First Month Generation"
FROM PlantOperation;


-- DML-37. LAST_VALUE - Analytic Function
SELECT	OperationID, PlantID, FiscalMonthNumber, GrossEnergyMkWh,
		LAST_VALUE(GrossEnergyMkWh) OVER(PARTITION BY PlantID ORDER BY FiscalMonthNumber)
		AS "Plant's Last Month Generation"
FROM PlantOperation;


-- DML-38. LEAD - Analytic Function
SELECT	OperationID, PlantID, FiscalMonthNumber, GrossEnergyMkWh,
		LEAD(GrossEnergyMkWh) OVER(PARTITION BY PlantID ORDER BY FiscalMonthNumber)
		AS "Plant's Next Month Generation"
FROM PlantOperation;


-- DML-39. LAG - Analytic Function
SELECT	OperationID, PlantID, FiscalMonthNumber, GrossEnergyMkWh,
		LAG(GrossEnergyMkWh) OVER(PARTITION BY PlantID ORDER BY FiscalMonthNumber)
		AS "Plant's Previous Month Generation"
FROM PlantOperation;


-- DML-40. PERCENT_RANK - Analytic Function
SELECT	OperationID, PlantID, FiscalMonthNumber, GrossEnergyMkWh,
		PERCENT_RANK() OVER(PARTITION BY PlantID ORDER BY GrossEnergyMkWh)
		AS "Plant's Percent Ranking"
FROM PlantOperation;


-- DML-41. CUME_DIST - Analytic Function
SELECT	OperationID, PlantID, FiscalMonthNumber, GrossEnergyMkWh,
		CUME_DIST() OVER(PARTITION BY PlantID ORDER BY GrossEnergyMkWh)
		AS "Plant's Cumulative Distribution"
FROM PlantOperation;


-- DML-42. PERCENTILE_CONT - Analytic Function
SELECT	OperationID, PlantID, FuelID, GrossEnergyMkWh,
		PERCENTILE_CONT(0.5) WITHIN GROUP(ORDER BY GrossEnergyMkWh DESC)
		OVER(PARTITION BY FuelID)
		AS "Continuous Distribution Percentage"
FROM PlantOperation;


-- DML-43. PERCENTILE_DISC - Analytic Function
SELECT	OperationID, PlantID, FuelID, GrossEnergyMkWh,
		PERCENTILE_DISC(0.5) WITHIN GROUP(ORDER BY GrossEnergyMkWh DESC)
		OVER(PARTITION BY FuelID)
		AS "Discrete Percentage"
FROM PlantOperation;


-- DML-44. MERGE
MERGE PlantOperationArchive poa
USING PlantOperationCopy poc
	ON poa.OperationID = poc.OperationID
WHEN MATCHED THEN
	UPDATE 
	SET	poa.GrossEnergyMkWh = poc.GrossEnergyMkWh
WHEN NOT MATCHED THEN
	INSERT (PlantID, FuelID, FiscalYear, FiscalMonthNumber, GrossEnergyMkWh, StationUseMkWh, FuelConsumption, StatusID)
	VALUES (poc.PlantID, poc.FuelID, poc.FiscalYear, poc.FiscalMonthNumber, poc.GrossEnergyMkWh, poc.StationUseMkWh, poc.FuelConsumption, poc.StatusID)
WHEN NOT MATCHED BY SOURCE THEN
	DELETE;


-- DML-45. An ORDER BY clause that sorts by one column in ascending sequence
SELECT PlantName, InstalledCapacityMW FROM PowerPlant
ORDER BY InstalledCapacityMW ASC;


-- DML-46. An ORDER BY clause that sorts by one column in descending sequence
SELECT PlantName, InstalledCapacityMW FROM PowerPlant
ORDER BY InstalledCapacityMW DESC;


-- DML-47. Compound Join (An inner join with two conditions)
SELECT po.OperationID, po.FiscalMonthNumber, po.GrossEnergyMkWh, poa.GrossEnergyMkWh AS ArchiveGen
FROM PlantOperation AS po 
JOIN PlantOperationArchive AS poa
	ON	(po.OperationID = poa.OperationID) 
	AND	(po.GrossEnergyMkWh > poa.GrossEnergyMkWh)
ORDER BY po.FiscalMonthNumber;


-- DML-48. Self-Join
SELECT DISTINCT P1.PlantID, P1.PlantName, z.ZoneName 
FROM PowerPlant AS P1 
JOIN PowerPlant AS P2
	ON	(P1.ZoneID = P2.ZoneID)  
	AND	(P1.PlantID <> P2.PlantID)
JOIN ZoneRegion z ON P1.ZoneID = z.ZoneID
ORDER BY z.ZoneName;


-- DML-49. A SELECT statement that Joins four tables
SELECT  po.OperationID, p.PlantID, p.PlantName, z.ZoneName, 
            ot.OwnershipName AS OwnershipType, f.FuelName, po.GrossEnergyMkWh,
            (po.GrossEnergyMkWh - po.StationUseMkWh) AS NetGeneration
    FROM dbo.PlantOperation po
    JOIN dbo.PowerPlant p 
        ON po.PlantID = p.PlantID
    JOIN dbo.OwnershipType ot
        ON ot.OwnershipID = p.OwnershipID
    JOIN dbo.ZoneRegion z
        ON z.ZoneID = p.ZoneID
    JOIN dbo.FuelType f
        ON f.FuelID = po.FuelID
WHERE (po.GrossEnergyMkWh - po.StationUseMkWh) > 300;


-- DML-50. A left outer join
SELECT f.FuelName, po.PlantID, po.GrossEnergyMkWh FROM FuelType f
LEFT JOIN PlantOperation po
	ON f.FuelID = po.FuelID;


-- DML-51. A right outer join
SELECT f.FuelName, po.PlantID, po.GrossEnergyMkWh FROM FuelType f
RIGHT JOIN PlantOperation po
	ON f.FuelID = po.FuelID;


-- DML-52. A full outer join
SELECT f.FuelName, po.PlantID, po.FuelID, po.GrossEnergyMkWh FROM FuelType f
FULL JOIN PlantOperation po
	ON f.FuelID = po.FuelID;


-- DML-53. A SELECT statement that combines an outer and inner join
SELECT  p.PlantID, p.PlantName, z.ZoneName, po.GrossEnergyMkWh 
FROM PlantOperation po
JOIN PowerPlant p
	ON po.PlantID = p.PlantID
LEFT JOIN ZoneRegion z
	ON p.ZoneID = z.ZoneID
ORDER BY po.GrossEnergyMkWh;


-- DML-54. CROSS Join
SELECT TOP 10 PERCENT	
	p.PlantName, t.MonthName 
FROM PowerPlant p
	CROSS JOIN TimePeriod t
ORDER BY p.PlantID;


-- DML-55. UNION operation
	SELECT OperationID, PlantID, GrossEnergyMkWh FROM PlantOperation
	WHERE FiscalMonthNumber = 1
UNION
	SELECT OperationID, PlantID, GrossEnergyMkWh FROM PlantOperationArchive
	WHERE FiscalMonthNumber >= 2
ORDER BY PlantID;


-- DML-56. EXCEPT operation
	SELECT PlantID
	FROM PowerPlant
	WHERE VoltageLevelKV >= 132
EXCEPT
	SELECT PlantID
	FROM PlantOperation
	WHERE GrossEnergyMkWh < 50;


-- DML-57. INTERSECT operation
	SELECT PlantID
	FROM PlantOperation
	WHERE GrossEnergyMkWh > 300
INTERSECT
	SELECT PlantID
	FROM PlantOperation
	WHERE FiscalMonthNumber >= 3;


-- DML-58. DATEDIFF, GETDATE, DATEADD - Difference and Addition System Functions
SELECT	DATEDIFF(DAY, '2025-07-01', '2025-07-31') AS DateDifferenceInDay,
		DATEDIFF(MONTH, '2025-07-01', '2025-09-01') AS DateDifferenceInMonth,
		DATEDIFF(YEAR, '2024-01-01', '2025-01-01') AS DateDifferenceInYear, 
		DATEADD(month, 3, '2025-07-01') NewFiscalQuarter,
		GETDATE() AS CurrentDate;


-- DML-59. DATEPART, DATENAME, DAY, MONTH, YEAR - Extraction System Functions
SELECT	DATEPART(weekday, '2025-07-01') WeekDayInNumber,
		DATENAME(month, '2025-07-01') MonthName,
		DATENAME(weekday, '2025-07-01') DayName,
		DAY('2025-07-01') DayNumber,
		Month('2025-07-01') MonthNumber,
		Year('2025-07-01') Year;


-- DML-60. ISDATE - Validation Function
SELECT	ISDATE('2025-02-29') ValidDate1,
		ISDATE('2025-07-01') ValidDate2;


-- DML-61. Using Transaction with @@IDENTITY, @@ROWCOUNT
BEGIN
	BEGIN TRY
		BEGIN TRAN
			DECLARE @myPlantIdentity int, @myRowcount int;
			INSERT INTO	PowerPlant (PlantName, OwnershipID, ZoneID, InstalledCapacityMW, DeratedCapacityMW, VoltageLevelKV)
			VALUES ('Patuakhali 50 MW Solar Park', 301, 205, 50.00, 48.00, 33)

			SET @myPlantIdentity=@@IDENTITY
			SET @myRowcount=@@ROWCOUNT

			if @myRowcount=1
				INSERT INTO PlantOperation (PlantID, FuelID, FiscalYear, FiscalMonthNumber, GrossEnergyMkWh, StationUseMkWh, FuelConsumption)
				VALUES	(@myPlantIdentity, 106, '2025-2026', 1, 30.00, 1.00, 0),
						(@myPlantIdentity, 106, '2025-2026', 2, 28.00, 0.80, 0)
		COMMIT TRAN
	END TRY

	BEGIN CATCH
		ROLLBACK TRAN
	END CATCH
END;
---
SELECT * FROM PowerPlant WHERE PlantName LIKE '%Patuakhali%';
SELECT * FROM PlantOperation WHERE PlantID = 21;
GO


-- DML-62. Using Transaction with Error Handling
BEGIN
	BEGIN TRY
		BEGIN TRAN
			DECLARE @myPlantIdentity int, @myRowcount int;
			INSERT INTO	PowerPlant (PlantName, OwnershipID, ZoneID, InstalledCapacityMW, DeratedCapacityMW, VoltageLevelKV)
			VALUES ('Mongla 40 MW Wind Farm', 303, 204, 40.00, 38.00, 33)

			SET @myPlantIdentity=@@IDENTITY
			SET @myRowcount=@@ROWCOUNT

			if @myRowcount=1
				INSERT INTO PlantOperation (PlantID, FuelID, FiscalYear, FiscalMonthNumber, GrossEnergyMkWh, StationUseMkWh, FuelConsumption)
				VALUES	(@myPlantIdentity, 105, '2025-2026', 1, 22.00, 0.50, 0),
						(@myPlantIdentity, 105, '2025-2026', 2, 20.00, 0.40, 0)
		COMMIT TRAN
	END TRY

	BEGIN CATCH
		SELECT ERROR_MESSAGE() AS msg, ERROR_NUMBER() AS ErNo, ERROR_LINE() AS ErLine, ERROR_SEVERITY() AS SEVERITY
		ROLLBACK TRAN
	END CATCH
END;
---
SELECT * FROM PowerPlant WHERE PlantName LIKE '%Mongla%';
SELECT * FROM PlantOperation WHERE PlantID = 22;
GO


-- DML-63. Justify VIEW
SELECT * FROM vu_PlantOperationDashboard;
EXEC sp_helptext vu_PlantOperationDashboard;
EXEC sp_helptext vu_PlantOperationDashboardEncrypt;
-- DROP TABLE PlantOperation;
EXEC sp_helptext vu_PlantOperationSchemabind;
SELECT * FROM vu_PlantOperationSchemabind;


-- DML-64. INSERT through the View Without and With Check Option
INSERT INTO vu_Dhaka_Plants (PlantName, OwnershipID, ZoneID, InstalledCapacityMW, DeratedCapacityMW)
VALUES ('Test Dhaka Plant', 301, (SELECT ZoneID FROM ZoneRegion WHERE ZoneName = 'Dhaka'), 100.00, 95.00);

INSERT INTO vu_Dhaka_Plants_With_Check (PlantName, OwnershipID, ZoneID, InstalledCapacityMW, DeratedCapacityMW)
VALUES ('Test Dhaka Plant 2', 302, (SELECT ZoneID FROM ZoneRegion WHERE ZoneName = 'Chittagong'), 80.00, 75.00);


-- DML-65. Update through View
UPDATE vu_Dhaka_Plants
SET InstalledCapacityMW = 960.00
WHERE PlantID = 1;


-- DML-66. Delete through View
DELETE FROM vu_Dhaka_Plants
WHERE PlantID = 23;


-- DML-67. Getting Next Value For a Sequence
INSERT INTO InvoiceLog
VALUES	(NEXT VALUE FOR FacilitySequence, 'First grid invoice');

INSERT INTO InvoiceLog
VALUES	(NEXT VALUE FOR FacilitySequence, 'Second grid invoice');

INSERT INTO InvoiceLog
VALUES	(NEXT VALUE FOR FacilitySequence, 'Third grid invoice after Alter'),
		(NEXT VALUE FOR FacilitySequence, 'Fourth grid invoice after Alter');


-- DML-68. Getting Current Value of the Sequence
SELECT current_value 
FROM sys.sequences 
WHERE name = 'FacilitySequence';


-- DML-69. CURSOR
DECLARE @varOperationID int, @varNetGen decimal(18,2), @UpdateCount int;
SET @UpdateCount = 0;

DECLARE plant_gen_Cursor CURSOR
FOR
	SELECT	OperationID,
			(GrossEnergyMkWh - StationUseMkWh) AS NetGeneration 
	FROM	PlantOperation
	WHERE	(GrossEnergyMkWh - StationUseMkWh) > 100;

OPEN plant_gen_Cursor;

FETCH NEXT FROM plant_gen_Cursor INTO @varOperationID, @varNetGen;
WHILE @@FETCH_STATUS <> -1
	BEGIN
		IF @varNetGen > 500
		BEGIN
			UPDATE PlantOperation
			SET GrossEnergyMkWh = GrossEnergyMkWh + 5;
			SET @UpdateCount = @UpdateCount + 1;
		END;
		FETCH NEXT FROM plant_gen_Cursor INTO @varOperationID, @varNetGen;
	END;

CLOSE plant_gen_Cursor;
DEALLOCATE plant_gen_Cursor;

PRINT ''
PRINT CONVERT(varchar, @UpdateCount) + ' rows updated';


-- DML-70. Catalog View
SELECT  sys.tables.name AS TableName,
        sys.schemas.name AS SchemaName
FROM sys.tables 
INNER JOIN sys.schemas
    ON sys.tables.schema_id = sys.schemas.schema_id;
GO


-- DML-71. Justify PROCEDURE - WITH ENCRYPTION and RECOMPILE
EXEC spPlantGenerationReport;

-- WITH ENCRYPTION and RECOMPILE --
EXEC sp_helptext spOperationCopy;
EXEC spOperationCopy2;
EXEC spOperationCopy3;
EXEC sp_helptext spOperationCopy3;


-- DML-72. Justification of Procedure With Required and Optional Parameter 
DECLARE @Total decimal(18,2);
EXEC spMonthlyGenerationTotal 1, @Total OUTPUT
SELECT @Total AS MonthlyGenerationTotal;

-- Optional Parameter --
DECLARE @TotalOpt decimal(18,2)
EXEC spMonthlyGenerationTotal2 NULL, @TotalOpt OUTPUT
SELECT @TotalOpt AS LatestMonthGenerationTotal;


-- DML-73. Justify Insert Procedure By Position and By Name and Using Throw
EXEC spAddPlant 'Cox Bazar Wind Farm', 304, 202, 60.00, 55.00, 33;
SELECT * FROM PowerPlant;
EXEC spAddPlant	@PlantName = 'Teknaf Solar Park', @OwnershipID = 301, @ZoneID = 202,
				@InstalledCapacityMW = 28.00, @DeratedCapacityMW = 26.00, @VoltageLevelKV = 33;

-- Throw --
EXEC spInsertPlantOperation 999, 101, '2025-2026', 1, 100.00, 5.00, 50.00;


-- DML-74. Justify Procedure that accepts a table as a parameter
DECLARE @PlantFuelUpdates PlantFuelUpdates
INSERT INTO @PlantFuelUpdates 
VALUES (18, 101);
INSERT INTO @PlantFuelUpdates 
VALUES (19, 101);
INSERT INTO @PlantFuelUpdates 
VALUES (20, 102);
EXEC spBulkPlantFuelUpdate @PlantFuelUpdates

SELECT * FROM PlantFuel;


-- DML-75. Justification of Multiple Action procedure with and without transaction and Error Handling
-- Without Transaction and Error Handling
EXEC spManagePlantFuelCRUD 'S', '', '', '', '';
EXEC spManagePlantFuelCRUD 'I', 13, 107, '', '';
EXEC spManagePlantFuelCRUD 'U', 13, 105, '', '';
EXEC spManagePlantFuelCRUD 'D', 13, '', '', '';

DECLARE @fuel_Name varchar(50)
EXEC spManagePlantFuelCRUD 'O', '', 101, @fuel_Name OUTPUT, '';
SELECT @fuel_Name AS FuelTypeName;

DECLARE @count int
EXEC @count = spManagePlantFuelCRUD 'R', 1, '', '', '';
SELECT @count AS PlantFuelCount;

-- With Error Handling
EXEC spManagePlantFuelWithErrorHandling 'I', 999, 101;

-- With Transaction
EXEC spManagePlantFuelWithTransaction 'I', 999, 101;

-- Multiple Action procedure with transaction and Error Handling
EXEC spManagePlantFuelCRUDWithTransactionAndError 'S', '', '', '', '';
EXEC spManagePlantFuelCRUDWithTransactionAndError 'I', 13, 106, '', '';
EXEC spManagePlantFuelCRUDWithTransactionAndError 'U', 13, 107, '', '';
EXEC spManagePlantFuelCRUDWithTransactionAndError 'D', 13, '', '', '';


-- DML-76. Justifying Functions
SELECT dbo.fnPlantFuelCount(101);
PRINT 'Total Net Generation above 100 MkWh: ' + CONVERT(varchar, dbo.fnTotalNetGeneration(), 1);

SELECT * FROM dbo.fnTopPlantsGeneration(500);
SELECT * FROM dbo.fnPlantOperationHistory(1);

EXEC sp_helptext fnPlantOperationHistoryEncryptSchemabindExecAsClause;


-- DML-77. Justify TRIGGER
-- INSTEAD OF trigger
SELECT * FROM PlantOperation;

UPDATE PlantOperation SET GrossEnergyMkWh = GrossEnergyMkWh + 10
WHERE PlantID = 22;

UPDATE PlantOperation SET GrossEnergyMkWh = GrossEnergyMkWh + 10
WHERE PlantID = 22 AND OperationID = 1042;

DELETE FROM PlantOperation 
WHERE PlantID = 20;

-- AFTER trigger for a table
INSERT INTO FuelType 
VALUES (108, 'Biomass');
UPDATE FuelType SET FuelName = 'Biomass Gasification'
WHERE FuelID = 108;
SELECT * FROM FuelType;

DELETE PlantOperation
WHERE PlantID = 22;
TRUNCATE TABLE PlantOperationArchive;
SELECT * FROM PlantOperationArchive;

-- INSTEAD OF Trigger for a View
INSERT INTO vu_Dhaka_Plants (PlantName, OwnershipID, InstalledCapacityMW, DeratedCapacityMW)
VALUES ('New Dhaka Plant', 302, 150.00, 140.00);

UPDATE vu_Dhaka_Plants
SET InstalledCapacityMW = 500.00
WHERE PlantID = 1;

DELETE FROM vu_Dhaka_Plants 
WHERE PlantID = 7;

-- FOR Trigger
INSERT INTO OwnershipType
VALUES (307, 'Public-Private Partnership');
