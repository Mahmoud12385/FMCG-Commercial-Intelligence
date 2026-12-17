/*
Project: Shams Cola - End-to-End Data Analytics
File: 03_Data_Quality_Validation.sql

Purpose:
Validate data completeness, relationships,
and business rules after data import.
*/

USE ShamsColaDB;
GO


-- =============================================
-- 1. ROW COUNT VALIDATION
-- =============================================

SELECT 'Dim_Calendar' AS Table_Name, COUNT(*) AS Row_Count
FROM Dim_Calendar

UNION ALL SELECT 'Dim_Geography', COUNT(*) FROM Dim_Geography
UNION ALL SELECT 'Dim_Products', COUNT(*) FROM Dim_Products
UNION ALL SELECT 'Dim_Stores', COUNT(*) FROM Dim_Stores
UNION ALL SELECT 'Dim_Salesmen', COUNT(*) FROM Dim_Salesmen
UNION ALL SELECT 'Dim_Promotions', COUNT(*) FROM Dim_Promotions
UNION ALL SELECT 'Fact_Sales', COUNT(*) FROM Fact_Sales
UNION ALL SELECT 'Fact_Targets', COUNT(*) FROM Fact_Targets
UNION ALL SELECT 'Fact_Market_Share', COUNT(*) FROM Fact_Market_Share
UNION ALL SELECT 'Fact_Visits', COUNT(*) FROM Fact_Visits;

GO


-- =============================================
-- 2. RELATIONSHIP VALIDATION
-- =============================================

SELECT 'Missing Calendar Dates' AS Issue, COUNT(*) AS Violations
FROM Fact_Sales f
LEFT JOIN Dim_Calendar d ON f.Date_Key = d.Date_Key
WHERE d.Date_Key IS NULL

UNION ALL

SELECT 'Missing Stores', COUNT(*)
FROM Fact_Sales f
LEFT JOIN Dim_Stores d ON f.Store_Key = d.Store_Key
WHERE d.Store_Key IS NULL

UNION ALL

SELECT 'Missing Products', COUNT(*)
FROM Fact_Sales f
LEFT JOIN Dim_Products d ON f.Product_Key = d.Product_Key
WHERE d.Product_Key IS NULL

UNION ALL

SELECT 'Missing Salesmen', COUNT(*)
FROM Fact_Sales f
LEFT JOIN Dim_Salesmen d ON f.Salesman_Key = d.Salesman_Key
WHERE d.Salesman_Key IS NULL

UNION ALL

SELECT 'Missing Promotions', COUNT(*)
FROM Fact_Sales f
LEFT JOIN Dim_Promotions d ON f.Promo_Key = d.Promo_Key
WHERE f.Promo_Key IS NOT NULL
AND d.Promo_Key IS NULL

UNION ALL

SELECT 'Missing Visit Dates', COUNT(*)
FROM Fact_Visits f
LEFT JOIN Dim_Calendar d ON f.Date_Key = d.Date_Key
WHERE d.Date_Key IS NULL

UNION ALL

SELECT 'Missing Visit Stores', COUNT(*)
FROM Fact_Visits f
LEFT JOIN Dim_Stores d ON f.Store_Key = d.Store_Key
WHERE d.Store_Key IS NULL

UNION ALL

SELECT 'Missing Visit Salesmen', COUNT(*)
FROM Fact_Visits f
LEFT JOIN Dim_Salesmen d ON f.Salesman_Key = d.Salesman_Key
WHERE d.Salesman_Key IS NULL

UNION ALL

SELECT 'Missing Target Salesmen', COUNT(*)
FROM Fact_Targets f
LEFT JOIN Dim_Salesmen d ON f.Salesman_Key = d.Salesman_Key
WHERE d.Salesman_Key IS NULL

UNION ALL

SELECT 'Missing Market Share Dates', COUNT(*)
FROM Fact_Market_Share f
LEFT JOIN Dim_Calendar d ON f.Date_Key = d.Date_Key
WHERE d.Date_Key IS NULL

UNION ALL

SELECT 'Missing Market Share Regions', COUNT(*)
FROM Fact_Market_Share f
LEFT JOIN Dim_Geography d ON f.Region_Key = d.Region_Key
WHERE d.Region_Key IS NULL;

GO


-- =============================================
-- 3. BUSINESS RULE VALIDATION
-- =============================================

-- Returned quantity must not exceed sold quantity

SELECT
    Transaction_ID,
    Quantity_Cases,
    Qty_Returned,
    Qty_Returned - Quantity_Cases AS Excess_Returned_Quantity

FROM Fact_Sales

WHERE Qty_Returned > Quantity_Cases;

GO
